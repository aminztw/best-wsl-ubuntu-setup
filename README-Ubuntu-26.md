# 最佳 WSL + Ubuntu 26 環境設定

這份文件主要是用來快速設定 WSL 2 上的 Ubuntu 26 環境，包含了常用的工具、配置、程式語言執行隊列與 AI 程式設計代理人設定。

---

## 目錄

1. [設定 Windows Terminal 終端機環境](#1-設定-windows-terminal-終端機環境)
2. [安裝與初始化 WSL 2 服務](#2-安裝與初始化-wsl-2-服務)
3. [基礎系統與 Shell 開發環境設定](#3-基礎系統與-shell-開發環境設定)
4. [必備 CLI 工具集與現代化替代方案](#4-必備-cli-工具集與現代化替代方案)
5. [程式語言與執行隊列 (Development Runtimes)](#5-程式語言與執行隊列-development-runtimes)
6. [版本控制與雲端 CLI 工具](#6-版本控制與雲端-cli-工具)
7. [AI 程式設計代理人 (AI Coding Agents)](#7-ai-程式設計代理人-ai-coding-agents)
8. [WSL 2 網路與容器進階配置](#8-wsl-2-網路與容器進階配置)
9. [相關連結](#9-相關連結)

---

## 1. 設定 Windows Terminal 終端機環境

設定 WSL + Ubuntu 26 環境的第一步就是選一個好用的終端機環境，這樣可以讓你在 Windows 上更方便地使用 WSL。

這裡我唯一推薦 [Windows Terminal](https://github.com/microsoft/terminal) 應用程式，沒有之一！✨

如果你還沒有安裝 Windows Terminal，可以從 Microsoft Store 下載：

- [Windows Terminal - 在 Windows 上免費下載並安裝 | Microsoft Store](https://aka.ms/terminal)

你也可以安裝預覽版的 Windows Terminal，這樣可以體驗最新的功能和改進：

- [Windows Terminal Preview - 在 Windows 上免費下載並安裝 | Microsoft Store](https://aka.ms/terminal-preview)

想用命令列快速安裝也可以執行：

```sh
winget install --id Microsoft.WindowsTerminal -e
```

基本參數設定請參考 [Install and get started setting up Windows Terminal](https://learn.microsoft.com/en-us/windows/terminal/install?WT.mc_id=DT-MVP-4015686) 文件。

我一定會做的設定，就是調整終端機中要使用的預設字型，請參考 [Appearance profile settings in Windows Terminal](https://learn.microsoft.com/en-us/windows/terminal/customize-settings/profile-appearance?WT.mc_id=DT-MVP-4015686) 進行設定，這個步驟超級重要！🔥

字型部分我也是唯一推薦 `JetBrainsMonoNL Nerd Font Mono` 字型，這個字型有很多好用的圖示，並且支援程式碼等寬顯示，非常美觀。但記得不要去 [JetBrains](https://www.jetbrains.com/lp/mono/) 官網下載字型，要去 [Nerd Fonts - Iconic font aggregator, glyphs/icons collection, & fonts patcher](https://www.nerdfonts.com/font-downloads) 下載名為 `JetBrainsMono Nerd Font` 的字型檔案回來，然後壓縮檔中有很多字型檔，你只需要安裝以下這四個字型：

1. `JetBrainsMonoNLNerdFontMono-Bold.ttf`
1. `JetBrainsMonoNLNerdFontMono-BoldItalic.ttf`
1. `JetBrainsMonoNLNerdFontMono-Light.ttf`
1. `JetBrainsMonoNLNerdFontMono-Regular.ttf`

記得在 Windows Terminal 的設定中，將「預設設定檔」的字型設定為 `JetBrainsMonoNL Nerd Font Mono` 字體。

另外，我也建議將 `Default` > `Appearance` 的 **Automatically adjust lightness of indistinguishable text** (`adjustIndistinguishableColors`) 設定為 **Only for colors in the color scheme** (`indexed`)，這樣可以讓你在開啟 WSL 的時候，獲得比較清晰的文字顏色！✊

---

## 2. 安裝與初始化 WSL 2 服務

請參考微軟官網的 [How to install Linux on Windows with WSL](https://learn.microsoft.com/en-us/windows/wsl/install?WT.mc_id=DT-MVP-4015686) 文件。

現在只要以系統管理者身份執行以下命令就可以安裝完畢：

```sh
wsl --install
```

查詢有多少 Linux 發行版可供安裝：

```sh
wsl --list --online
```

```txt
The following is a list of valid distributions that can be installed.
Install using 'wsl.exe --install <Distro>'.

NAME                            FRIENDLY NAME
Ubuntu                          Ubuntu
Ubuntu-26.04                    Ubuntu 26.04 LTS
Ubuntu-24.04                    Ubuntu 24.04 LTS
Ubuntu-22.04                    Ubuntu 22.04 LTS
openSUSE-Tumbleweed             openSUSE Tumbleweed
openSUSE-Leap-16.0              openSUSE Leap 16.0
SUSE-Linux-Enterprise-15-SP7    SUSE Linux Enterprise 15 SP7
SUSE-Linux-Enterprise-16.0      SUSE Linux Enterprise 16.0
kali-linux                      Kali Linux Rolling
Debian                          Debian GNU/Linux
AlmaLinux-8                     AlmaLinux OS 8
AlmaLinux-9                     AlmaLinux OS 9
AlmaLinux-Kitten-10             AlmaLinux OS Kitten 10
AlmaLinux-10                    AlmaLinux OS 10
archlinux                       Arch Linux
FedoraLinux-44                  Fedora Linux 44
FedoraLinux-43                  Fedora Linux 43
eLxr                            eLxr 12.12.0.0 GNU/Linux
OracleLinux_7_9                 Oracle Linux 7.9
OracleLinux_8_10                Oracle Linux 8.10
OracleLinux_9_5                 Oracle Linux 9.5
SUSE-Linux-Enterprise-15-SP6    SUSE Linux Enterprise 15 SP6
```

安裝 Ubuntu-26.04 LTS 發行版本：

```sh
wsl --install -d Ubuntu-26.04
```

查看目前正在運作的 Linux 發行版本：

```sh
wsl --list --verbose
```

更新 [WSL 2 核心](https://aka.ms/wsl2kernel)： (這個步驟很重要)

```sh
wsl --update
```

設定預設 `wsl.exe` 啟用的 Linux 發行版本：

```sh
wsl --set-default Ubuntu-26.04
```

若要移除 `Ubuntu-26.04` 發行版本，可以使用以下命令：

```sh
wsl --unregister Ubuntu-26.04
```

### 設定 Linux 使用者名稱和密碼

首次登入會需要設定一組自己的帳號密碼：

```sh
wsl
```

日後想以 `root` 身份登入可以使用：

```sh
wsl -u root
```

你有了 `root` 權限後，可以使用以下命令來設定任意使用者的密碼：

```txt
passwd <username>
```

### 設定無密碼變身 `root` 執行

因為 WSL 主要是**個人使用**為主，所以我會建議設定無密碼變身 `root` 執行，這樣可以更方便地使用 `sudo` 命令。

```sh
echo "will ALL=(ALL:ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/will
```

請記得將上述命令的 `will` 置換成你首次登入 WSL 時註冊的帳號，如果你的帳號叫 `david` 的話，命令就是：

```sh
echo "david ALL=(ALL:ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/david
```

---

## 3. 基礎系統與 Shell 開發環境設定

部分設定參考自 [Set up a WSL development environment](https://learn.microsoft.com/en-us/windows/wsl/setup/environment?WT.mc_id=DT-MVP-4015686) 文件，但大多是我個人的經驗與習慣。

### 隨時更新 Ubuntu 到最新版本

```sh
sudo apt update && sudo apt upgrade -y
```

> [!TIP]
> 建議不要執行 `sudo apt dist-upgrade -y`

### 設定作業系統時區

如果時區不正確才需要調整，以下是設定時區到 `Asia/Taipei` 的命令：

```sh
# set timezone to +0800
sudo timedatectl set-timezone Asia/Taipei
```

### 設定 Bash 環境

```sh
# profile setup
cat <<'EOF' | tee -a ~/.profile
# 這是從 WSL 取得 Windows 使用者名稱最快且無須額外安裝工具的原生方法
export WINDOWS_USERNAME=$(cmd.exe /c "echo %USERNAME%" 2>/dev/null | tr -d '\r')

# 針對暗色背景終端機的明亮色彩配置
export JQ_COLORS="33:93:93:96:92:97:1;97:4;97"

export EDITOR=vim
export GPG_TTY=$(tty)
EOF

# bash setup
cat <<'EOF' | tee -a ~/.bashrc
# Enable programmable completion features
shopt -u direxpand
shopt -s no_empty_cmd_completion

# 用 open 命令在 Windows 開啟網頁、檔案或資料夾 (例: open https://google.com 或 open .)
alias open='cmd.exe /c start'
alias explorer='explorer.exe .'
EOF

# inputrc setup
cat <<'EOF' | tee -a ~/.inputrc
set bell-style none
EOF

# ssh setup (使用 Ed25519 現代安全演算法)
ssh-keygen -t ed25519 -f $HOME/.ssh/id_ed25519 -P ""
touch ~/.ssh/authorized_keys
chmod 700 ~/.ssh
chmod 600 ~/.ssh/authorized_keys
# Remember add your SSH key to GitHub: $(cat ~/.ssh/id_ed25519.pub)"

# setup workspace
mkdir -p ~/projects

# setup VS Code
code .
```

### 設定華麗的 Bash 提示符號

這裡我推薦用 [Starship](https://starship.rs/) 來當作為 Bash 的提示符號，這個工具非常輕量且功能強大，可以讓你的終端機看起來既美觀又實用。

```sh
# Install Starship
curl -sS https://starship.rs/install.sh | sh -s -- -y

# 參考設定 https://starship.rs/config/
mkdir -p ~/.config && touch ~/.config/starship.toml

# 安裝預設主題 https://starship.rs/presets/catppuccin-powerline
starship preset catppuccin-powerline -o ~/.config/starship.toml

# 修改 line_break 設定，啟用換行顯示
sed -i '/^\[line_break\]/,/^\[/ s/disabled = true/disabled = false/' ~/.config/starship.toml

cat <<'EOF' | tee -a ~/.bashrc > /dev/null
eval "$(starship init bash)"
EOF

source ~/.bashrc
```

### 安裝 [fzf](https://github.com/junegunn/fzf) 工具

這是一個非常強大的命令列模糊搜尋工具，可以讓你在終端機中快速找到檔案或目錄。

```sh
# 安裝最新版
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install --all

# 設定按下 Ctrl-R 的時候，可以用 Tab 鍵來選取搜尋到的命令
echo "export FZF_CTRL_R_OPTS='--bind=tab:accept'" | tee -a ~/.bashrc

source ~/.bashrc
```

💡 常用快速鍵：

1. 按下 `Ctrl-R` 可以快速搜尋歷史命令
2. 按下 `Ctrl-T` 可以快速搜尋檔案 (從當前資料夾開始找起)

### 安裝 [better-rm](https://github.com/doggy8088/better-rm) 工具

這是一個更安全的 `rm` 命令替代方案，主要目的是防止誤刪重要檔案與目錄。與傳統的 `rm` 命令不同，`better-rm` 不會永久刪除檔案，而是將它們移至垃圾桶目錄(預設為 `~/.Trash`)，方便事後還原。

```sh
# 快速安裝 better-rm
curl -sSL https://raw.githubusercontent.com/doggy8088/better-rm/main/install.sh | bash

source ~/.bashrc

# 驗證安裝
rm --version
```

> [!TIP]
> 如果需要使用系統原生的 `rm` 命令，可以使用完整路徑 `/bin/rm` 或用反斜線 `\rm`。

### 設定 Vim 編輯器

Vim 是一個非常強大的文字編輯器，雖然它的學習曲線有點陡峭，但一旦掌握了，就會發現它的效率非常高。

```sh
cat <<EOF | tee ~/.vimrc
syntax on
set encoding=utf-8
set background=dark

let &t_SI .= "\<Esc>[?2004h"
let &t_EI .= "\<Esc>[?2004l"

inoremap <special> <expr> <Esc>[200~ XTermPasteBegin()

function! XTermPasteBegin()
  set pastetoggle=<Esc>[201~
  set paste
  return ""
endfunction

" 讓 .log 視為特定語言（例如 message / syslog）
augroup LogSyntax
  autocmd!
  autocmd BufNewFile,BufRead *.log setlocal filetype=messages
augroup END

augroup LogHighlight
  autocmd!
  autocmd FileType messages syntax match LogError "ERROR"
  autocmd FileType messages syntax match LogWarn  "WARN"
  autocmd FileType messages syntax match LogInfo  "INFO"
  autocmd FileType messages highlight LogError ctermfg=Red
  autocmd FileType messages highlight LogWarn  ctermfg=Yellow
  autocmd FileType messages highlight LogInfo  ctermfg=Cyan
augroup END
EOF

# Copy vimrc to root
cat ~/.vimrc | sudo tee /root/.vimrc
```

---

## 4. 必備 CLI 工具集與現代化替代方案

這些工具可以幫助你更方便地使用 Linux 環境，特別是對於開發者來說，這些工具都是必不可少的。

### 4.1 一鍵安裝核心 CLI 套件

```sh
# 建立自用的執行檔目錄
mkdir -p ~/.local/bin

# Installing essential packages...
sudo apt update && sudo apt install -y xdg-utils \
  build-essential ripgrep jq rclone moreutils btop bat zip zstd gnupg2 \
  bind9-dnsutils strace \
  python3 python3-pip python-is-python3 \
  ffmpeg 7zip poppler-utils fd-find zoxide libvips-tools libimage-exiftool-perl fastfetch

# 將 batcat 與 fdfind 建立 symbolic link 方便日後使用
ln -sf /usr/bin/batcat ~/.local/bin/bat
ln -sf /usr/bin/fdfind ~/.local/bin/fd

# jq: https://github.com/jqlang/jq
curl -sL https://github.com/jqlang/jq/releases/latest/download/jq-linux64 -o ~/.local/bin/jq && chmod +x ~/.local/bin/jq

# yq: https://github.com/mikefarah/yq
curl -sL https://github.com/mikefarah/yq/releases/latest/download/yq_linux_amd64 -o ~/.local/bin/yq && chmod +x ~/.local/bin/yq

# DotSlash: https://dotslash-cli.com/
curl -LSfs "https://github.com/facebook/dotslash/releases/latest/download/dotslash-ubuntu-22.04.$(uname -m).tar.gz" | tar fxz - -C ~/.local/bin

# doggo: https://github.com/mr-karan/doggo
curl -sS https://raw.githubusercontent.com/mr-karan/doggo/main/install.sh | sh -s -- -b ~/.local/bin

source ~/.profile
```

### 4.2 常用 CLI 工具與現代化替代方案對照表

| 工具分類 | 推薦工具 | 傳統替代工具 | 專案連結與特色說明 |
| :--- | :--- | :--- | :--- |
| **系統資訊** | **`fastfetch`** | `wslu`/`wslsys` | [fastfetch](https://github.com/fastfetch-cli/fastfetch)：極速且精美的系統與 WSL 資訊展示工具 |
| **目錄跳轉** | **`zoxide` (`z`)** | `cd` | [zoxide](https://github.com/ajeetdsouza/zoxide)：聰明的目錄跳轉工具，依使用頻率與歷史紀錄自動記憶路徑 |
| **全文搜尋** | **`ripgrep` (`rg`)** | `grep` / `ack` / `ag` | [ripgrep](https://github.com/BurntSushi/ripgrep)：Rust 開發的極速搜尋工具，自動過濾 `.gitignore` |
| **檔案搜尋** | **`fd` (`fd-find`)** | `find` | [fd](https://github.com/sharkdp/fd)：語法極簡且速度快的檔名與目錄搜尋工具 |
| **檢視內容** | **`bat`** | `cat` | [bat](https://github.com/sharkdp/bat)：支援語法高亮與 Git 變更標示的檔案檢視器 |
| **檔案管理** | **`yazi`** | `ranger` / `mc` | [yazi](https://yazi-rs.github.io/)：Rust 開發的極速非同步終端機檔案管理器 |
| **DNS 查詢** | **`doggo`** | `dig` / `nslookup` | [doggo](https://github.com/mr-karan/doggo)：現代 DNS 查詢工具，支援 DoH/DoT/DoQ 加密查詢與彩色表格輸出 |
| **檔案傳輸** | **`rclone`** | `lftp` | [rclone](https://rclone.org/)：功能強大的雲端與多協定 (SFTP/FTP/S3) 檔案傳輸與同步工具 |
| **圖像處理** | **`libvips-tools`** | `imagemagick` | [libvips](https://github.com/libvips/libvips)：串流架構圖像處理，速度快 4~8 倍且省 90% 記憶體 |
| **JSON 解析** | **`jq`** / **`jaq`** | - | [jq](https://jqlang.org/) / [jaq](https://github.com/0x0584/jaq)：JSON 解析器 (極致效能需求可選用 Rust `jaq`) |
| **YAML 解析** | **`yq`** | - | [yq](https://github.com/mikefarah/yq)：支援 YAML/JSON/INI/XML 的命令列解析器 |
| **Python 管理**| **`uv`** | `pip` / `pipx` | [uv](https://docs.astral.sh/uv/)：Rust 開發的超高速 Python 套件與虛擬環境管理器 (PEP 668) |
| **元資料處理**| **`exiftool`** | - | [ExifTool](https://exiftool.org/)：多媒體相片元資料 (EXIF/IPTC/GPS) 讀寫與擦除工具 (`libimage-exiftool-perl`) |
| **CLI 版控分發**| **`dotslash`** | - | [DotSlash](https://dotslash-cli.com/)：Meta 開源之極輕量 CLI 二進位檔自動下載與版本控管工具 |
| **系統監控** | **`btop`** | `top` / `htop` | [btop](https://github.com/aristocratos/btop)：華麗且互動式的系統資源與效能監控面板 |
| **UNIX 工具** | **`moreutils`** | - | [moreutils](https://github.com/pgdr/moreutils)：補齊傳統 UNIX 工具缺口 (如 `sponge`, `ts`, `combine`) |

### 4.3 實用工具操作指南與範例

#### 1. 全文檢索搜尋 (`ripgrep` / `rg`)
預設會自動讀取 `.gitignore` 並過濾 `node_modules`、隱藏檔與二進位檔。
- **遞迴搜尋關鍵字**：`rg "keyword"`
- **指定檔案類型搜尋**：`rg -t py "def process"` 或 `rg -t js "async function"`
- **不區分大小寫搜尋**：`rg -i "error_log"`
- **包含隱藏檔與 ignore 檔案**：`rg -u "SECRET_KEY"`

#### 2. 高效圖像處理 (`libvips-tools`)
採用管道串流（Demand-driven streaming）架構，處理大圖與批次轉檔時速度極快。
- **查看圖片資訊與解析度**：`vipsheader input.jpg`
- **極速產生指定寬度縮圖**：`vips thumbnail input.jpg output.webp 800`
- **批次/快速轉檔 (如 PNG 轉 WebP)**：`vips copy input.png output.webp`

#### 3. 照片隱私與元資料管理 (`exiftool`)
- **讀取相片完整元資料 (EXIF/GPS/拍攝參數)**：`exiftool photo.jpg`
- **抹除照片中的所有隱私元資料 (防地理位置外洩)**：`exiftool -all= photo.jpg`
- **依照片拍攝時間批次重新命名**：`exiftool '-FileName<CreateDate' -d %Y%m%d_%H%M%S.%%e .`

#### 4. 高效 JSON 解析器 (`jaq`)
`jaq` 與 `jq` 語法 99% 相容，但執行速度更快且語法錯誤提示更親切。
- **安裝方式**：`cargo install jaq` *(請先參照 5.1 節安裝 Rust)*
- **常用範例**：`jaq '.' data.json` 或 `jaq -r '.users[].name' data.json`

#### 5. 現代化 DNS 查詢工具 (`doggo`)
[doggo](https://github.com/mr-karan/doggo) 是傳統 `dig` 與 `nslookup` 命令的現代化替代工具。除了傳統 UDP/TCP DNS 外，更原生支援 DNS over HTTPS (DoH)、DNS over TLS (DoT) 與 DNS over QUIC (DoQ) 加密查詢，具備表格化彩色高亮與 JSON 格式輸出。（*安裝方式已整合至 4.1 節一鍵安裝指令中*）

- **實用操作指南與範例**：
  1. **標準 DNS 查詢（預設彩色表格顯示 A 記錄）**：
     ```sh
     doggo example.com
     ```
  2. **一次查詢多種記錄型態 (A, MX, TXT, NS)**：
     ```sh
     doggo example.com MX TXT NS
     ```
  3. **指定特定 DNS 伺服器 (如 Cloudflare 1.1.1.1 或 Google 8.8.8.8)**：
     ```sh
     doggo example.com @1.1.1.1
     ```
  4. **使用加密 DNS over HTTPS (DoH) 進行查詢**：
     ```sh
     doggo example.com --doh https://cloudflare-dns.com/dns-query
     ```
  5. **輸出 JSON 格式（適合腳本搭配 `jq` / `jaq` 處理）**：
     ```sh
     doggo example.com --json | jq .
     ```

#### 6. 跨平台 CLI 工具自動分發 (`dotslash`)
[DotSlash](https://dotslash-cli.com/) 是由 Meta (Facebook) 開源的命令列工具。它允許團隊在 Git 儲存庫中僅放入極輕量的純文字腳本檔（幾百位元組），當開發者執行該腳本時，DotSlash 會：（*安裝方式已整合至 4.1 節一鍵安裝指令中*）
1. **自動識別系統與架構**：辨識當前是 Linux、macOS 或 Windows (x86_64 / arm64)。
2. **自動下載與安全校驗**：從指定 URL 自動下載對應平台的二進位檔，並比對 SHA-256 雜湊值（快取於 `~/.cache/dotslash/`）。
3. **無縫執行**：透明接管並執行目標二進位檔，完全解決團隊內部 CLI 工具版本不一致與 Git repo 體積過大的問題。

#### 7. 現代 Linux 與 WSL 原生替代說明
- **WSL 工具包 (`wslu`)**：已無需安裝 `wslu`。開網頁/檔案可直接使用原生 `cmd.exe /c start`（別名 `open`），取得 Windows 使用者名稱可呼叫極輕量的 `cmd.exe /c "echo %USERNAME%"`。
- **網路診斷 (`net-tools`)**：Linux 已原生內建 **`iproute2`** 工具集（`ip a` 替代 `ifconfig`、`ss -tulpn` 替代 `netstat`），無需安裝已廢棄的 `net-tools`。

---

## 5. 程式語言與執行隊列 (Development Runtimes)

### 安裝 Rust 編譯環境

建議優先安裝 Rust 環境，因為後續的許多現代 CLI 工具 (如 `jaq`、`yazi`) 均可透過 Rust 的 `cargo` 進行安裝。

```sh
# Install Rust: https://www.rust-lang.org/tools/install
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
source "$HOME/.cargo/env"
# Upgrade Rust is you already installed long time ago
rustup update stable
```

若要安裝 [jaq](https://github.com/0x0584/jaq) 與 [yazi](https://github.com/sxyazi/yazi) 工具可以用 Rust 的 `cargo` 來安裝：

```sh
# jaq: https://github.com/0x0584/jaq
cargo install jaq

# yazi: https://yazi-rs.github.io/
cargo install --force yazi-build

# Catppuccin Frappe Flavor for Yazi
# https://github.com/yazi-rs/flavors/tree/main/catppuccin-frappe.yazi

ya pkg add yazi-rs/flavors:catppuccin-frappe
cat <<'EOF' | tee -a ~/.config/yazi/theme.toml > /dev/null
[flavor]
dark = "catppuccin-frappe"
EOF

# 建立 y 命令，方便在終端機中使用 yazi
cat <<'EOF' | tee -a ~/.bashrc > /dev/null
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}
EOF
```

### 設定 Node.js 環境

我會建議用 [nvm](https://github.com/nvm-sh/nvm) (Node Version Manager) 來管理 Node.js 的版本，這樣可以方便地切換不同的 Node.js 版本，真的可以減少很多麻煩事。

```sh
curl -s -o- https://raw.githubusercontent.com/nvm-sh/nvm/$(curl -s "https://api.github.com/repos/nvm-sh/nvm/releases/latest" | jq -r .tag_name)/install.sh | bash
source ~/.bashrc
nvm install 24
nvm use 24
nvm alias default 24
node -v
```

### 安裝 [uv](https://docs.astral.sh/uv/getting-started/installation/) 工具 (Python)

```sh
curl -LsSf https://astral.sh/uv/install.sh | sh
uv -V
```

如果要執行一個 Python 程式，可以這樣執行：

```sh
# 先初始化 Python 執行環境
uv venv

# 就可以執行任意 Python 程式了
uv run python -c 'print("Hello World")'

# 用 AIChat 快速生成範例程式
aichat -r %code% 'write a basic python program. no code fence. no explain. just give me code. more than just print.' > main.py

# 直接透過 uv 執行該程式
uv run main.py
```

### 安裝 .NET SDK

建議參考 [Install .NET SDK or .NET Runtime on Ubuntu](https://learn.microsoft.com/en-us/dotnet/core/install/linux-ubuntu-install) 文件進行安裝即可。

```sh
sudo apt-get update && sudo apt-get install -y dotnet-sdk-10.0
```

---

## 6. 版本控制與雲端 CLI 工具

### 設定 Git 環境

```sh
# git setup
npx -y @willh/git-setup --name 'Your Name' --email username@gmail.com
```

> [!TIP]
> 這個 [@willh/git-setup](https://www.npmjs.com/package/@willh/git-setup) 是我多年前開發的小工具，換新電腦的時候很實用，支援跨平臺自動設定 Git 常見參數。

以下命令可以讓你在 WSL 直接跟 Windows 共用同一個 [Git Credential Manager (GCM)](https://github.com/GitCredentialManager/git-credential-manager) 來管理認證：

```sh
git config --global credential.helper "/mnt/c/Program\ Files/Git/mingw64/bin/git-credential-manager.exe"
```

如果您打算使用 Azure Repos 或 Azure DevOps，則需要進行一些額外的設定，以確保在多個不同 Azure DevOps 組織下的 Azure Repos 可以使用不同的使用者認證：

```sh
git config --global credential.https://dev.azure.com.useHttpPath true
```

> 相關文章: [如何使用 Git Credential Manager 快速清除 Azure Repos 使用者認證快取](https://blog.miniasp.com/post/2022/05/18/Clear-Azure-Repos-Authority-Cache-using-Git-Credential-Manager)

### 安裝 [GitHub CLI](https://cli.github.com/)

> [Installing gh on Linux and BSD](https://github.com/cli/cli/blob/trunk/docs/install_linux.md)

```sh
(type -p wget >/dev/null || (sudo apt update && sudo apt-get install wget -y)) \
    && sudo mkdir -p -m 755 /etc/apt/keyrings \
        && out=$(mktemp) && wget -nv -O$out https://cli.github.com/packages/githubcli-archive-keyring.gpg \
        && cat $out | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null \
    && sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
    && sudo mkdir -p -m 755 /etc/apt/sources.list.d \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null \
    && sudo apt update \
    && sudo apt install gh -y

gh help environment

source ~/.bashrc
```

第一次使用需要手動登入 GitHub 才能擁有必要的權限：

```sh
gh auth login --web -h github.com
gh auth status
```

```txt
github.com
  ✓ Logged in to github.com account doggy8088 (/home/will/.config/gh/hosts.yml)
  - Active account: true
  - Git operations protocol: https
  - Token: gho_************************************
  - Token scopes: 'gist', 'read:org', 'repo', 'workflow'
```

### 安裝 Azure CLI

```sh
echo "Installing Azure CLI..."
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
az version

# 登入
az login

# login with a tenant ID
# az login --tenant 00000000-0000-0000-0000-000000000000

# 查看登入狀態
az account show

# 更新訂用帳戶清單
az account clear
az login

# 登出
az logout
```

更新升級

```sh
az upgrade -y
```

### 安裝 Google Cloud SDK

```sh
echo "Installing Google Cloud SDK..."
curl -sSL https://sdk.cloud.google.com | bash
source  ~/.bashrc
gcloud init
```

---

## 7. AI 程式設計代理人 (AI Coding Agents)

### 安裝 [GitHub Copilot CLI](https://github.com/github/copilot-cli/) 程式設計代理人工具

```sh
# 安裝 Copilot CLI (Node.js)
npm install -g @github/copilot

# 查看版本
copilot -v
```

基本上 GitHub CLI 已經登入的話，GitHub Copilot CLI 也會自動共用登入狀態，所以你只要執行以下命令就可以了：

```sh
copilot
```

### 安裝 [Google Antigravity CLI (agy)](https://antigravity.google/) 程式設計代理人工具

Google Antigravity CLI (`agy`) 是 Google 官方推出的現代化 AI 程式設計代理人 CLI 工具。

```sh
# 安裝 Antigravity CLI (agy)
curl -fsSL https://antigravity.google/cli/install.sh | bash && agy -v

# 啟動並進行登入
agy
```

> [!NOTE]
> Antigravity CLI 的全域設定會自動管理並儲存於 `~/.gemini/antigravity-cli/settings.json` 中。
> 
> 若想快速在各個專案根目錄互動式建立 `.gemini/settings.json`（設定 Context 檔案、偏好編輯器、顯示主題、以及自動配置 GitHub & Context7 MCP 伺服器），可以安裝 **[gemini-init](https://github.com/doggy8088/gemini-init)** 設定精靈：
> 
> ```sh
> mkdir -p ~/.local/bin && curl -sSL https://github.com/doggy8088/gemini-init/raw/main/gemini-init -o ~/.local/bin/gemini-init && chmod +x ~/.local/bin/gemini-init
> 
> # 在專案目錄下執行互動式精靈
> gemini-init
> ```

### 安裝 [Claude Code](https://www.anthropic.com/claude-code) 程式設計代理人工具

```sh
curl -fsSL https://claude.ai/install.sh | bash
```

安裝 [SuperClaude V4](https://github.com/SuperClaude-Org/SuperClaude_Framework) (需要有 Python 3 才能裝)

```sh
uvx SuperClaude install
```

### 安裝 [AIChat](https://github.com/sigoden/aichat) 工具

[AIChat: All-in-one LLM CLI Tool](https://github.com/sigoden/aichat) 是一個多合一的 LLM CLI 工具，具有 Shell 助理、CMD & REPL 模式、RAG、AI 工具與代理等功能，讓你再也不必記憶指令。

可使用 Rust 的 `cargo` 進行一鍵安裝：

```sh
cargo install aichat
aichat -V
```

設定使用 Gemini 來讓 [AIChat](https://github.com/sigoden/aichat) 回答問題，你可以從 <https://ai.dev/app/apikey> 取得免費金鑰：

```sh
cat <<'EOF' | tee -a ~/.profile
export GEMINI_API_KEY='YOUR_GEMINI_API_KEY'
export AICHAT_PLATFORM=gemini
# 追求高品質回應，可用 gemini-3.5-flash 模型
#export AICHAT_MODEL=gemini:gemini-3.5-flash
# 追求高效率回應，可用 gemini-3.5-flash-lite 模型
export AICHAT_MODEL=gemini:gemini-3.5-flash-lite
EOF

source ~/.profile
```

> [!TIP]
> 完整設定可以參見 <https://github.com/sigoden/aichat/wiki/Environment-Variables>

第一次用 [AIChat](https://github.com/sigoden/aichat) 要先更新模型清單：

```sh
aichat --sync-models
```

### 安裝 [Codex CLI](https://github.com/openai/codex) 程式設計代理人工具

以下是 Codex CLI 的安裝方式：

```sh
# 安裝 Codex CLI
curl -fsSL https://chatgpt.com/codex/install.sh | sh

# 查看版本
codex --version

# 使用 ChatGPT 帳號登入並取得 API Key
codex login
```

WSL 可以開啟 Windows 的瀏覽器，也可以連回 WSL 完成登入。但若你不是用 WSL 的話，走完 OAuth 授權流程後，將瀏覽器最後的網址透過以下命令在容器或遠端主機內執行即可：

```sh
curl -v -L 'http://localhost:1455/success?xxxxxxplatform.openai.com'
```

如果 Codex CLI 要使用 Azure OpenAI Services (AOAI) 的端點與金鑰，有以下兩種方法：

1. 必須參考 [OpenAI_Codex_CLI.md](OpenAI_Codex_CLI.md) 文件，從原始碼開始建置 `codex` 程式才能用。

    連不上 AOAI 的原因我有做過[深度分析](https://github.com/openai/codex/issues/1552)，問題出在 Codex CLI 預設的 msul 版本無法解析 `*.openai.azure.com` 域名造成的。

2. 手動添加 DNS/IP 對應到 `/etc/hosts` 檔案中

    避免 DNS 解析也可以解決無法連線的問題，這是我研究好幾天才得出的應變措施！

    假設你的 AOAI 的資源名稱為 `coding-agent.openai.azure.com` 的話，就執行以下指令即可設定完成：

    ```sh
    DOMAIN="coding-agent.openai.azure.com"; sudo sed -i "/$DOMAIN/d" /etc/hosts && ip=$(dig +short $DOMAIN | grep -v '^$' | tail -n1) && [ -n "$ip" ] && echo "$ip $DOMAIN" | sudo tee -a /etc/hosts
    ```

加入 Bash 自動完成設定

```sh
cat <<'EOF' | tee -a ~/.bashrc
eval "$(codex completion bash)"
EOF
```

---

## 8. WSL 2 網路與容器進階配置

### 搞定網路問題

若要從 WSL 直接連接 Windows 主機的網路，有兩種方法：

1. **Windows 10** 的 WSL 2 僅支援 NAT 網路

    因為 WSL 是透過與 Windows 共用網路的方式，所以預設網路閘道是走虛擬網卡的 IP 地址，而每次 Windows 重新開機時，這個網址都會改變。所以取得 IP 的方法有點麻煩，有以下 3 種，前兩個要記比較長的命令，最後一個雖然有域名，但也不是非常直覺：

    透過 `ip route show default` 取得預設閘道的網路資訊，再透過 `awk` 擷取 IP 部分：

    ```sh
    ip route show default | awk '{print $3}'
    ```

    透過 `/etc/resolv.conf` 記錄的 DNS IP 位址，預設就是與 Windows 共用的那個網路介面，再透過 `awk` 擷取 IP 部分：

    ```sh
    grep -m1 nameserver /etc/resolv.conf | awk '{print $2}'
    ```

    WSL 安裝時會自動為 Windows 建立 `<電腦名稱>.local` 的 mDNS 條目(Multicast DNS)，可直接透過 mDNS 連線，但有些人不太會記得自己的電腦名稱：

    ```sh
    echo $(hostname).local
    ```

    所以我的解法是，登入時自動建立一個 `$local` 變數，日後透過該變數就可以快速取得 Windows 的 IP 地址：

    ```sh
    export local=$(ip route show default | awk '{print $3}')
    ```

    將該設定寫入到 `~/.bashrc` 檔案中，之後每次登入就不用煩惱了，但你要記得有個 `$local` 變數可以用：

    ```sh
    cat <<'EOF' | tee -a ~/.bashrc
    export local=$(ip route show default | awk '{print $3}')
    EOF
    ```

2. **Windows 11 22H2+** 的 WSL2 可啟用 Mirrored Networking (鏡像網路) 設定

    Microsoft 在 Windows 11 22H2 引入 Mirrored networking，WSL2 會「鏡像」所有 Windows 介面，讓你在 WSL 2 中直接用 `localhost` 就可以連接 Windows 網路，等於是完全共用網路空間！

    請在 Windows 建立或編輯 `%USERPROFILE%\.wslconfig` 檔案，加入以下推薦設定：

    ```ini
    [wsl2]
    networkingMode=mirrored
    dnsTunneling=true
    firewall=true
    autoProxy=true
    ```

    > 💡 **進階選項說明**：
    > * `networkingMode=mirrored`: 啟用鏡像網路，雙向直接使用 `localhost`。
    > * `dnsTunneling=true`: 使用 Windows 宿主的 DNS 解析器，完美解決 VPN 或特定網路環境下的 DNS 解析失敗問題。
    > * `firewall=true`: 自動套用 Windows Defender 防火牆規則至 WSL2。
    > * `autoProxy=true`: 自動同步 Windows 的 HTTP/HTTPS 代理設定。

    接著登出 WSL 2 並在 Windows 執行 `wsl --shutdown` 將 WSL 2 完整關閉，下次登入 WSL 就會啟用鏡像網路了！

    這個設定的好處就是可以完美支援 IPv6，未來也不需再查 IP 地址，而且與多數 VPN 或 Multicast 的相容性都有大幅提升！👍

### 設定 HTTP / HTTPS 代理伺服器 (Proxy)

若您在企業內部網路或防火牆後方開發，需要經由代理伺服器連線網際網路，可參考以下手動配置方式（或使用 `quick-setup-ubuntu-26.sh -i` 進行互動式一鍵設定）：

1. **設定 Shell 全域代理環境變數 (`~/.profile`)**：

   ```sh
   cat <<'EOF' | tee -a ~/.profile
   # HTTP / HTTPS Proxy 設定
   export http_proxy="http://proxy.company.com:8080"
   export https_proxy="http://proxy.company.com:8080"
   export HTTP_PROXY="http://proxy.company.com:8080"
   export HTTPS_PROXY="http://proxy.company.com:8080"
   export no_proxy="localhost,127.0.0.1,.local"
   export NO_PROXY="localhost,127.0.0.1,.local"
   EOF
   source ~/.profile
   ```

   > [!TIP]
   > 絕大多數 Linux CLI 工具（包含 `curl`、`wget`、`git`、`uv`、`cargo`、`gh`、`az`）均會自動遵循上述環境變數。

2. **設定 Apt 套件管理器代理 (`/etc/apt/apt.conf.d/99proxy`)**：

   ```sh
   cat <<'EOF' | sudo tee /etc/apt/apt.conf.d/99proxy
   Acquire::http::Proxy "http://proxy.company.com:8080";
   Acquire::https::Proxy "http://proxy.company.com:8080";
   EOF
   ```

3. **設定 Node / npm 代理**：

   ```sh
   npm config set proxy http://proxy.company.com:8080
   npm config set https-proxy http://proxy.company.com:8080
   ```

4. **設定 Git 代理**：

   ```sh
   git config --global http.proxy http://proxy.company.com:8080
   git config --global https.proxy http://proxy.company.com:8080
   ```

### 容器與開發環境 (Docker Engine for Linux)

在 WSL 2 中建議直接安裝原生 Linux 版 Docker Engine，取代資源佔用較高的 Docker Desktop。

相關詳細教學文章可參考：[如何移除 Docker Desktop 並在 Windows 與 WSL 2 改安裝 Docker Engine](https://blog.miniasp.com/post/2025/06/14/How-to-remove-Docker-Desktop-and-install-Docker-Engine-on-Windows-with-WSL-2)

快速安裝命令範例：

```sh
# 安裝原生 Docker Engine
curl -fsSL https://get.docker.com | sh

# 將目前使用者加入 docker 群組 (免 sudo 執行 docker)
sudo usermod -aG docker $USER

# 啟用並啟動 Docker 服務 (Ubuntu systemd)
sudo systemctl enable --now docker
```

---

## 9. 相關連結

- The Will Will Web (保哥的部落格)
  - [使用 WSL 2 打造優質的多重 Linux 開發環境](https://blog.miniasp.com/post/2020/07/26/Multiple-Linux-Dev-Environment-build-on-WSL-2)
  - [關於 Linux 下 Bash 與 Zsh 啟動檔的載入順序研究](https://blog.miniasp.com/post/2021/07/26/Bash-and-Zsh-Initialization-Files)
- Microsoft Learn
  - [Advanced settings configuration in WSL](https://learn.microsoft.com/en-us/windows/wsl/wsl-config?WT.mc_id=DT-MVP-4015686)
  - [Accessing network applications with WSL](https://learn.microsoft.com/en-us/windows/wsl/networking?WT.mc_id=DT-MVP-4015686)
  - [Use systemd to manage Linux services with WSL](https://learn.microsoft.com/en-us/windows/wsl/systemd?WT.mc_id=DT-MVP-4015686)
  - [Working across Windows and Linux file systems](https://learn.microsoft.com/en-us/windows/wsl/filesystems?WT.mc_id=DT-MVP-4015686)
  - [File Permissions for WSL](https://learn.microsoft.com/en-us/windows/wsl/file-permissions?WT.mc_id=DT-MVP-4015686)
  - [Get started using Git on Windows Subsystem for Linux](https://learn.microsoft.com/en-us/windows/wsl/tutorials/wsl-git?WT.mc_id=DT-MVP-4015686)
  - [Get started using Visual Studio Code with Windows Subsystem for Linux](https://learn.microsoft.com/en-us/windows/wsl/tutorials/wsl-vscode?WT.mc_id=DT-MVP-4015686)
