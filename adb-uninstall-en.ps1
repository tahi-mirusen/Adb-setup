param(
  [switch]$StopAdbServer = $true
)

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false

$winget = Get-Command winget.exe -CommandType Application -ErrorAction SilentlyContinue
if (-not $winget) {
  throw 'winget was not found. Install or update App Installer.'
}

if ($StopAdbServer) {
  $targetAdb = Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Packages\Google.PlatformTools_Microsoft.Winget.Source_8wekyb3d8bbwe\platform-tools\adb.exe'
  $taskkill = Join-Path $env:SystemRoot 'System32\taskkill.exe'

  foreach ($process in (Get-Process -Name adb -ErrorAction SilentlyContinue)) {
    if ($process.Path -ne $targetAdb -or $process.HasExited) {
      continue
    }

    $adbPid = $process.Id
    Write-Host ('Force-stopping the WinGet copy of adb.exe with taskkill (PID: {0}).' -f $adbPid)
    & $taskkill /PID $adbPid /F
    $killExitCode = $LASTEXITCODE

    if ($killExitCode -ne 0 -and -not $process.HasExited) {
      throw ('Could not force-stop adb.exe (PID: {0}, taskkill exit code: {1}).' -f $adbPid, $killExitCode)
    }

    if (-not $process.WaitForExit(5000)) {
      throw 'adb.exe did not exit within 5 seconds. Restart Windows and try again.'
    }
  }
}

Write-Host 'Uninstalling Android SDK Platform-Tools...'
& $winget.Source uninstall --id Google.PlatformTools --exact --source winget --verbose-logs
$exitCode = $LASTEXITCODE

if ($exitCode -ne 0) {
  throw ('Uninstall failed (exit code: {0}). Check the WinGet output above.' -f $exitCode)
}

Write-Host 'Uninstall completed.'