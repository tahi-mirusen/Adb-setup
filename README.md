# ADB Setup & Uninstall for Windows

Windows で Android Debug Bridge（ADB）をセットアップ・アンインストールするための PowerShell スクリプトです。セットアップとアンインストールのどちらも、日本語版（JA）と英語版（EN）から選べます。

## ファイル一覧

- `adb-setup-ja.ps1`：セットアップ用（日本語版）
- `adb-setup-en.ps1`：セットアップ用（英語版）
- `adb-uninstall-ja.ps1`：アンインストール用（日本語版）
- `adb-uninstall-en.ps1`：アンインストール用（英語版）
- `platform-tools.zip`：同梱の ZIP ファイル

## 必要なもの

- Windows
- Windows PowerShell 5.1 または PowerShell 7
- WinGet（ADB のインストール・アンインストールに必要）

`winget` が見つからない場合は、Microsoft Store で「アプリ インストーラー」をインストールまたは更新してください。

## セットアップ

このリポジトリをダウンロードして展開し、スクリプトがあるフォルダーで PowerShell を開きます。使いたい言語のコマンドを**どちらか一方**だけ実行してください。

**日本語版**

```powershell
.\adb-setup-ja.ps1
```

**英語版**

```powershell
.\adb-setup-en.ps1
```

`PATH` 上に `adb.exe` が見つからない場合は、WinGet で Android SDK Platform-Tools（`Google.PlatformTools`）をインストールします。すでに ADB が使える場合は、既存のものを使用します。その後、ADB のバージョンを表示し、ADB サーバーを起動して、接続中の端末を一覧表示します。

## アンインストール

デバッグ作業を終え、Android Studio やエミュレーターを閉じてから、使いたい言語のコマンドを**どちらか一方**だけ実行してください。

**日本語版**

```powershell
.\adb-uninstall-ja.ps1
```

**英語版**

```powershell
.\adb-uninstall-en.ps1
```

既定では、スクリプトが想定する WinGet のインストール先で実行中の `adb.exe` を強制終了してから、WinGet で `Google.PlatformTools` をアンインストールします。対象の ADB を使っている接続は切断されます。

> このスクリプトを使う前から WinGet で `Google.PlatformTools` を入れていた場合も、削除対象になります。Android Studio の SDK Manager や手動展開で入れた別のコピーは対象外です。

## トラブルシューティング

- **端末が一覧に出ない**：端末で USB デバッグを有効にし、データ通信対応の USB ケーブルで接続してください。`unauthorized` と表示された場合は、端末のロックを解除し、USB デバッグの許可を承認してください。
- **インストール後に `adb.exe` が見つからない**：PowerShell を開き直して、セットアップを再実行してください。
- **アンインストール時に `Access is denied` が出る**：Android Studio やエミュレーターを閉じても解消しない場合は、Windows を再起動し、それらを開く前にアンインストールを再実行してください。
- **Windows PowerShell 5.1 で日本語が文字化けする**：日本語を含む `.ps1` ファイルが **UTF-8（BOM 付き）**で保存されているか確認してください。

- # ADB Setup & Uninstall for Windows

PowerShell scripts for setting up and uninstalling Android Debug Bridge (ADB) on Windows. Both the setup and uninstall scripts are available in Japanese (JA) and English (EN).

## Files

- `adb-setup-ja.ps1`: Setup script (Japanese)
- `adb-setup-en.ps1`: Setup script (English)
- `adb-uninstall-ja.ps1`: Uninstall script (Japanese)
- `adb-uninstall-en.ps1`: Uninstall script (English)
- `platform-tools.zip`: Included ZIP archive; not used in the steps below

## Requirements

- Windows
- Windows PowerShell 5.1 or PowerShell 7
- WinGet (required to install and uninstall ADB)

If `winget` is not available, install or update **App Installer** from the Microsoft Store.

## Setup

Download and extract this repository, then open PowerShell in the folder containing the scripts. Run **only one** of the following commands, depending on your preferred language.

**Japanese**

```powershell
.\adb-setup-ja.ps1
```

**English**

```powershell
.\adb-setup-en.ps1
```

If `adb.exe` is not found on `PATH`, the script installs Android SDK Platform-Tools (`Google.PlatformTools`) using WinGet. If ADB is already available, the script uses the existing copy. It then displays the ADB version, starts the ADB server, and lists connected devices.

## Uninstall

End any active debugging sessions and close Android Studio and any emulators. Then run **only one** of the following commands, depending on your preferred language.

**Japanese**

```powershell
.\adb-uninstall-ja.ps1
```

**English**

```powershell
.\adb-uninstall-en.ps1
```

By default, the script force-stops any `adb.exe` processes running from the expected WinGet installation path, then uses WinGet to uninstall `Google.PlatformTools`. Any active connections using that copy of ADB will be disconnected.

> If you installed `Google.PlatformTools` through WinGet before using these scripts, that installation will also be removed. Separate copies installed through Android Studio's SDK Manager or extracted manually are not removed.

## Troubleshooting

- **Your device does not appear in the list:** Enable USB debugging on your Android device and connect it using a USB cable that supports data transfer. If the device is listed as `unauthorized`, unlock it and approve the USB debugging prompt.
- **`adb.exe` is not found after installation:** Close and reopen PowerShell, then run the setup script again.
- **Uninstall fails with `Access is denied`:** If closing Android Studio and any emulators does not resolve the issue, restart Windows and run the uninstall script again before reopening those apps.
- **Japanese text appears garbled in Windows PowerShell 5.1:** Check that any `.ps1` files containing Japanese text are saved as **UTF-8 with BOM**.
