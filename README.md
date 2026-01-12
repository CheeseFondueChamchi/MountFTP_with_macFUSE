# ipTIME FTP Server Mount and Mobile Connection Guide

## Table of Contents
1. [Prerequisites](#1-prerequisites)
2. [Mounting FTP Server on Mac](#2-mounting-ftp-server-on-mac)
3. [Connecting to FTP Server on iPhone](#3-connecting-to-ftp-server-on-iphone)
4. [Connecting to FTP Server on Android](#4-connecting-to-ftp-server-on-android)
5. [Troubleshooting](#5-troubleshooting)

---

## 1. Prerequisites

### ipTIME Router FTP Server Setup

1. Access ipTIME admin page: `http://192.168.0.1`
2. **Advanced Settings** → **USB/Storage** → **FTP Server**
3. Enable **FTP Server**
4. Add a user:
   - User ID: `cfc` (or your preferred name)
   - Password: `cfc1234!` (or your preferred password)
   - Permission: **Read/Write**
   - Folder: Select the folder to share
5. Click **Apply**

### External HDD Formatting (Recommended)

If you need write permissions on ipTIME, **exFAT** format is recommended:
- NTFS: May mount as read-only
- exFAT: Read/write compatible with Windows/Mac/ipTIME

### DDNS Setup (For Remote Access)

1. ipTIME admin page → **Advanced Settings** → **Special Features** → **DDNS**
2. Set hostname (e.g., `myname.ipdisk.co.kr`)
3. Apply

---

## 2. Mounting FTP Server on Mac

### 2.1 M1/M2/M3 Mac Startup Security Settings (Required)

You must change system security settings before installing macFUSE.

#### Entering Recovery Mode

1. **Shut down** your Mac
2. **Press and hold the power button** (10+ seconds)
3. Wait until "Loading startup options" appears
4. Click **Options** → **Continue**

#### Changing Security Settings

1. Top menu → **Utilities** → **Startup Security Utility**
2. Select startup disk → Click **Security Policy...**
3. Select **Reduced Security**
4. ✅ Check **Allow user management of kernel extensions from identified developers**
5. Click **OK** → Enter Mac password
6. **Restart**

### 2.2 Installing macFUSE

#### Download from Official Site (Recommended)

1. Visit https://osxfuse.github.io/
2. Download **macFUSE 4.x.x**
3. Open DMG file and install
4. During installation, **Allow System Extension** popup → Click **Open System Settings**
5. **Privacy & Security** → Click **Allow "Benjamin Fleischer"** at the bottom
6. Reboot Mac

#### Verify Installation

```bash
ls /Library/Filesystems/macfuse.fs
```

If `Contents` is displayed, installation was successful.

### 2.3 Installing rclone (Official Binary)

The Homebrew version doesn't support mounting. Official binary installation is required!

```bash
cd ~/Downloads
curl -O https://downloads.rclone.org/rclone-current-osx-arm64.zip
unzip rclone-current-osx-arm64.zip
cd rclone-*-osx-arm64
sudo cp rclone /usr/local/bin/
sudo chmod +x /usr/local/bin/rclone
```

#### Verify Installation

```bash
rclone version
```

### 2.4 Configuring rclone for FTP

```bash
rclone config
```

Configuration steps:

```
n (new)
→ Name: iptime
→ Storage: 17 (ftp)
→ host: myname.ipdisk.co.kr (or local: 192.168.0.1)
→ user: cfc
→ port: 21
→ password: y
→ Enter password: cfc1234!
→ Confirm password: cfc1234!
→ tls: Enter (false)
→ explicit_tls: Enter (false)
→ Press Enter for all remaining options
→ y (save)
→ q (quit)
```

#### Test Connection

```bash
rclone ls iptime:/
```

If file list appears, success!

### 2.5 Mounting FTP

```bash
mkdir -p ~/iptime
rclone mount iptime:/ ~/iptime --vfs-cache-mode full &
```

#### Verify

```bash
ls ~/iptime
```

You can also open `Home folder/iptime` in Finder to check.

### 2.6 Auto-Mount Setup (Auto-connect on Reboot)

#### Create Script

```bash
echo '#!/bin/bash
sleep 10
mkdir -p /Users/yourusername/iptime
/usr/local/bin/rclone mount iptime:/ /Users/yourusername/iptime --vfs-cache-mode full &' > ~/mount_iptime.sh

chmod +x ~/mount_iptime.sh
```

> ⚠️ Replace `yourusername` with your actual Mac username (e.g., hjl)

#### Add to Login Items

1. Open **System Settings**
2. **General** → **Login Items**
3. Click **+** button
4. Press **Cmd + Shift + H** (go to Home folder)
5. Select `mount_iptime.sh` → **Open**

Now it will automatically mount when Mac restarts.

### 2.7 Unmounting

```bash
umount ~/iptime
```

---

## 3. Connecting to FTP Server on iPhone

### 3.1 Recommended Apps

| App | Price | Features |
|-----|-------|----------|
| **FE File Explorer** | Free (Pro $4.99) | FTP/SMB/Cloud support |
| **Documents by Readdle** | Free | Multi-function file manager |
| **FileBrowser** | $6.99 | Powerful network support |

### 3.2 FE File Explorer Setup (Recommended)

1. Download **FE File Explorer** from App Store
2. Open app → **+** button → **FTP**
3. Enter connection info:
   - Display Name: `ipTIME NAS`
   - Host: `myname.ipdisk.co.kr` (or local: `192.168.0.1`)
   - Port: `21`
   - Username: `cfc`
   - Password: `cfc1234!`
4. **Save** → Connect

### 3.3 Playing Media Files

- Tap video/photo files in FE File Explorer for instant playback
- For large files, download first then play is recommended
- For 360° videos, **download first then open in Insta360 app**

### 3.4 Using Like Photos App

1. FE File Explorer → Open folder
2. Long-press photo/video → **Save** → Saved to Photos app
3. Or set up **Auto Sync** to automatically backup specific folders

---

## 4. Connecting to FTP Server on Android

### 4.1 Recommended Apps

| App | Price | Features |
|-----|-------|----------|
| **CX File Explorer** | Free | Easy network connection |
| **Solid Explorer** | Paid ($2.99) | Best file manager |
| **Total Commander** | Free | Requires LAN plugin |

### 4.2 CX File Explorer Setup (Recommended)

1. Download **CX File Explorer** from Play Store
2. Open app → **Network** tab
3. **Remote** → **+** button → **FTP**
4. Enter connection info:
   - Host: `myname.ipdisk.co.kr` (or local: `192.168.0.1`)
   - Port: `21`
   - Username: `cfc`
   - Password: `cfc1234!`
5. **OK** → Connect

### 4.3 Playing Media Files

- Tap video/photo in CX File Explorer → Instant playback
- To view in default Gallery app → Need to **download** file first
- 360° videos: Download first then **open in Insta360 app**

### 4.4 Using Like Gallery

#### Method 1: Streaming Playback
Play media files directly within CX File Explorer

#### Method 2: Local Download
1. Long-press file → **Copy**
2. Navigate to internal storage folder → **Paste**
3. Check in Gallery app

#### Method 3: Auto Sync with FolderSync App
1. Download **FolderSync** from Play Store
2. Add FTP account
3. Set sync folder pairs (Remote ↔ Local)
4. Periodic auto sync available

---

## 5. Troubleshooting

### Mac Issues

#### "System Extension Blocked" Error
→ System Settings → Privacy & Security → Click "Allow" at the bottom → Reboot

#### macFUSE Not Showing in systemextensionsctl
→ Need to set "Reduced Security" in Recovery Mode first

#### "not supported via Homebrew" Error When Running rclone mount
→ Uninstall Homebrew version and install official binary:
```bash
brew uninstall rclone
# Install official version (see section 2.3 above)
```

#### "530 Login incorrect" Error
→ Check User ID/Password
→ If password has special characters, try changing to a simpler password

#### Mount Folder is Empty
→ Unmount and try again:
```bash
umount ~/iptime
rclone mount iptime:/ ~/iptime --vfs-cache-mode full &
```

### Mobile Issues

#### Cannot Connect
1. Check if on the same WiFi network (for local access)
2. Verify DDNS address for remote access
3. Check FTP port (21) firewall

#### Slow Speed
- Remote (VPN/DDNS) access: Limited by home internet **upload** speed
- Local (LAN) access: 5GHz WiFi recommended
- If router USB port is 2.0, there will be speed limitations

#### 360° Videos Not Displaying Properly
→ Regular viewers have limitations, **open in Insta360 app**
→ Download locally first then open in app

---

## Appendix: Connection Info Example

| Item | Local (At Home) | Remote (Outside) |
|------|-----------------|------------------|
| Host | 192.168.0.1 | myname.ipdisk.co.kr |
| Port | 21 | 21 |
| Username | cfc | cfc |
| Password | cfc1234! | cfc1234! |
| Protocol | FTP | FTP |

---

## Appendix: Speed Reference

| Connection Type | Expected Speed |
|-----------------|----------------|
| LAN Wired | 50~100 MB/s |
| LAN WiFi 5GHz | 20~50 MB/s |
| Remote (100Mbps upload) | 8~10 MB/s |
| Remote (500Mbps upload) | 40~50 MB/s |

> Remote speed is determined by your home internet's **upload** speed.

