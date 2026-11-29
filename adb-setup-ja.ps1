$ErrorActionPreference = 'Stop'

$adb = Get-Command adb.exe -CommandType Application -ErrorAction SilentlyContinue

if (-not $adb) {
  if (-not (Get-Command winget.exe -CommandType Application -ErrorAction SilentlyContinue)) {
    throw 'winget が見つかりません。Microsoft Store で「アプリ インストーラー」をインストールまたは更新してください。'
  }

  Write-Host 'Android SDK Platform-Tools をインストールします...'
  & winget.exe install --id Google.PlatformTools --exact --source winget
  if ($LASTEXITCODE -ne 0) {
    throw "インストールに失敗しました（終了コード: $LASTEXITCODE）。"
  }

  # インストール後の PATH を現在の PowerShell に反映します。
  $machinePath = [Environment]::GetEnvironmentVariable('Path', 'Machine')
  $userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
  $env:Path = "$env:Path;$machinePath;$userPath"
  $adb = Get-Command adb.exe -CommandType Application -ErrorAction SilentlyContinue

  if (-not $adb) {
    throw 'adb.exe が見つかりません。PowerShell を開き直して、もう一度実行してください。'
  }
}

$adbPath = $adb.Source

Write-Host "`nADB のバージョン:"
& $adbPath version
if ($LASTEXITCODE -ne 0) { throw 'ADB のバージョンを取得できませんでした。' }

Write-Host "`nADB サーバーを起動します..."
& $adbPath start-server
if ($LASTEXITCODE -ne 0) { throw 'ADB サーバーを起動できませんでした。' }

Write-Host "`n接続中の端末:"
& $adbPath devices -l
if ($LASTEXITCODE -ne 0) { throw '接続端末の一覧を取得できませんでした。' }