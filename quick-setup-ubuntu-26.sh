#!/usr/bin/env bash
set -u
set -o pipefail

# ==============================================================================
# Quick Setup Script for Ubuntu 26.04 LTS (WSL-friendly)
# 最佳 WSL 2 + Ubuntu 26.04 環境一鍵自動化安裝與配置腳本
#
# 本腳本完全根據 README-Ubuntu-26.md 文件撰寫，提供自動化與互動式問答安裝。
#
# ------------------------------------------------------------------------------
# 🚀 快速初始化與執行教學 (QUICK START TUTORIAL)
# ------------------------------------------------------------------------------
#
# 1. 賦予腳本執行權限 (在 WSL 終端機中)：
#    chmod +x quick-setup-ubuntu-26.sh
#
# 2. 選擇執行方式 (三選一)：
#
#    A. 【互動式選單模式 (強烈推薦 🔥)】：
#       ./quick-setup-ubuntu-26.sh -i
#       (開啟彩色問答介面，逐一引導選擇要安裝哪些工具，直接按 Enter 可套用預設值)
#
#    B. 【預設靜默安裝模式】：
#       ./quick-setup-ubuntu-26.sh
#       (自動安裝核心工具包、Node.js、uv Python、Starship、fzf、Git GCM 等)
#
#    C. 【自訂環境變數靜默安裝模式】：
#       INSTALL_RUST=1 INSTALL_JAQ=1 INSTALL_DOTNET=1 ./quick-setup-ubuntu-26.sh
#       (在非互動模式下手動啟用原本預設關閉的模組，如 Rust、jaq 或 .NET SDK)
#
# 3. 查看執行結果與日誌：
#    cat ~/quick-setup-ubuntu-26.log
#
# ------------------------------------------------------------------------------
# 📋 需由使用者手動執行的設定指南 (MANUAL SETUP CHECKLIST)
# ------------------------------------------------------------------------------
#
# 【一、 Windows 宿主端設定 (Windows Host Setup)】
# 1. 終端機字型與外觀設定 (Windows Terminal)：
#    a. 下載並安裝 JetBrainsMono Nerd Font (包含 4 個 .ttf 檔案)。
#       下載點：https://www.nerdfonts.com/font-downloads
#    b. 開啟 Windows Terminal 設定 -> 預設設定檔 -> 外觀：
#       - 將「字型」設定為：JetBrainsMonoNL Nerd Font Mono
#       - 將「Automatically adjust lightness of indistinguishable text」
#         設定為：Only for colors in the color scheme (indexed)
#
# 2. 啟用 WSL 2 鏡像網路 (Mirrored Networking - 建議設定)：
#    在 Windows 的 %USERPROFILE%\.wslconfig 檔案中加入以下內容：
#      [wsl2]
#      networkingMode=mirrored
#      dnsTunneling=true
#      firewall=true
#      autoProxy=true
#    接著在 Windows PowerShell 中執行: wsl --shutdown 重啟 WSL2。
#
# ------------------------------------------------------------------------------
# 【二、 服務與雲端帳號認證 (Service & Cloud Logins)】
# 1. 將 SSH 公鑰新增至 GitHub：
#    執行 `cat ~/.ssh/id_ed25519.pub` 複製公鑰內容，貼至 https://github.com/settings/keys
# 2. GitHub CLI 登入驗證：
#    執行 `gh auth login --web -h github.com` 完成網頁授權。
#
# ------------------------------------------------------------------------------
# 【三、 AI Agent 工具授權 (AI Coding Agents Authentication)】
# 根據您所安裝的工具，手動執行以下啟動/登入命令：
# - GitHub Copilot CLI : 執行 `copilot`
# - Antigravity CLI    : 執行 `agy` (全域設定: ~/.gemini/antigravity-cli/settings.json)
# - Codex CLI          : 執行 `codex login`
# - Claude Code        : 執行 `claude`
# - Azure CLI          : 執行 `az login`
# - Google Cloud SDK   : 執行 `gcloud init`
#
# ------------------------------------------------------------------------------
# 【四、 重新載入環境變數 (Reload Shell Environment)】
# 腳本執行結束後，請執行以下命令（或直接重新開啟 WSL 視窗）：
#   source ~/.profile && source ~/.bashrc
#
# ------------------------------------------------------------------------------
# 【五、 預設安裝與選擇性模組說明 (DEFAULT ON vs OPTIONAL MODULES)】
# ------------------------------------------------------------------------------
# 🟢 預設開啟安裝 (1)：
#    - 核心工具包 (ripgrep, jq, rclone, libvips-tools, fastfetch, better-rm)
#    - 時區調整 (預設 Asia/Taipei)
#    - Node.js (nvm, LTS v24)
#    - Python 工具鏈 (uv)
#    - Shell 美化與搜尋 (Starship, fzf)
#    - Git WSL GCM 憑證整合 & GitHub CLI (gh) & GitHub Copilot CLI
#    - doggo 現代 DNS 查詢工具
#
# 🔴 預設關閉/選擇性模組 (0 - 需透過 `-i` 互動選單勾選，或自訂環境變數啟用)：
#    - INSTALL_RUST=0           : Rust 開發環境 (rustup)
#    - INSTALL_JAQ=0            : jaq (Rust 開發的超高速 jq 替代品)
#    - INSTALL_YAZI=0           : yazi (Rust 寫的強大終端機檔案管理器)
#    - INSTALL_DOTNET=0         : .NET SDK 10.0
#    - RUN_GIT_SETUP=0          : 自動設定 Git 使用者姓名與 Email (@willh/git-setup)
#    - CONFIG_AZURE_DEVOPS_GIT=0 : Azure DevOps Git 多組織認證設定
#    - INSTALL_AGY=0            : Google Antigravity CLI (agy) & gemini-init 設定精靈
#    - INSTALL_AICHAT=0         : AIChat 多合一 LLM CLI 工具
#    - INSTALL_CODEX=0          : OpenAI Codex CLI
#    - INSTALL_CLAUDE=0         : Claude Code CLI
#    - INSTALL_SUPERCLAUDE=0    : SuperClaude V4 框架
#    - INSTALL_AZURE_CLI=0      : Azure CLI (az)
#    - INSTALL_GCLOUD=0         : Google Cloud SDK (gcloud)
#
# 💡 手動開啟方式 (範例: 靜默安裝 Rust、jaq 與 .NET SDK)：
#    方式 1 (互動介面): ./quick-setup-ubuntu-26.sh -i
#    方式 2 (環境變數): INSTALL_RUST=1 INSTALL_JAQ=1 INSTALL_DOTNET=1 ./quick-setup-ubuntu-26.sh
# ==============================================================================

SET_PROXY="${SET_PROXY:-0}"
PROXY_URL="${PROXY_URL:-}"
NO_PROXY_LIST="${NO_PROXY_LIST:-localhost,127.0.0.1,.local}"
TARGET_TIMEZONE="${TARGET_TIMEZONE:-Asia/Taipei}"
SET_TIMEZONE="${SET_TIMEZONE:-1}"
INSTALL_CORE_PACKAGES="${INSTALL_CORE_PACKAGES:-1}"
INSTALL_BETTER_RM="${INSTALL_BETTER_RM:-1}"
INSTALL_RUST="${INSTALL_RUST:-0}"
INSTALL_JAQ="${INSTALL_JAQ:-0}"
INSTALL_YAZI="${INSTALL_YAZI:-0}"
INSTALL_NODE="${INSTALL_NODE:-1}"
NODE_VERSION="${NODE_VERSION:-24}"
INSTALL_UV="${INSTALL_UV:-1}"
INSTALL_DOTNET="${INSTALL_DOTNET:-0}"
DOTNET_VERSION="${DOTNET_VERSION:-10.0}"
INSTALL_STARSHIP="${INSTALL_STARSHIP:-1}"
INSTALL_FZF="${INSTALL_FZF:-1}"
RUN_GIT_SETUP="${RUN_GIT_SETUP:-0}"
CONFIG_GIT_GCM_WSL="${CONFIG_GIT_GCM_WSL:-1}"
CONFIG_AZURE_DEVOPS_GIT="${CONFIG_AZURE_DEVOPS_GIT:-0}"
INSTALL_GH="${INSTALL_GH:-1}"
INSTALL_COPILOT="${INSTALL_COPILOT:-1}"
INSTALL_AGY="${INSTALL_AGY:-0}"
INSTALL_AICHAT="${INSTALL_AICHAT:-0}"
AICHAT_SYNC_MODELS="${AICHAT_SYNC_MODELS:-0}"
INSTALL_CODEX="${INSTALL_CODEX:-0}"
INSTALL_CLAUDE="${INSTALL_CLAUDE:-0}"
INSTALL_SUPERCLAUDE="${INSTALL_SUPERCLAUDE:-0}"
INSTALL_DOGGO="${INSTALL_DOGGO:-1}"
INSTALL_AZURE_CLI="${INSTALL_AZURE_CLI:-0}"
INSTALL_GCLOUD="${INSTALL_GCLOUD:-0}"
ENABLE_WSL_LOCAL_VAR="${ENABLE_WSL_LOCAL_VAR:-1}"

