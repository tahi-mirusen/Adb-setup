param(
  [switch]$StopAdbServer = $true,

  [ValidateSet('JA', 'EN')]
  [string]$Language = 'JA'
)

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false

$messages = @{
  JA = @{
    NoWinget = 'winget が見つかりません。「アプリ インストーラー」をインストールまたは更新してください。'
    Stopping = 'WinGet 版の adb.exe を taskkill で強制終了します（PID: {0}）。'
    StopFailed = 'adb.exe を強制終了できませんでした（PID: {0}、taskkill の終了コード: {1}）。'
    StopTimeout = 'adb.exe の終了を5秒以内に確認できませんでした。再起動後にやり直してください。'
    Uninstalling = 'Android SDK Platform-Tools をアンインストールします...'
    Failed = 'アンインストールに失敗しました（終了コード: {0}）。上の WinGet のメッセージを確認してください。'
    Done = 'アンインストールが完了しました。'
  }
  EN = @{
    NoWinget = 'winget was not found. Install or update App Installer.'
    Stopping = 'Force-stopping the WinGet copy of adb.exe with taskkill (PID: {0}).'
    StopFailed = 'Could not force-stop adb.exe (PID: {0}, taskkill exit code: {1}).'
    StopTimeout = 'adb.exe did not exit within 5 seconds. Restart Windows and try again.'
    Uninstalling = 'Uninstalling Android SDK Platform-Tools...'
    Failed = 'Uninstall failed (exit code: {0}). Check the WinGet output above.'
    Done = 'Uninstall completed.'
  }
}
$text = $messages[$Language]

$winget = Get-Command winget.exe -CommandType Application -ErrorAction SilentlyContinue
if (-not $winget) {
  throw $text.NoWinget
}

if ($StopAdbServer) {
  $targetAdb = Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Packages\Google.PlatformTools_Microsoft.Winget.Source_8wekyb3d8bbwe\platform-tools\adb.exe'
  $taskkill = Join-Path $env:SystemRoot 'System32\taskkill.exe'

  foreach ($process in (Get-Process -Name adb -ErrorAction SilentlyContinue)) {
    if ($process.Path -ne $targetAdb -or $process.HasExited) {
      continue
    }

    $adbPid = $process.Id
    Write-Host ($text.Stopping -f $adbPid)
    & $taskkill /PID $adbPid /F
    $killExitCode = $LASTEXITCODE

    if ($killExitCode -ne 0 -and -not $process.HasExited) {
      throw ($text.StopFailed -f $adbPid, $killExitCode)
    }

    if (-not $process.WaitForExit(5000)) {
      throw $text.StopTimeout
    }
  }
}

Write-Host $text.Uninstalling
& $winget.Source uninstall --id Google.PlatformTools --exact --source winget --verbose-logs
$exitCode = $LASTEXITCODE

if ($exitCode -ne 0) {
  throw ($text.Failed -f $exitCode)
}

Write-Host $text.Done