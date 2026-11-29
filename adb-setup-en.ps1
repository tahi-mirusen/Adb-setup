$ErrorActionPreference = 'Stop'

$adb = Get-Command adb.exe -CommandType Application -ErrorAction SilentlyContinue

if (-not $adb) {
  if (-not (Get-Command winget.exe -CommandType Application -ErrorAction SilentlyContinue)) {
    throw 'winget could not be found. Please install or update App Installer from the Microsoft Store.'
  }

  Write-Host 'Installing Android SDK Platform-Tools...'
  & winget.exe install --id Google.PlatformTools --exact --source winget
  if ($LASTEXITCODE -ne 0) {
    throw "Installation failed (exit code: $LASTEXITCODE)"
  }

  # インストール後の PATH を現在の PowerShell に反映します。
  $machinePath = [Environment]::GetEnvironmentVariable('Path', 'Machine')
  $userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
  $env:Path = "$env:Path;$machinePath;$userPath"
  $adb = Get-Command adb.exe -CommandType Application -ErrorAction SilentlyContinue

  if (-not $adb) {
    throw 'adb.exe could not be found. Please reopen PowerShell and try running it again.'
  }
}

$adbPath = $adb.Source

Write-Host "`nADB version:"
& $adbPath version
if ($LASTEXITCODE -ne 0) { throw 'Could not retrieve the ADB version.' }

Write-Host "Starting the ADB server..."
& $adbPath start-server
if ($LASTEXITCODE -ne 0) { throw 'Failed to start the ADB server.' }

Write-Host "`Connected devices:"
& $adbPath devices -l
if ($LASTEXITCODE -ne 0) { throw 'Could not retrieve the list of connected devices.' }