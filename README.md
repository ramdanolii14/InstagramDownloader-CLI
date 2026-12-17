# Instagram Archive

[![Desktop App Checks](https://github.com/ramdanolii14/InstagramDownloader-CLI/actions/workflows/desktop-checks.yml/badge.svg?branch=main)](https://github.com/ramdanolii14/InstagramDownloader-CLI/actions/workflows/desktop-checks.yml)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)
[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB.svg)](https://www.python.org/)

Instagram Archive is a desktop application and command-line tool for archiving Instagram profile content you own or are authorized to save.

The desktop interface is built with Python and Tkinter. The Linux CLI uses Bash. Downloads are handled primarily by [gallery-dl](https://github.com/mikf/gallery-dl), with [yt-dlp](https://github.com/yt-dlp/yt-dlp) for video support.

## Features

- Archive available posts, reels, photos, tagged posts, reposts, stories, highlights, profile avatars, and profile information.
- Choose content categories and a local output directory.
- Monitor download progress, speed, and activity logs.
- Resume archive runs and skip previously downloaded items.
- Use the desktop interface on Windows or Linux, or the Bash CLI on Linux.

Content availability depends on Instagram, account permissions, authentication, and the installed extractor version.

## Requirements

**Desktop application**
- Python 3.10 or later
- Tkinter
- Internet connection

**Linux CLI**
- Bash 4 or later
- Internet connection
- The launcher installs or checks for `gallery-dl` and `yt-dlp` using your distribution's package tools.

## Installation and Usage

### Windows desktop

1. Install [Python 3.10+](https://www.python.org/downloads/windows/) and enable **Add Python to PATH**.
2. Clone the repository:

   ```powershell
   git clone https://github.com/ramdanolii14/InstagramDownloader-CLI.git
   cd InstagramDownloader-CLI
   ```

3. Run `install_windows.bat`.
4. Run `run_windows.bat`.

### Linux desktop

Install Python 3.10+, pip, and your distribution's Tkinter package. Then run:

```bash
git clone https://github.com/ramdanolii14/InstagramDownloader-CLI.git
cd InstagramDownloader-CLI
python3 -m pip install -r requirements.txt
python3 app.py
```

### Linux CLI

Run the included launcher:

```bash
git clone https://github.com/ramdanolii14/InstagramDownloader-CLI.git
cd InstagramDownloader-CLI
./ig.sh
```

On the first run, follow the prompts to configure your Instagram cookies or session. The launcher checks the required downloader tools and reuses the local configuration on later runs.

To run the underlying CLI script directly, use `./ig-cli.sh`.

## Using the Desktop App

1. Open **Download Account**.
2. Enter an Instagram username or profile URL.
3. Select a browser-exported `cookies.txt` file from an account you control.
4. Choose an output directory and the content categories to archive.
5. Start the download and monitor its progress.

The CLI guides you through its initial authentication setup, then asks for the target username and output directory.

## Download Location

Files are saved in the destination directory under a folder for the target username. The archive database and download log are kept with that account's files.

Keep `.gallery-dl-archive.sqlite3` to preserve download history and allow later runs to skip completed items.

## Security and Responsible Use

- Only archive content you own or have permission to save.
- Do not use this application to bypass private account restrictions or other access controls.
- Treat `cookies.txt` and session IDs like passwords. Never commit or share them.
- Respect account privacy, copyright, and applicable platform terms.

Instagram Archive is an independent project and is not affiliated with or endorsed by Instagram or Meta.

## Dependencies

- [gallery-dl](https://github.com/mikf/gallery-dl)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp)
- [Python](https://www.python.org/)
- [Tkinter](https://docs.python.org/3/library/tkinter.html)

## License

This project is licensed under the [GNU General Public License v3.0](LICENSE).

## Author

**Ramdan Olii**

- [GitHub Profile](https://github.com/ramdanolii14)
- [Repository](https://github.com/ramdanolii14/InstagramDownloader-CLI)