GIT_NAME="${GIT_NAME:-}"
GIT_EMAIL="${GIT_EMAIL:-}"
GEMINI_API_KEY="${GEMINI_API_KEY:-}"

LOG_FILE="${LOG_FILE:-$HOME/quick-setup-ubuntu-26.log}"
INTERACTIVE="${INTERACTIVE:-0}"

if [ -t 1 ]; then
  BOLD=$'\033[1m'
  RED=$'\033[0;31m'
  GREEN=$'\033[0;32m'
  YELLOW=$'\033[0;33m'
  BLUE=$'\033[0;34m'
  MAGENTA=$'\033[0;35m'
  CYAN=$'\033[0;36m'
  RESET=$'\033[0m'
else
  BOLD=""
  RED=""
  GREEN=""
  YELLOW=""
  BLUE=""
  MAGENTA=""
  CYAN=""
  RESET=""
fi

log_step() { printf "%b\n" "${BOLD}${MAGENTA}==>${RESET} $*"; }
log_info() { printf "%b\n" "${CYAN}INFO${RESET} $*"; }
log_warn() { printf "%b\n" "${YELLOW}WARN${RESET} $*"; }
log_error() { printf "%b\n" "${RED}ERROR${RESET} $*"; }
log_success() { printf "%b\n" "${GREEN}OK${RESET} $*"; }
log_skip() { printf "%b\n" "${YELLOW}SKIP${RESET} $*"; }
log_tip() { printf "%b\n" "${BLUE}TIP${RESET} $*"; }

usage() {
  cat <<'EOF'
Usage: quick-setup-ubuntu-26.sh [--interactive]

Options:
  -i, --interactive    Run the interactive setup wizard.
  --non-interactive    Force non-interactive mode.
  -h, --help           Show this help message.
EOF
}

parse_args() {
  while [ $# -gt 0 ]; do
    case "$1" in
      -i|--interactive)
        INTERACTIVE=1
        ;;
      --non-interactive)
        INTERACTIVE=0
        ;;
      -h|--help)
        usage
        exit 0
        ;;
      *)
        log_warn "Unknown argument: $1"
        ;;
    esac
    shift
  done
}

errors=()
manual_actions=()

is_enabled() { [ "${1:-0}" = "1" ]; }
add_error() { errors+=("$1"); }
add_manual() { manual_actions+=("$1"); }

run_cmd() {
  local desc="$1"
  shift
  log_step "$desc"
  if "$@"; then
    log_success "$desc"
    return 0
  fi
  local rc=$?
  log_error "$desc failed (exit $rc)."
  add_error "$desc (exit $rc)"
  return $rc
}

append_block() {
  local file="$1"
  local marker="$2"
  local block="$3"

  if [ ! -f "$file" ]; then
    if ! touch "$file"; then
      log_error "Unable to write $file."
      add_error "Unable to write $file"
      return 1
    fi
  fi

  if grep -qF "$marker" "$file"; then
    log_info "Config already present in $file ($marker)."
    return 0
  fi

  printf "\n%s\n" "$block" >> "$file"
  log_success "Updated $file."
}

get_current_timezone() {
  local tz=""
  if command -v timedatectl >/dev/null 2>&1; then
    tz=$(timedatectl show -p Timezone --value 2>/dev/null || true)
  fi
  if [ -z "$tz" ] && [ -f /etc/timezone ]; then
    tz=$(cat /etc/timezone 2>/dev/null || true)
  fi
  if [ -z "$tz" ] && [ -L /etc/localtime ]; then
    tz=$(readlink -f /etc/localtime 2>/dev/null | sed 's|.*/zoneinfo/||')
  fi
  printf "%s" "$tz"
}

get_latest_github_tag() {
  local repo="$1"
  if command -v jq >/dev/null 2>&1; then
    curl -s "https://api.github.com/repos/${repo}/releases/latest" | jq -r .tag_name
  else
    curl -s "https://api.github.com/repos/${repo}/releases/latest" \
      | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -n1
  fi
}

