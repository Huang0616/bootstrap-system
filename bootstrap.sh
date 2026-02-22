#!/bin/bash

################################################################################
# macOS 系统初始化 Bootstrap 脚本
# 功能：一键安装开发环境基础依赖
################################################################################

set -e  # 遇到错误立即退出

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 日志函数
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

################################################################################
# 配置变量
################################################################################

# Git 配置（根据需要修改）
GIT_NAME="Huang0616"
GIT_EMAIL="yh3025@nyu.edu"

# 脚本目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEPS_DIR="$SCRIPT_DIR/dependencies"

################################################################################
# 检查系统
################################################################################

log_info "检查系统环境..."

if [[ "$OSTYPE" != "darwin"* ]]; then
    log_error "此脚本仅支持 macOS 系统"
    exit 1
fi

log_success "系统检查通过：$(sw_vers -productName) $(sw_vers -productVersion)"

################################################################################
# 安装/更新 Homebrew
################################################################################

log_info "检查 Homebrew..."

if ! command -v brew &> /dev/null; then
    log_info "安装 Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # 添加 Homebrew 到 PATH（Apple Silicon）
    if [[ $(uname -m) == 'arm64' ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi

    log_success "Homebrew 安装完成"
else
    log_success "Homebrew 已安装：$(brew --version | head -1)"
    log_info "更新 Homebrew..."
    brew update
fi

################################################################################
# 安装基础工具
################################################################################

log_info "安装基础 CLI 工具..."

brew_packages=(
    "git"
    "node"
    "python@3.12"
    "ripgrep"
    "fd"
    "htop"
    "tree"
    "jq"
    "wget"
    "curl"
    "gh"
)

for pkg in "${brew_packages[@]}"; do
    if brew list "$pkg" &> /dev/null; then
        log_info "$pkg 已安装"
    else
        log_info "安装 $pkg..."
        brew install "$pkg"
        log_success "$pkg 安装完成"
    fi
done

################################################################################
# 配置 Git
################################################################################

log_info "配置 Git..."

git config --global user.name "$GIT_NAME"
git config --global user.email "$GIT_EMAIL"
git config --global init.defaultBranch main
git config --global core.autocrlf input

log_success "Git 配置完成"
log_info "  用户名: $GIT_NAME"
log_info "  邮箱: $GIT_EMAIL"

################################################################################
# 安装 Oh My Zsh
################################################################################

log_info "安装 Oh My Zsh..."

if [ ! -d "$HOME/.oh-my-zsh" ]; then
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
    log_success "Oh My Zsh 安装完成"
else
    log_info "Oh My Zsh 已安装"
fi

################################################################################
# 安装 Zsh 插件
################################################################################

log_info "安装 Zsh 插件..."

# zsh-autosuggestions
if [ ! -d "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions" ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
    log_success "zsh-autosuggestions 安装完成"
else
    log_info "zsh-autosuggestions 已安装"
fi

# zsh-completions
if [ ! -d "$HOME/.oh-my-zsh/custom/plugins/zsh-completions" ]; then
    git clone https://github.com/zsh-users/zsh-completions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-completions
    log_success "zsh-completions 安装完成"
else
    log_info "zsh-completions 已安装"
fi

# 更新 .zshrc 插件配置
if grep -q "plugins=(git)" ~/.zshrc; then
    sed -i '' 's/plugins=(git)/plugins=(git zsh-autosuggestions zsh-completions)/' ~/.zshrc
    log_success "Zsh 插件配置已更新"
fi

################################################################################
# 安装 npm 全局包
################################################################################

log_info "安装 npm 全局包..."

npm_packages=(
    "pnpm"
    "yarn"
    "npm-check-updates"
)

for pkg in "${npm_packages[@]}"; do
    if npm list -g "$pkg" &> /dev/null; then
        log_info "$pkg 已安装"
    else
        log_info "安装 $pkg..."
        npm install -g "$pkg"
        log_success "$pkg 安装完成"
    fi
done

################################################################################
# 安装 Python 包
################################################################################

log_info "安装 Python 包..."

pip_packages=(
    "pip"
    "setuptools"
    "wheel"
)

for pkg in "${pip_packages[@]}"; do
    log_info "安装/更新 $pkg..."
    pip3 install --upgrade "$pkg"
done

log_success "Python 包安装完成"

################################################################################
# 安装 Docker CLI
################################################################################

log_info "安装 Docker CLI..."

if command -v docker &> /dev/null; then
    log_info "Docker CLI 已安装"
else
    brew install docker
    log_success "Docker CLI 安装完成"
fi

################################################################################
# 创建目录结构
################################################################################

log_info "创建开发目录..."

mkdir -p ~/Projects
mkdir -p ~/Workspace
mkdir -p ~/.config

log_success "目录创建完成"

################################################################################
# 完成
################################################################################

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  🎉 系统初始化完成！${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
log_info "已安装："
echo "  ✅ Homebrew"
echo "  ✅ Node.js ($(node --version))"
echo "  ✅ Python ($(python3 --version))"
echo "  ✅ Git ($(git --version))"
echo "  ✅ Oh My Zsh"
echo "  ✅ Zsh 插件"
echo "  ✅ 基础 CLI 工具"
echo ""
log_warning "还需要手动配置："
echo "  🔐 GitHub CLI 登录: gh auth login"
echo "  🐳 安装 Docker Desktop"
echo "  🔑 配置 SSH 密钥"
echo ""
log_info "详情请查看: $SCRIPT_DIR/manual-steps.md"
echo ""
log_info "打开新终端以应用 Zsh 配置"
