# ADB Setup & Uninstall for Windows
The text below is in English.

Windows で Android Debug Bridge（ADB）をセットアップ・アンインストールするための PowerShell スクリプトです。ADB の導入には WinGet を使い、セットアップ後は接続中の Android 端末を確認できます。

## 動作環境

- Windows
- Windows PowerShell 5.1 または PowerShell 7
- WinGet（ADB のインストールとアンインストールに必要）

`winget` が見つからない場合は、Microsoft Store の「アプリ インストーラー」をインストールまたは更新してください。

## セットアップ

リポジトリをダウンロードして展開し、スクリプトがあるフォルダーで PowerShell を開いて実行します。

```powershell
.\setup-adb.ps1
```

`PATH` 上に `adb.exe` が見つからない場合は、WinGet で Android SDK Platform-Tools（`Google.PlatformTools`）をインストールします。すでに ADB が使える場合は、既存のものを使用します。

その後、ADB のバージョンを表示し、ADB サーバーを起動して、接続中の端末を一覧表示します。

## アンインストール

デバッグ作業を保存・終了し、Android Studio やエミュレーターを閉じてから、表示言語に合わせて**どちらか一方**を実行してください。

**日本語版**

```powershell
.\adbuninstall-ja.ps1
```

**英語版**

```powershell
.\adbuninstall-en.ps1
```

既定では、スクリプトが想定する WinGet のインストール先と実行ファイルのパスが一致する `adb.exe` だけを `taskkill` で強制終了し、その後に WinGet で `Google.PlatformTools` をアンインストールします。強制終了すると、その ADB を使っている接続は切断されます。

> このリポジトリのスクリプトを使う前から WinGet で `Google.PlatformTools` を入れていた場合も、削除対象になります。Android Studio の SDK Manager や手動展開で入れた別のコピーは対象外です。

## トラブルシューティング

- **端末が一覧に出ない**：Android 端末で USB デバッグを有効にし、データ通信対応の USB ケーブルで接続してください。`unauthorized` と表示された場合は、端末のロックを解除し、USB デバッグの許可を承認してください。
- **インストール後に `adb.exe` が見つからない**：PowerShell を開き直し、セットアップスクリプトを再実行してください。
- **アンインストール時に `Access is denied` が出る**：Android Studio やエミュレーターを閉じても解消しない場合は、Windows を再起動し、それらのアプリを開く前に再実行してください。
- **Windows PowerShell 5.1 で日本語が文字化けする**：日本語を含む `.ps1` ファイルは **UTF-8（BOM 付き）**で保存してください。



- # ADB Setup & Uninstall for Windows

PowerShell scripts for setting up and uninstalling Android Debug Bridge (ADB) on Windows. The setup script uses WinGet to install ADB and lists connected Android devices after setup.

## Requirements

- Windows
- Windows PowerShell 5.1 or PowerShell 7
- WinGet (required to install and uninstall ADB)

If `winget` is not available, install or update **App Installer** from the Microsoft Store.

## Setup

Download and extract the repository, open PowerShell in the folder containing the scripts, and run:

```powershell
.\setup-adb.ps1
```

If `adb.exe` is not found on `PATH`, the script installs Android SDK Platform-Tools (`Google.PlatformTools`) using WinGet. If ADB is already available, the script uses the existing copy.

The script then displays the ADB version, starts the ADB server, and lists connected devices.

## Uninstall

Save your work, end any active debugging sessions, and close Android Studio and any emulators. Then run **only one** of the following scripts, depending on your preferred display language.

**Japanese**

```powershell
.\adbuninstall-ja.ps1
```

**English**

```powershell
.\adbuninstall-en.ps1
```

By default, the script uses `taskkill` to force-stop only running `adb.exe` processes whose executable path matches the expected WinGet installation path. It then uses WinGet to uninstall `Google.PlatformTools`. Force-stopping ADB disconnects any active connections using that copy.

> If you installed `Google.PlatformTools` through WinGet before using these scripts, that installation will also be removed. Separate copies installed through Android Studio's SDK Manager or extracted manually are not removed.

## Troubleshooting

- **Your device does not appear in the list:** Enable USB debugging on your Android device and connect it using a USB cable that supports data transfer. If the device is listed as `unauthorized`, unlock it and approve the USB debugging prompt.
- **`adb.exe` is not found after installation:** Close and reopen PowerShell, then run the setup script again.
- **Uninstall fails with `Access is denied`:** If closing Android Studio and any emulators does not resolve the issue, restart Windows and run the uninstall script again before reopening those apps.
- **Japanese text appears garbled in Windows PowerShell 5.1:** Save any `.ps1` files containing Japanese text as **UTF-8 with BOM**.