ensure_node_env() {
  export NVM_DIR="$HOME/.nvm"
  if [ -s "$NVM_DIR/nvm.sh" ]; then
    # shellcheck disable=SC1090
    . "$NVM_DIR/nvm.sh"
  fi
  if command -v npm >/dev/null 2>&1; then
    local npm_path
    npm_path=$(command -v npm)
    if [[ "$npm_path" == /mnt/c/* ]]; then
      log_warn "Windows npm detected ($npm_path). Linux Node.js via nvm is required."
      return 1
    fi
    return 0
  fi
  return 1
}

prompt_yes_no() {
  local question="$1"
  local default="${2:-1}"
  local reply=""
  local prompt="y/N"

  if [ "$default" = "1" ]; then
    prompt="Y/n"
  fi

  while true; do
    read -r -p "$(printf "%b" "${BLUE}?${RESET} ${question} [${prompt}] ")" reply
    case "$reply" in
      [Yy]*) return 0 ;;
      [Nn]*) return 1 ;;
      "")
        if [ "$default" = "1" ]; then
          return 0
        fi
        return 1
        ;;
      *)
        log_warn "Please answer y or n."
        ;;
    esac
  done
}

prompt_text() {
  local question="$1"
  local default="${2:-}"
  local reply=""
  local hint=""

  if [ -n "$default" ]; then
    hint="[$default]"
  else
    hint="(leave blank to skip)"
  fi

  read -r -p "$(printf "%b" "${BLUE}?${RESET} ${question} ${hint}: ")" reply
  if [ -z "$reply" ]; then
    reply="$default"
  fi
  printf "%s" "$reply"
}

prompt_secret() {
  local question="$1"
  local reply=""
  read -r -s -p "$(printf "%b" "${BLUE}?${RESET} ${question}: ")" reply
  printf "\n"
  printf "%s" "$reply"
}

print_choice() {
  local label="$1"
  local value="${2:-0}"
  if [ "$value" = "1" ]; then
    printf "%b\n" "${GREEN}ON${RESET}  ${label}"
  else
    printf "%b\n" "${RED}OFF${RESET} ${label}"
  fi
}

print_value() {
  local label="$1"
  local value="$2"
  printf "%b\n" "${CYAN}${label}:${RESET} ${value}"
}

interactive_wizard() {
  if [ ! -t 0 ]; then
    log_error "Interactive mode requires a TTY."
    exit 1
  fi

  local current_tz=""
  local needs_node=0

  log_step "Interactive mode"
  log_info "We will walk through the setup step by step."
  log_tip "Press Enter to accept the default shown in brackets."

  if prompt_yes_no "Configure HTTP/HTTPS Proxy (for Shell, apt, npm, git)?" "$SET_PROXY"; then
    SET_PROXY=1
    PROXY_URL=$(prompt_text "Proxy URL (e.g. http://proxy.company.com:8080)" "$PROXY_URL")
    NO_PROXY_LIST=$(prompt_text "no_proxy domains" "$NO_PROXY_LIST")
  else
    SET_PROXY=0
  fi

  if prompt_yes_no "Install core packages (apt update/upgrade + essentials like fastfetch, rclone, libvips-tools)?" "$INSTALL_CORE_PACKAGES"; then
    INSTALL_CORE_PACKAGES=1
  else
    INSTALL_CORE_PACKAGES=0
  fi

  current_tz=$(get_current_timezone)
  if [ -n "$current_tz" ]; then
    log_info "Detected timezone: $current_tz"
  fi

  if prompt_yes_no "Set timezone now?" "$SET_TIMEZONE"; then
    SET_TIMEZONE=1
    TARGET_TIMEZONE=$(prompt_text "Timezone (e.g. Asia/Taipei)" "$TARGET_TIMEZONE")
  else
    SET_TIMEZONE=0
  fi

  if prompt_yes_no "Install better-rm?" "$INSTALL_BETTER_RM"; then
    INSTALL_BETTER_RM=1
  else
    INSTALL_BETTER_RM=0
  fi

  if prompt_yes_no "Install Rust toolchain (rustup)?" "$INSTALL_RUST"; then
    INSTALL_RUST=1
    if prompt_yes_no "Install jaq (Rust jq clone)?" "$INSTALL_JAQ"; then
      INSTALL_JAQ=1
    else
      INSTALL_JAQ=0
    fi
    if prompt_yes_no "Install yazi (requires Rust)?" "$INSTALL_YAZI"; then
      INSTALL_YAZI=1
    else
      INSTALL_YAZI=0
    fi
  else
    INSTALL_RUST=0
    INSTALL_JAQ=0
    INSTALL_YAZI=0
    log_info "Skipping jaq and yazi because Rust is disabled."
  fi

  if prompt_yes_no "Install Node.js via nvm?" "$INSTALL_NODE"; then
    INSTALL_NODE=1
    NODE_VERSION=$(prompt_text "Node.js version" "$NODE_VERSION")
  else
    INSTALL_NODE=0
  fi

  if prompt_yes_no "Install uv (Python toolchain)?" "$INSTALL_UV"; then
    INSTALL_UV=1
  else
    INSTALL_UV=0
  fi

  if prompt_yes_no "Install .NET SDK?" "$INSTALL_DOTNET"; then
    INSTALL_DOTNET=1
    DOTNET_VERSION=$(prompt_text ".NET SDK version" "$DOTNET_VERSION")
  else
    INSTALL_DOTNET=0
  fi

  if prompt_yes_no "Install Starship prompt?" "$INSTALL_STARSHIP"; then
    INSTALL_STARSHIP=1
  else
    INSTALL_STARSHIP=0
  fi

  if prompt_yes_no "Install fzf?" "$INSTALL_FZF"; then
    INSTALL_FZF=1
  else
    INSTALL_FZF=0
  fi

  if prompt_yes_no "Run git setup (@willh/git-setup)?" "$RUN_GIT_SETUP"; then
    RUN_GIT_SETUP=1
    GIT_NAME=$(prompt_text "Git user name" "$GIT_NAME")
    GIT_EMAIL=$(prompt_text "Git user email" "$GIT_EMAIL")
    if [ -z "$GIT_NAME" ] || [ -z "$GIT_EMAIL" ]; then
      log_warn "Git name/email missing. Git setup will be skipped."
      RUN_GIT_SETUP=0
    fi
  else
    RUN_GIT_SETUP=0
  fi

  if [ "$IS_WSL" -eq 1 ]; then
    if prompt_yes_no "Configure Git Credential Manager from Windows (WSL)?" "$CONFIG_GIT_GCM_WSL"; then
      CONFIG_GIT_GCM_WSL=1
    else
      CONFIG_GIT_GCM_WSL=0
    fi

    if prompt_yes_no "Add WSL local IP helper to ~/.bashrc?" "$ENABLE_WSL_LOCAL_VAR"; then
      ENABLE_WSL_LOCAL_VAR=1
    else
      ENABLE_WSL_LOCAL_VAR=0
    fi
  else
    CONFIG_GIT_GCM_WSL=0
    ENABLE_WSL_LOCAL_VAR=0
  fi

  if prompt_yes_no "Configure Azure DevOps git auth setting?" "$CONFIG_AZURE_DEVOPS_GIT"; then
    CONFIG_AZURE_DEVOPS_GIT=1
  else
    CONFIG_AZURE_DEVOPS_GIT=0
  fi

  if prompt_yes_no "Install GitHub CLI (gh)?" "$INSTALL_GH"; then
    INSTALL_GH=1
  else
    INSTALL_GH=0
  fi

  if prompt_yes_no "Install GitHub Copilot CLI?" "$INSTALL_COPILOT"; then
    INSTALL_COPILOT=1
  else
    INSTALL_COPILOT=0
  fi

  if prompt_yes_no "Install Google Antigravity CLI (agy) & gemini-init?" "$INSTALL_AGY"; then
    INSTALL_AGY=1
  else
    INSTALL_AGY=0
  fi

  if prompt_yes_no "Install AIChat?" "$INSTALL_AICHAT"; then
    INSTALL_AICHAT=1
    if prompt_yes_no "Sync AIChat models after install?" "$AICHAT_SYNC_MODELS"; then
      AICHAT_SYNC_MODELS=1
    else
      AICHAT_SYNC_MODELS=0
    fi
    if prompt_yes_no "Set GEMINI_API_KEY now?" 0; then
      GEMINI_API_KEY=$(prompt_secret "GEMINI_API_KEY")
    fi
  else
    INSTALL_AICHAT=0
    AICHAT_SYNC_MODELS=0
  fi

  if prompt_yes_no "Install Codex CLI?" "$INSTALL_CODEX"; then
    INSTALL_CODEX=1
  else
    INSTALL_CODEX=0
  fi

  if prompt_yes_no "Install Claude Code CLI?" "$INSTALL_CLAUDE"; then
    INSTALL_CLAUDE=1
  else
    INSTALL_CLAUDE=0
  fi

  if prompt_yes_no "Install SuperClaude (requires uvx)?" "$INSTALL_SUPERCLAUDE"; then
    INSTALL_SUPERCLAUDE=1
  else
    INSTALL_SUPERCLAUDE=0
  fi

  if prompt_yes_no "Install doggo (modern DNS DoH/DoT CLI)?" "$INSTALL_DOGGO"; then
    INSTALL_DOGGO=1
  else
    INSTALL_DOGGO=0
  fi

  if prompt_yes_no "Install Azure CLI?" "$INSTALL_AZURE_CLI"; then
    INSTALL_AZURE_CLI=1
  else
    INSTALL_AZURE_CLI=0
  fi

  if prompt_yes_no "Install Google Cloud SDK?" "$INSTALL_GCLOUD"; then
    INSTALL_GCLOUD=1
  else
    INSTALL_GCLOUD=0
  fi

  if [ "$RUN_GIT_SETUP" -eq 1 ] || [ "$INSTALL_COPILOT" -eq 1 ] \
    || [ "$INSTALL_AGY" -eq 1 ] || [ "$INSTALL_CODEX" -eq 1 ] \
    || [ "$INSTALL_CLAUDE" -eq 1 ]; then
    needs_node=1
  fi
  if [ "$needs_node" -eq 1 ] && [ "$INSTALL_NODE" -ne 1 ]; then
    log_warn "Selected tools require npm/Node. Enabling Node.js install."
    INSTALL_NODE=1
    if [ -z "$NODE_VERSION" ]; then
      NODE_VERSION="24"
    fi
  fi

  if [ "$INSTALL_SUPERCLAUDE" -eq 1 ] && [ "$INSTALL_UV" -ne 1 ]; then
    log_warn "SuperClaude requires uvx. Enabling uv install."
    INSTALL_UV=1
  fi

  if [ "$INSTALL_AICHAT" -eq 1 ] && [ "$INSTALL_RUST" -ne 1 ]; then
    log_warn "AIChat (via cargo) requires Rust toolchain. Enabling Rust install."
    INSTALL_RUST=1
  fi

  log_step "Selection summary"
  print_choice "Configure Proxy" "$SET_PROXY"
  if [ "$SET_PROXY" -eq 1 ]; then
    print_value "Proxy URL" "$PROXY_URL"
    print_value "no_proxy" "$NO_PROXY_LIST"
  fi
  print_choice "Core packages" "$INSTALL_CORE_PACKAGES"
  print_choice "Set timezone" "$SET_TIMEZONE"
  if [ "$SET_TIMEZONE" -eq 1 ]; then
    print_value "Timezone" "$TARGET_TIMEZONE"
  fi
  print_choice "better-rm" "$INSTALL_BETTER_RM"
  print_choice "Rust" "$INSTALL_RUST"
  print_choice "jaq" "$INSTALL_JAQ"
  print_choice "yazi" "$INSTALL_YAZI"
  print_choice "Node.js (nvm)" "$INSTALL_NODE"
  if [ "$INSTALL_NODE" -eq 1 ]; then
    print_value "Node version" "$NODE_VERSION"
  fi
  print_choice "uv" "$INSTALL_UV"
  print_choice ".NET SDK" "$INSTALL_DOTNET"
  if [ "$INSTALL_DOTNET" -eq 1 ]; then
    print_value ".NET version" "$DOTNET_VERSION"
  fi
  print_choice "Starship" "$INSTALL_STARSHIP"
  print_choice "fzf" "$INSTALL_FZF"
  print_choice "Git setup" "$RUN_GIT_SETUP"
  if [ -n "$GIT_NAME" ]; then
    print_value "Git name" "$GIT_NAME"
  fi
  if [ -n "$GIT_EMAIL" ]; then
    print_value "Git email" "$GIT_EMAIL"
  fi
  if [ "$IS_WSL" -eq 1 ]; then
    print_choice "Git Credential Manager (WSL)" "$CONFIG_GIT_GCM_WSL"
    print_choice "WSL local IP helper" "$ENABLE_WSL_LOCAL_VAR"
  fi
  print_choice "Azure DevOps git auth" "$CONFIG_AZURE_DEVOPS_GIT"
  print_choice "GitHub CLI" "$INSTALL_GH"
  print_choice "Copilot CLI" "$INSTALL_COPILOT"
  print_choice "Antigravity CLI (agy)" "$INSTALL_AGY"
  print_choice "AIChat" "$INSTALL_AICHAT"
  if [ "$INSTALL_AICHAT" -eq 1 ]; then
    print_choice "AIChat sync models" "$AICHAT_SYNC_MODELS"
    if [ -n "$GEMINI_API_KEY" ]; then
      print_value "Gemini API key" "set"
    else
      print_value "Gemini API key" "not set"
    fi
  fi
  print_choice "Codex CLI" "$INSTALL_CODEX"
  print_choice "Claude Code" "$INSTALL_CLAUDE"
  print_choice "SuperClaude" "$INSTALL_SUPERCLAUDE"
  print_choice "doggo" "$INSTALL_DOGGO"
  print_choice "Azure CLI" "$INSTALL_AZURE_CLI"
  print_choice "Google Cloud SDK" "$INSTALL_GCLOUD"

  if ! prompt_yes_no "Proceed with these selections?" 1; then
    log_warn "Setup canceled by user."
    exit 0
  fi

  log_success "Selections locked. Let's go!"
}

parse_args "$@"

if ! touch "$LOG_FILE" 2>/dev/null; then
  printf "ERROR: cannot write log file: %s\n" "$LOG_FILE" >&2
  exit 1
fi
exec > >(tee -a "$LOG_FILE") 2>&1

log_info "Starting quick setup for Ubuntu 26.04. You got this! :)"
log_info "Log file: $LOG_FILE"

log_step "Preflight: OS check"
if [ ! -r /etc/os-release ]; then
  log_error "Missing /etc/os-release. Cannot verify OS."
  exit 1
fi
set +u
. /etc/os-release
set -u
if [ "${ID:-}" != "ubuntu" ] || [ "${VERSION_ID:-}" != "26.04" ]; then
  log_error "This script supports Ubuntu 26.04 only."
  log_error "Detected: ID=${ID:-unknown}, VERSION_ID=${VERSION_ID:-unknown}"
  exit 1
fi
log_success "Ubuntu 26.04 detected."

IS_WSL=0
if grep -qiE 'microsoft|wsl' /proc/version 2>/dev/null; then
  IS_WSL=1
fi
if [ -n "${WSL_INTEROP:-}" ] || [ -n "${WSL_DISTRO_NAME:-}" ]; then
  IS_WSL=1
fi
if [ "$IS_WSL" -eq 1 ]; then
  log_success "WSL detected."
else
  log_warn "WSL not detected. WSL-only steps will be skipped."
fi

if is_enabled "$INTERACTIVE"; then
  interactive_wizard
fi

log_step "Checking sudo access"
if sudo -v; then
  log_success "Sudo is ready."
else
  log_error "Sudo access is required."
  exit 1
fi

if is_enabled "$SET_PROXY" && [ -n "$PROXY_URL" ]; then
  log_step "Configure HTTP/HTTPS Proxy ($PROXY_URL)"

  proxy_block=$(cat <<EOF
# >>> quick-setup-ubuntu-26:proxy >>>
export http_proxy="${PROXY_URL}"
export https_proxy="${PROXY_URL}"
export HTTP_PROXY="${PROXY_URL}"
export HTTPS_PROXY="${PROXY_URL}"
export no_proxy="${NO_PROXY_LIST}"
export NO_PROXY="${NO_PROXY_LIST}"
# <<< quick-setup-ubuntu-26:proxy <<<
EOF
)
  append_block "$HOME/.profile" "quick-setup-ubuntu-26:proxy" "$proxy_block"

  export http_proxy="${PROXY_URL}"
  export https_proxy="${PROXY_URL}"
  export HTTP_PROXY="${PROXY_URL}"
  export HTTPS_PROXY="${PROXY_URL}"
  export no_proxy="${NO_PROXY_LIST}"
  export NO_PROXY="${NO_PROXY_LIST}"

  apt_proxy_conf=$(cat <<EOF
Acquire::http::Proxy "${PROXY_URL}";
Acquire::https::Proxy "${PROXY_URL}";
EOF
)
  if echo "$apt_proxy_conf" | sudo tee /etc/apt/apt.conf.d/99proxy >/dev/null; then
    log_success "Apt proxy configured in /etc/apt/apt.conf.d/99proxy."
  else
    log_warn "Failed to set Apt proxy."
  fi

  if git config --global http.proxy "${PROXY_URL}" \
    && git config --global https.proxy "${PROXY_URL}"; then
    log_success "Git proxy configured."
  else
    log_warn "Failed to set Git proxy."
  fi

  if command -v npm >/dev/null 2>&1; then
    npm config set proxy "${PROXY_URL}" >/dev/null 2>&1 || true
    npm config set https-proxy "${PROXY_URL}" >/dev/null 2>&1 || true
    log_success "npm proxy configured."
  fi
fi

export PATH="$HOME/.local/bin:$PATH"

log_step "Ensure ~/.local/bin exists"
if [ -d "$HOME/.local/bin" ]; then
  log_success "~/.local/bin already exists."
else
  if mkdir -p "$HOME/.local/bin"; then
    log_success "Created ~/.local/bin."
  else
    log_error "Failed to create ~/.local/bin."
    add_error "mkdir ~/.local/bin failed"
  fi
fi

if is_enabled "$INSTALL_CORE_PACKAGES"; then
  run_cmd "apt update" sudo apt-get update
  run_cmd "apt upgrade -y" sudo apt-get upgrade -y
else
  log_skip "Core package install disabled (INSTALL_CORE_PACKAGES=0)."
fi

current_tz=$(get_current_timezone)
if [ -n "$current_tz" ]; then
  log_info "Current timezone: $current_tz"
else
  log_warn "Unable to detect current timezone."
fi

if is_enabled "$SET_TIMEZONE"; then
  if [ -z "$TARGET_TIMEZONE" ]; then
    log_warn "TARGET_TIMEZONE is empty; skipping timezone change."
  elif [ "$current_tz" = "$TARGET_TIMEZONE" ]; then
    log_success "Timezone already set to $TARGET_TIMEZONE."
  else
    log_step "Setting timezone to $TARGET_TIMEZONE"
    if [ -f "/usr/share/zoneinfo/$TARGET_TIMEZONE" ]; then
      if sudo timedatectl set-timezone "$TARGET_TIMEZONE"; then
        log_success "Timezone updated to $TARGET_TIMEZONE."
      else
        log_error "Timezone update via timedatectl failed."
        add_error "Timezone update failed"
      fi
    else
      log_error "Timezone data not found: /usr/share/zoneinfo/$TARGET_TIMEZONE"
      add_error "Timezone data missing: $TARGET_TIMEZONE"
    fi
  fi
else
  log_skip "Timezone change disabled (SET_TIMEZONE=0)."
fi

if is_enabled "$INSTALL_CORE_PACKAGES"; then
  log_step "Installing core packages"
  packages=(
    curl git wget ca-certificates
    xdg-utils pulseaudio build-essential ripgrep jq rclone moreutils btop
    bat zip zstd gnupg2 bind9-dnsutils strace
    python3 python3-pip python-is-python3
    ffmpeg 7zip poppler-utils fd-find zoxide libvips-tools libimage-exiftool-perl fastfetch
  )

  if sudo apt-get install -y "${packages[@]}"; then
    log_success "Core packages install completed."
  else
    log_error "Core packages install reported errors."
    add_error "Core packages install failed"
  fi

  log_step "Verifying core packages"
  missing_pkgs=()
  for pkg in "${packages[@]}"; do
    if dpkg -s "$pkg" >/dev/null 2>&1; then
      log_success "Package ok: $pkg"
    else
      log_warn "Package missing: $pkg"
      missing_pkgs+=("$pkg")
    fi
  done
  if [ "${#missing_pkgs[@]}" -gt 0 ]; then
    add_error "Missing packages: ${missing_pkgs[*]}"
  fi
fi

log_step "Ensure bat symlink"
if [ -x /usr/bin/batcat ]; then
  if [ -L "$HOME/.local/bin/bat" ] \
    && [ "$(readlink -f "$HOME/.local/bin/bat")" = "/usr/bin/batcat" ]; then
    log_success "bat symlink already set."
  elif [ -e "$HOME/.local/bin/bat" ]; then
    log_warn "~/.local/bin/bat exists and is not the expected symlink."
    add_manual "Review ~/.local/bin/bat and point it to /usr/bin/batcat if needed."
  else
    if ln -s /usr/bin/batcat "$HOME/.local/bin/bat"; then
      log_success "Created bat symlink."
    else
      log_error "Failed to create bat symlink."
      add_error "bat symlink creation failed"
    fi
  fi
else
  log_warn "batcat not found. Skipping bat symlink."
  add_error "batcat missing"
fi

log_step "Ensure fd symlink"
if [ -x /usr/bin/fdfind ]; then
  if [ -L "$HOME/.local/bin/fd" ] \
    && [ "$(readlink -f "$HOME/.local/bin/fd")" = "/usr/bin/fdfind" ]; then
    log_success "fd symlink already set."
  elif [ -e "$HOME/.local/bin/fd" ]; then
    log_warn "~/.local/bin/fd exists and is not the expected symlink."
    add_manual "Review ~/.local/bin/fd and point it to /usr/bin/fdfind if needed."
  else
    if ln -s /usr/bin/fdfind "$HOME/.local/bin/fd"; then
      log_success "Created fd symlink."
    else
      log_error "Failed to create fd symlink."
      add_error "fd symlink creation failed"
    fi
  fi
else
  log_warn "fdfind not found. Skipping fd symlink."
  add_error "fdfind missing"
fi

log_step "Install jq (latest) to ~/.local/bin"
if [ -x "$HOME/.local/bin/jq" ]; then
  log_success "jq already exists in ~/.local/bin."
else
  if command -v curl >/dev/null 2>&1; then
    if curl -sL https://github.com/jqlang/jq/releases/latest/download/jq-linux64 \
      -o "$HOME/.local/bin/jq" \
      && chmod +x "$HOME/.local/bin/jq"; then
      if "$HOME/.local/bin/jq" --version >/dev/null 2>&1; then
        log_success "jq installed to ~/.local/bin."
      else
        log_warn "jq installed but version check failed."
        add_error "jq version check failed"
      fi
    else
      log_error "jq download failed."
      add_error "jq download failed"
    fi
  else
    log_error "curl not available; cannot install jq."
    add_error "curl missing for jq"
  fi
fi

log_step "Install yq (latest) to ~/.local/bin"
if [ -x "$HOME/.local/bin/yq" ]; then
  log_success "yq already exists in ~/.local/bin."
else
  if command -v curl >/dev/null 2>&1; then
    if curl -sL https://github.com/mikefarah/yq/releases/latest/download/yq_linux_amd64 \
      -o "$HOME/.local/bin/yq" \
      && chmod +x "$HOME/.local/bin/yq"; then
      if "$HOME/.local/bin/yq" --version >/dev/null 2>&1; then
        log_success "yq installed to ~/.local/bin."
      else
        log_warn "yq installed but version check failed."
        add_error "yq version check failed"
      fi
    else
      log_error "yq download failed."
      add_error "yq download failed"
    fi
  else
    log_error "curl not available; cannot install yq."
    add_error "curl missing for yq"
  fi
fi

log_step "Install dotslash"
if [ -x "$HOME/.local/bin/dotslash" ]; then
  log_success "dotslash already installed."
else
  if command -v curl >/dev/null 2>&1; then
    arch="$(uname -m)"
    url="https://github.com/facebook/dotslash/releases/latest/download/dotslash-ubuntu-22.04.${arch}.tar.gz"
    if curl -LSfs "$url" | tar fxz - -C "$HOME/.local/bin"; then
      log_success "dotslash installed."
    else
      log_error "dotslash install failed."
      add_error "dotslash install failed"
    fi
  else
    log_error "curl not available; cannot install dotslash."
    add_error "curl missing for dotslash"
  fi
fi

if is_enabled "$INSTALL_BETTER_RM"; then
  log_step "Install better-rm"
  if command -v better-rm >/dev/null 2>&1 || [ -x "$HOME/.local/bin/rm" ]; then
    log_success "better-rm appears to be installed."
  else
    if command -v curl >/dev/null 2>&1; then
      if curl -sSL https://raw.githubusercontent.com/doggy8088/better-rm/main/install.sh | bash; then
        log_success "better-rm install script completed."
      else
        log_error "better-rm install failed."
        add_error "better-rm install failed"
      fi
    else
      log_error "curl not available; cannot install better-rm."
      add_error "curl missing for better-rm"
    fi
  fi
  if rm --version >/dev/null 2>&1; then
    log_info "rm --version: $(rm --version | head -n1)"
  else
    log_warn "rm --version check failed."
  fi
else
  log_skip "better-rm install disabled (INSTALL_BETTER_RM=0)."
fi

if is_enabled "$INSTALL_RUST"; then
  log_step "Install Rust (rustup)"
  if command -v rustup >/dev/null 2>&1; then
    log_success "rustup already installed."
  else
    if command -v curl >/dev/null 2>&1; then
      if curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \
        | sh -s -- -y; then
        log_success "rustup installer completed."
      else
        log_error "rustup install failed."
        add_error "rustup install failed"
      fi
    else
      log_error "curl not available; cannot install rustup."
      add_error "curl missing for rustup"
    fi
  fi
  if [ -f "$HOME/.cargo/env" ]; then
    # shellcheck disable=SC1090
    . "$HOME/.cargo/env"
  fi
  if command -v rustup >/dev/null 2>&1; then
    if rustup update stable; then
      log_success "Rust updated to stable."
    else
      log_error "Rust update failed."
      add_error "Rust update failed"
    fi
  fi
else
  log_skip "Rust install disabled (INSTALL_RUST=0)."
fi

if is_enabled "$INSTALL_JAQ"; then
  log_step "Install jaq (Rust jq clone)"
  if command -v cargo >/dev/null 2>&1; then
    if cargo install jaq; then
      log_success "jaq installed."
    else
      log_error "jaq install failed."
      add_error "jaq install failed"
    fi
  else
    log_error "cargo not found; cannot install jaq."
    add_error "cargo missing for jaq"
  fi
else
  log_skip "jaq install disabled (INSTALL_JAQ=0)."
fi

if is_enabled "$INSTALL_YAZI"; then
  log_step "Install yazi (requires Rust)"
  if command -v cargo >/dev/null 2>&1; then
    if cargo install --force yazi-build; then
      log_success "yazi installed."
    else
      log_error "yazi install failed."
      add_error "yazi install failed"
    fi
  else
    log_error "cargo not found; cannot install yazi."
    add_error "cargo missing for yazi"
  fi

  if command -v ya >/dev/null 2>&1; then
    if ya pkg add yazi-rs/flavors:catppuccin-frappe; then
      log_success "yazi theme installed."
    else
      log_warn "yazi theme install failed."
    fi
    mkdir -p "$HOME/.config/yazi"
    cat <<'EOF' > "$HOME/.config/yazi/theme.toml"
[flavor]
dark = "catppuccin-frappe"
EOF
  else
    log_warn "ya command not found; skipping yazi theme."
  fi

  yazi_block=$(cat <<'EOF'
# >>> quick-setup-ubuntu-26:yazi >>>
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}
# <<< quick-setup-ubuntu-26:yazi <<<
EOF
)
  append_block "$HOME/.bashrc" "quick-setup-ubuntu-26:yazi" "$yazi_block"
else
  log_skip "yazi install disabled (INSTALL_YAZI=0)."
fi

if is_enabled "$INSTALL_NODE"; then
  log_step "Install nvm and Node.js"
  export NVM_DIR="$HOME/.nvm"
  if [ -s "$NVM_DIR/nvm.sh" ]; then
    # shellcheck disable=SC1090
    . "$NVM_DIR/nvm.sh"
    log_success "nvm already installed."
  else
    if command -v curl >/dev/null 2>&1; then
      nvm_tag=$(get_latest_github_tag "nvm-sh/nvm")
      if [ -n "$nvm_tag" ] && [ "$nvm_tag" != "null" ]; then
        if curl -s -o- "https://raw.githubusercontent.com/nvm-sh/nvm/${nvm_tag}/install.sh" | bash; then
          log_success "nvm installed ($nvm_tag)."
        else
          log_error "nvm install failed."
          add_error "nvm install failed"
        fi
      else
        log_error "Failed to detect latest nvm version."
        add_error "nvm version detection failed"
      fi
    else
      log_error "curl not available; cannot install nvm."
      add_error "curl missing for nvm"
    fi
    if [ -s "$NVM_DIR/nvm.sh" ]; then
      # shellcheck disable=SC1090
      . "$NVM_DIR/nvm.sh"
    fi
  fi

  if command -v nvm >/dev/null 2>&1; then
    if nvm install "$NODE_VERSION" \
      && nvm use "$NODE_VERSION" \
      && nvm alias default "$NODE_VERSION"; then
      log_success "Node.js $NODE_VERSION installed and set as default."
      log_info "Node version: $(node -v 2>/dev/null || true)"
    else
      log_error "Node.js install via nvm failed."
      add_error "Node.js install failed"
    fi
  else
    log_error "nvm not available after install."
    add_error "nvm unavailable"
  fi
else
  log_skip "Node.js install disabled (INSTALL_NODE=0)."
fi

if is_enabled "$INSTALL_UV"; then
  log_step "Install uv (Python toolchain)"
  if command -v uv >/dev/null 2>&1; then
    log_success "uv already installed."
  else
    if command -v curl >/dev/null 2>&1; then
      if curl -LsSf https://astral.sh/uv/install.sh | sh; then
        log_success "uv install script completed."
      else
        log_error "uv install failed."
        add_error "uv install failed"
      fi
    else
      log_error "curl not available; cannot install uv."
      add_error "curl missing for uv"
    fi
  fi
  if command -v uv >/dev/null 2>&1; then
    log_info "uv version: $(uv -V 2>/dev/null || true)"
  else
    export PATH="$HOME/.cargo/bin:$PATH"
    if command -v uv >/dev/null 2>&1; then
      log_info "uv version: $(uv -V 2>/dev/null || true)"
    fi
  fi
else
  log_skip "uv install disabled (INSTALL_UV=0)."
fi

if is_enabled "$INSTALL_DOTNET"; then
  log_step "Install .NET SDK ($DOTNET_VERSION)"
  if command -v dotnet >/dev/null 2>&1; then
    log_success ".NET SDK already installed."
  else
    if sudo apt-get update && sudo apt-get install -y "dotnet-sdk-${DOTNET_VERSION}"; then
      log_success ".NET SDK $DOTNET_VERSION installed."
    else
      log_error ".NET SDK install failed."
      add_error ".NET SDK install failed"
    fi
  fi
else
  log_skip ".NET SDK install disabled (INSTALL_DOTNET=0)."
fi

log_step "Configure shell files"
if [ "$IS_WSL" -eq 1 ]; then
  profile_block=$(cat <<'EOF'
# >>> quick-setup-ubuntu-26:profile >>>
# 原生取得 Windows 使用者名稱最快方法
export WINDOWS_USERNAME=$(cmd.exe /c "echo %USERNAME%" 2>/dev/null | tr -d '\r')

# 針對暗色背景終端機的明亮色彩配置
export JQ_COLORS="33:93:93:96:92:97:1;97:4;97"

export EDITOR=vim
export GPG_TTY=$(tty)
# <<< quick-setup-ubuntu-26:profile <<<
EOF
)
else
  profile_block=$(cat <<'EOF'
# >>> quick-setup-ubuntu-26:profile >>>
# 針對暗色背景終端機的明亮色彩配置
export JQ_COLORS="33:93:93:96:92:97:1;97:4;97"

export EDITOR=vim
export GPG_TTY=$(tty)
# <<< quick-setup-ubuntu-26:profile <<<
EOF
)
fi
append_block "$HOME/.profile" "quick-setup-ubuntu-26:profile" "$profile_block"

bashrc_block=$(cat <<'EOF'
# >>> quick-setup-ubuntu-26:bashrc >>>
# Enable programmable completion features
shopt -u direxpand
shopt -s no_empty_cmd_completion

# 原生開網頁與 Windows 檔案總管別名
alias open='cmd.exe /c start'
alias explorer='explorer.exe .'
# <<< quick-setup-ubuntu-26:bashrc <<<
EOF
)
append_block "$HOME/.bashrc" "quick-setup-ubuntu-26:bashrc" "$bashrc_block"

inputrc_block=$(cat <<'EOF'
# >>> quick-setup-ubuntu-26:inputrc >>>
set bell-style none
# <<< quick-setup-ubuntu-26:inputrc <<<
EOF
)
append_block "$HOME/.inputrc" "quick-setup-ubuntu-26:inputrc" "$inputrc_block"

if [ "$IS_WSL" -eq 1 ] && is_enabled "$ENABLE_WSL_LOCAL_VAR"; then
  wsl_local_block=$(cat <<'EOF'
# >>> quick-setup-ubuntu-26:wsl-local >>>
export local=$(ip route show default | awk '{print $3}')
# <<< quick-setup-ubuntu-26:wsl-local <<<
EOF
)
  append_block "$HOME/.bashrc" "quick-setup-ubuntu-26:wsl-local" "$wsl_local_block"
fi

log_step "SSH key setup (Ed25519)"
if [ -f "$HOME/.ssh/id_ed25519" ]; then
  log_success "Ed25519 SSH key already exists."
else
  if command -v ssh-keygen >/dev/null 2>&1; then
    mkdir -p "$HOME/.ssh"
    if ssh-keygen -t ed25519 -f "$HOME/.ssh/id_ed25519" -P ""; then
      log_success "Ed25519 SSH key created."
    else
      log_error "SSH key generation failed."
      add_error "SSH key generation failed"
    fi
  else
    log_error "ssh-keygen not found."
    add_error "ssh-keygen missing"
  fi
fi
touch "$HOME/.ssh/authorized_keys"
chmod 700 "$HOME/.ssh"
chmod 600 "$HOME/.ssh/authorized_keys"
if [ -f "$HOME/.ssh/id_ed25519.pub" ]; then
  add_manual "Add your SSH public key to GitHub: cat ~/.ssh/id_ed25519.pub"
fi

log_step "Create ~/projects workspace"
if mkdir -p "$HOME/projects"; then
  log_success "Workspace ready at ~/projects."
else
  log_error "Failed to create ~/projects."
  add_error "mkdir ~/projects failed"
fi

if command -v code >/dev/null 2>&1; then
  add_manual "Open VS Code in WSL when ready: code ."
else
  log_info "VS Code 'code' command not found. Skipping auto-open."
fi

if is_enabled "$INSTALL_STARSHIP"; then
  log_step "Install Starship prompt"
  if command -v starship >/dev/null 2>&1; then
    log_success "Starship already installed."
  else
    if command -v curl >/dev/null 2>&1; then
      if curl -sS https://starship.rs/install.sh | sh -s -- -y; then
        log_success "Starship installed."
      else
        log_error "Starship install failed."
        add_error "Starship install failed"
      fi
    else
      log_error "curl not available; cannot install Starship."
      add_error "curl missing for Starship"
    fi
  fi

  if command -v starship >/dev/null 2>&1; then
    mkdir -p "$HOME/.config"
    if [ ! -f "$HOME/.config/starship.toml" ]; then
      if starship preset catppuccin-powerline -o "$HOME/.config/starship.toml"; then
        log_success "Starship preset applied."
      else
        log_warn "Failed to apply Starship preset."
      fi
    else
      log_info "Starship config exists; leaving as-is."
    fi

    if grep -q "^\[line_break\]" "$HOME/.config/starship.toml" 2>/dev/null; then
      if sed -i '/^\[line_break\]/,/^\[/ s/disabled = true/disabled = false/' \
        "$HOME/.config/starship.toml"; then
        log_success "Starship line_break enabled."
      else
        log_warn "Failed to update Starship line_break."
      fi
    else
      log_warn "Starship line_break section not found; manual tweak may be needed."
    fi

    starship_block=$(cat <<'EOF'
# >>> quick-setup-ubuntu-26:starship >>>
eval "$(starship init bash)"
# <<< quick-setup-ubuntu-26:starship <<<
EOF
)
    append_block "$HOME/.bashrc" "quick-setup-ubuntu-26:starship" "$starship_block"
  fi
else
  log_skip "Starship install disabled (INSTALL_STARSHIP=0)."
fi

if is_enabled "$INSTALL_FZF"; then
  log_step "Install fzf"
  if [ -d "$HOME/.fzf" ]; then
    log_success "fzf already installed."
  else
    if command -v git >/dev/null 2>&1; then
      if git clone --depth 1 https://github.com/junegunn/fzf.git "$HOME/.fzf"; then
        if "$HOME/.fzf/install" --all; then
          log_success "fzf installed."
        else
          log_error "fzf install script failed."
          add_error "fzf install failed"
        fi
      else
        log_error "fzf git clone failed."
        add_error "fzf clone failed"
      fi
    else
      log_error "git not available; cannot install fzf."
      add_error "git missing for fzf"
    fi
  fi

  fzf_block=$(cat <<'EOF'
# >>> quick-setup-ubuntu-26:fzf >>>
export FZF_CTRL_R_OPTS='--bind=tab:accept'
# <<< quick-setup-ubuntu-26:fzf <<<
EOF
)
  append_block "$HOME/.bashrc" "quick-setup-ubuntu-26:fzf" "$fzf_block"
else
  log_skip "fzf install disabled (INSTALL_FZF=0)."
fi

if is_enabled "$RUN_GIT_SETUP"; then
  log_step "Run git setup"
  if [ -n "$GIT_NAME" ] && [ -n "$GIT_EMAIL" ]; then
    if command -v npx >/dev/null 2>&1; then
      if npx -y @willh/git-setup --name "$GIT_NAME" --email "$GIT_EMAIL"; then
        log_success "Git setup completed."
      else
        log_error "Git setup failed."
        add_error "Git setup failed"
      fi
    else
      log_error "npx not available; cannot run git setup."
      add_error "npx missing for git setup"
    fi
  else
    log_warn "GIT_NAME and GIT_EMAIL not set; skipping git setup."
    add_manual "Set GIT_NAME and GIT_EMAIL, then run: npx -y @willh/git-setup --name \"Your Name\" --email you@example.com"
  fi
else
  log_skip "Git setup disabled (RUN_GIT_SETUP=0)."
fi

if [ "$IS_WSL" -eq 1 ] && is_enabled "$CONFIG_GIT_GCM_WSL"; then
  log_step "Configure Git Credential Manager (WSL)"
  gcm_path="/mnt/c/Program Files/Git/mingw64/bin/git-credential-manager.exe"
  if [ -x "$gcm_path" ]; then
    if git config --global credential.helper "$gcm_path"; then
      log_success "Git Credential Manager configured."
    else
      log_error "Failed to set Git Credential Manager."
      add_error "Git Credential Manager config failed"
    fi
  else
    log_warn "GCM not found at $gcm_path"
    add_manual "Install Git for Windows and re-run: git config --global credential.helper \"$gcm_path\""
  fi
fi

if is_enabled "$CONFIG_AZURE_DEVOPS_GIT"; then
  log_step "Configure Azure DevOps git auth settings"
  if git config --global credential.https://dev.azure.com.useHttpPath true; then
    log_success "Azure DevOps git auth setting configured."
  else
    log_error "Failed to configure Azure DevOps git auth setting."
    add_error "Azure DevOps git auth setting failed"
  fi
fi

log_step "Configure Vim"
vim_block=$(cat <<'EOF'
# >>> quick-setup-ubuntu-26:vimrc >>>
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

" Treat .log as messages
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
# <<< quick-setup-ubuntu-26:vimrc <<<
EOF
)
append_block "$HOME/.vimrc" "quick-setup-ubuntu-26:vimrc" "$vim_block"
if sudo cp "$HOME/.vimrc" /root/.vimrc; then
  log_success "Copied .vimrc to /root/.vimrc."
else
  log_warn "Failed to copy .vimrc to /root/.vimrc."
  add_error "Copy .vimrc to root failed"
fi

if is_enabled "$INSTALL_GH"; then
  log_step "Install GitHub CLI"
  if command -v gh >/dev/null 2>&1; then
    log_success "GitHub CLI already installed."
  else
    if ! command -v wget >/dev/null 2>&1; then
      run_cmd "Install wget" sudo apt-get install -y wget
    fi
    if command -v wget >/dev/null 2>&1; then
      sudo mkdir -p -m 755 /etc/apt/keyrings
      tmp_keyring="$(mktemp)"
      if wget -nv -O "$tmp_keyring" \
        https://cli.github.com/packages/githubcli-archive-keyring.gpg \
        && sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg < "$tmp_keyring" > /dev/null \
        && sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
        && sudo mkdir -p -m 755 /etc/apt/sources.list.d \
        && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
          | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null \
        && sudo apt-get update \
        && sudo apt-get install gh -y; then
        log_success "GitHub CLI installed."
      else
        log_error "GitHub CLI install failed."
        add_error "GitHub CLI install failed"
      fi
      rm -f "$tmp_keyring"
    else
      log_error "wget not available; cannot install GitHub CLI."
      add_error "wget missing for GitHub CLI"
    fi
  fi
  if command -v gh >/dev/null 2>&1; then
    gh help environment >/dev/null 2>&1 || true
    add_manual "Authenticate GitHub CLI: gh auth login --web -h github.com"
  fi
else
  log_skip "GitHub CLI install disabled (INSTALL_GH=0)."
fi

if is_enabled "$INSTALL_COPILOT"; then
  log_step "Install GitHub Copilot CLI"
  if command -v copilot >/dev/null 2>&1; then
    log_success "Copilot CLI already installed."
  else
    if ensure_node_env; then
      if npm install -g @github/copilot; then
        log_success "Copilot CLI installed."
      else
        log_error "Copilot CLI install failed."
        add_error "Copilot CLI install failed"
      fi
    else
      log_error "Linux npm not available; cannot install Copilot CLI."
      add_error "Linux npm missing for Copilot CLI"
    fi
  fi
  if command -v copilot >/dev/null 2>&1; then
    log_info "Copilot version: $(copilot -v 2>/dev/null || true)"
    add_manual "Start Copilot CLI: copilot"
  fi
else
  log_skip "Copilot CLI install disabled (INSTALL_COPILOT=0)."
fi

if is_enabled "$INSTALL_AGY"; then
  log_step "Install Google Antigravity CLI (agy)"
  if command -v agy >/dev/null 2>&1; then
    log_success "Antigravity CLI (agy) already installed."
  else
    if command -v curl >/dev/null 2>&1; then
      if curl -fsSL https://antigravity.google/cli/install.sh | bash; then
        log_success "Antigravity CLI (agy) installed."
      else
        log_error "Antigravity CLI install failed."
        add_error "Antigravity CLI install failed"
      fi
    else
      log_error "curl not available; cannot install Antigravity CLI."
      add_error "curl missing for Antigravity CLI"
    fi
  fi
  if command -v agy >/dev/null 2>&1; then
    log_info "Antigravity CLI version: $(agy -v 2>/dev/null || true)"
    if [ ! -x "$HOME/.local/bin/gemini-init" ]; then
      if command -v curl >/dev/null 2>&1; then
        if curl -sSL https://github.com/doggy8088/gemini-init/raw/main/gemini-init \
          -o "$HOME/.local/bin/gemini-init" \
          && chmod +x "$HOME/.local/bin/gemini-init"; then
          log_success "gemini-init installed."
        else
          log_warn "gemini-init install failed."
        fi
      fi
    else
      log_success "gemini-init already installed."
    fi
    add_manual "Run Antigravity CLI login/setup: agy"
    add_manual "Initialize project .gemini settings: gemini-init"
  fi
else
  log_skip "Antigravity CLI install disabled (INSTALL_AGY=0)."
fi

if is_enabled "$INSTALL_AICHAT"; then
  log_step "Install AIChat (via cargo)"
  if command -v aichat >/dev/null 2>&1 && aichat -V >/dev/null 2>&1; then
    log_success "AIChat already installed."
  else
    if [ -f "$HOME/.cargo/env" ]; then
      # shellcheck disable=SC1090
      . "$HOME/.cargo/env"
    fi
    if command -v cargo >/dev/null 2>&1; then
      if cargo install aichat; then
        log_success "AIChat installed via cargo."
      else
        log_error "AIChat cargo install failed."
        add_error "AIChat cargo install failed"
      fi
    else
      log_error "cargo not found. Rust toolchain (INSTALL_RUST=1) is required to install AIChat."
      add_error "cargo missing for AIChat"
    fi
  fi

  if command -v aichat >/dev/null 2>&1 && aichat -V >/dev/null 2>&1; then
    log_info "AIChat version: $(aichat -V 2>/dev/null || true)"
    if [ -n "$GEMINI_API_KEY" ]; then
      aichat_block=$(cat <<EOF
# >>> quick-setup-ubuntu-26:aichat >>>
export GEMINI_API_KEY='${GEMINI_API_KEY}'
export AICHAT_PLATFORM=gemini
export AICHAT_MODEL=gemini:gemini-3.5-flash-lite
# <<< quick-setup-ubuntu-26:aichat <<<
EOF
)
      append_block "$HOME/.profile" "quick-setup-ubuntu-26:aichat" "$aichat_block"
    else
      log_warn "GEMINI_API_KEY not set; AIChat env not configured."
      add_manual "Set GEMINI_API_KEY and add AIChat env vars to ~/.profile"
    fi

    if is_enabled "$AICHAT_SYNC_MODELS"; then
      if aichat --sync-models; then
        log_success "AIChat model list synced."
      else
        log_warn "AIChat model sync failed."
        add_error "AIChat model sync failed"
      fi
    fi
  fi
else
  log_skip "AIChat install disabled (INSTALL_AICHAT=0)."
fi

if is_enabled "$INSTALL_CODEX"; then
  log_step "Install Codex CLI"
  if command -v codex >/dev/null 2>&1; then
    log_success "Codex CLI already installed."
  else
    if command -v curl >/dev/null 2>&1; then
      if curl -fsSL https://chatgpt.com/codex/install.sh | sh; then
        log_success "Codex CLI installed."
      else
        log_error "Codex CLI install failed."
        add_error "Codex CLI install failed"
      fi
    else
      log_error "curl not available; cannot install Codex CLI."
      add_error "curl missing for Codex CLI"
    fi
  fi
  if command -v codex >/dev/null 2>&1; then
    log_info "Codex CLI version: $(codex --version 2>/dev/null || true)"
    codex_block=$(cat <<'EOF'
# >>> quick-setup-ubuntu-26:codex >>>
eval "$(codex completion bash)"
# <<< quick-setup-ubuntu-26:codex <<<
EOF
)
    append_block "$HOME/.bashrc" "quick-setup-ubuntu-26:codex" "$codex_block"
    add_manual "Login to Codex: codex login"
  fi
else
  log_skip "Codex CLI install disabled (INSTALL_CODEX=0)."
fi

if is_enabled "$INSTALL_CLAUDE"; then
  log_step "Install Claude Code"
  if command -v claude >/dev/null 2>&1; then
    log_success "Claude Code already installed."
  else
    if command -v curl >/dev/null 2>&1; then
      if curl -fsSL https://claude.ai/install.sh | bash; then
        log_success "Claude Code installed."
      else
        log_error "Claude Code install failed."
        add_error "Claude Code install failed"
      fi
    else
      log_error "curl not available; cannot install Claude Code."
      add_error "curl missing for Claude Code"
    fi
  fi
  if command -v claude >/dev/null 2>&1; then
    log_info "Claude Code version: $(claude --version 2>/dev/null || true)"
  fi
else
  log_skip "Claude Code install disabled (INSTALL_CLAUDE=0)."
fi

if is_enabled "$INSTALL_SUPERCLAUDE"; then
  log_step "Install SuperClaude (requires uvx)"
  if command -v uvx >/dev/null 2>&1; then
    if uvx SuperClaude install; then
      log_success "SuperClaude installed."
    else
      log_error "SuperClaude install failed."
      add_error "SuperClaude install failed"
    fi
  else
    log_warn "uvx not available; cannot install SuperClaude."
    add_error "uvx missing for SuperClaude"
  fi
fi

if is_enabled "$INSTALL_DOGGO"; then
  log_step "Install doggo (DNS DoH/DoT CLI)"
  if command -v doggo >/dev/null 2>&1; then
    log_success "doggo already installed."
  else
    if command -v curl >/dev/null 2>&1; then
      if curl -sS https://raw.githubusercontent.com/mr-karan/doggo/main/install.sh | sh -s -- -b "$HOME/.local/bin"; then
        log_success "doggo installed to ~/.local/bin."
      else
        log_error "doggo install failed."
        add_error "doggo install failed"
      fi
    else
      log_error "curl not available; cannot install doggo."
      add_error "curl missing for doggo"
    fi
  fi
else
  log_skip "doggo install disabled (INSTALL_DOGGO=0)."
fi

if is_enabled "$INSTALL_AZURE_CLI"; then
  log_step "Install Azure CLI"
  if command -v az >/dev/null 2>&1; then
    log_success "Azure CLI already installed."
  else
    if command -v curl >/dev/null 2>&1; then
      if curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash; then
        log_success "Azure CLI installed."
      else
        log_error "Azure CLI install failed."
        add_error "Azure CLI install failed"
      fi
    else
      log_error "curl not available; cannot install Azure CLI."
      add_error "curl missing for Azure CLI"
    fi
  fi
  if command -v az >/dev/null 2>&1; then
    log_info "Azure CLI version: $(az version 2>/dev/null | head -n1 || true)"
    add_manual "Login to Azure: az login"
  fi
else
  log_skip "Azure CLI install disabled (INSTALL_AZURE_CLI=0)."
fi

if is_enabled "$INSTALL_GCLOUD"; then
  log_step "Install Google Cloud SDK"
  if command -v gcloud >/dev/null 2>&1; then
    log_success "Google Cloud SDK already installed."
  else
    if command -v curl >/dev/null 2>&1; then
      if curl -sSL https://sdk.cloud.google.com | bash; then
        log_success "Google Cloud SDK install script completed."
      else
        log_error "Google Cloud SDK install failed."
        add_error "Google Cloud SDK install failed"
      fi
    else
      log_error "curl not available; cannot install Google Cloud SDK."
      add_error "curl missing for Google Cloud SDK"
    fi
  fi
  add_manual "Initialize gcloud: gcloud init"
else
  log_skip "Google Cloud SDK install disabled (INSTALL_GCLOUD=0)."
fi

log_step "Wrap-up"
add_manual "Reload shell: source ~/.profile && source ~/.bashrc"
if [ "${#manual_actions[@]}" -gt 0 ]; then
  log_tip "Manual actions to finish setup:"
  for action in "${manual_actions[@]}"; do
    log_tip "- $action"
  done
fi

if [ "${#errors[@]}" -gt 0 ]; then
  log_error "Some steps failed. Here is a clean summary:"
  for err in "${errors[@]}"; do
    log_error "- $err"
  done
  log_error "Please review the log: $LOG_FILE"
  log_error "Do not panic. Fixing this is totally doable. :)"
  exit 1
fi

log_success "All done! Your Ubuntu 26.04 setup looks great. High five!"
log_tip "Log file saved at: $LOG_FILE"
