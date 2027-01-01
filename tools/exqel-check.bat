@echo off
set "BATFILE=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex (((Get-Content -Raw -LiteralPath $env:BATFILE) -split '#PS#')[-1])"
exit /b
#PS#
$report = Join-Path $env:TEMP 'exqel-report.txt'
$errors = Join-Path $env:TEMP 'exqel-stderr.txt'
$paths = @("$env:LOCALAPPDATA\Programs\ExQel\ExQel.exe", "$env:ProgramFiles\ExQel\ExQel.exe", (Join-Path (Split-Path $env:BATFILE) 'ExQel.exe'))
$exe = $paths | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
$out = @()
$os = Get-CimInstance Win32_OperatingSystem
$out += "Windows: $($os.Caption) $($os.Version) $($os.OSArchitecture)"
$out += Get-CimInstance Win32_Processor | ForEach-Object { "CPU: $($_.Name)" }
$out += Get-CimInstance Win32_VideoController | ForEach-Object { "GPU: $($_.Name), driver $($_.DriverVersion)" }
if (-not $exe) {
    $out += 'ExQel.exe: NOT FOUND'
} else {
    $out += "ExQel.exe: $exe ($((Get-Item -LiteralPath $exe).Length) bytes)"
    $started = Get-Date
    try {
        $p = Start-Process -FilePath $exe -PassThru -RedirectStandardError $errors -WorkingDirectory ([Environment]::GetFolderPath('MyDocuments'))
        $null = $p.Handle
        Start-Sleep -Seconds 10
        if ($p.HasExited) {
            $out += ('Exit code: {0} (0x{0:X8})' -f $p.ExitCode)
        } else {
            $p.Refresh()
            $out += "Still running after 10 s, window title: '$($p.MainWindowTitle)'"
        }
    } catch {
        $out += "Could not start: $($_.Exception.Message)"
    }
    if (Test-Path $errors) { $out += 'Program said:'; $out += Get-Content $errors -Encoding UTF8 }
    $out += Get-WinEvent -FilterHashtable @{ LogName = 'Application'; Id = 1000, 1001; StartTime = $started } -ErrorAction SilentlyContinue |
        Where-Object { $_.Message -match 'ExQel' } | Select-Object -First 2 | ForEach-Object { "Windows log: $($_.Message)" }
}
$out | Set-Content -Path $report -Encoding UTF8
$out
if (-not $env:EXQEL_CHECK_QUIET) { Start-Process notepad.exe $report }
