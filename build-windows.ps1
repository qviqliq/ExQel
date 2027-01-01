# Собирает ExQel.exe на Windows 10/11 x64. Запуск из папки проекта:
#   powershell -ExecutionPolicy Bypass -File build-windows.ps1 -InstallTools
param(
    # Поставить недостающие LLVM и Visual Studio Build Tools через winget.
    [switch]$InstallTools,
    # Кроме программы собрать установщик dist\ExQel-Setup.exe (нужен Inno Setup 6).
    [switch]$Installer
)
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$blood = '0.0.29'

function Have($name) { [bool](Get-Command $name -ErrorAction SilentlyContinue) }

# 1. LLVM (clang и lld-link)
$llvm = "$env:ProgramFiles\LLVM\bin"
if (-not (Have clang) -and (Test-Path "$llvm\clang.exe")) { $env:PATH = "$llvm;$env:PATH" }
$vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
$msvc = (Test-Path $vswhere) -and (& $vswhere -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath)

if ($InstallTools) {
    if (-not (Have clang)) {
        winget install --id LLVM.LLVM -e --accept-package-agreements --accept-source-agreements
        $env:PATH = "$llvm;$env:PATH"
    }
    if (-not $msvc) {
        winget install --id Microsoft.VisualStudio.2022.BuildTools -e --accept-package-agreements --accept-source-agreements `
            --override "--wait --passive --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
        $msvc = $true
    }
}
if (-not (Have clang) -or -not $msvc) {
    throw 'Нужны LLVM (clang) и Visual Studio Build Tools (C++). Запустите скрипт с параметром -InstallTools.'
}

# 2. Компилятор Blood
$bin = "$env:LOCALAPPDATA\Programs\Blood\bin"
if (Test-Path "$bin\blood.exe") { $env:PATH = "$bin;$env:PATH" }
if (-not (Have blood) -or ((& blood --version) -notmatch [regex]::Escape($blood))) {
    $bloodSetup = Join-Path $env:TEMP 'blood-install.ps1'
    Invoke-WebRequest -UseBasicParsing -OutFile $bloodSetup `
        "https://raw.githubusercontent.com/anomalyco/blood/v$blood/tools/install/install.ps1"
    & $bloodSetup -Version $blood
    $env:PATH = "$bin;$env:PATH"
}

# 3. Сборка. Оптимизация между модулями (LTO) поддержана не везде, поэтому есть запасной путь.
New-Item -ItemType Directory -Force dist | Out-Null
$exe = Join-Path $PSScriptRoot 'dist\ExQel.exe'
& blood build exqel.main --release --lto thin -o $exe
if ($LASTEXITCODE -ne 0) {
    Write-Warning 'Сборка с LTO не удалась, собираю без него.'
    & blood build exqel.main --release -o $exe
    if ($LASTEXITCODE -ne 0) { throw 'Сборка не удалась.' }
}

Write-Host "Готово: $exe"

# 4. Установщик
if ($Installer) {
    $iscc = "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe"
    if (-not (Test-Path $iscc) -and $InstallTools) {
        winget install --id JRSoftware.InnoSetup -e --accept-package-agreements --accept-source-agreements
    }
    if (-not (Test-Path $iscc)) { $iscc = "$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe" }
    if (-not (Test-Path $iscc)) { throw 'Не найден Inno Setup 6. Запустите скрипт с параметром -InstallTools.' }
    # Библиотека времени выполнения кладётся рядом с программой, чтобы не требовать её отдельной установки.
    $vs = & $vswhere -latest -products * -property installationPath
    $crt = Get-ChildItem "$vs\VC\Redist\MSVC\*\x64\Microsoft.VC*.CRT\vcruntime140*.dll" -ErrorAction SilentlyContinue
    if (-not $crt) { throw 'Не найден vcruntime140.dll в Visual Studio.' }
    $crt | Copy-Item -Destination dist -Force
    & $iscc installer\ExQel.iss
    if ($LASTEXITCODE -ne 0) { throw 'Установщик не собрался.' }
    Write-Host "Готово: dist\ExQel-Setup.exe"
}
