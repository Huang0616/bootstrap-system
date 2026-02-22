#!/bin/bash

################################################################################
# 快速安装脚本 - 交互式选择需要安装的组件
################################################################################

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  macOS 系统初始化向导${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# 功能选择
options=(
    "全部安装（推荐）"
    "仅安装基础开发环境"
    "仅安装 Homebrew"
    "仅安装 Node.js 和 Python"
    "仅安装 Oh My Zsh"
    "退出"
)

echo "请选择安装选项："
select opt in "${options[@]}"; do
    case $REPLY in
        1)
            echo -e "${GREEN}开始完整安装...${NC}"
            bash "$SCRIPT_DIR/bootstrap.sh"
            break
            ;;
        2)
            echo -e "${GREEN}安装基础开发环境...${NC}"
            bash "$SCRIPT_DIR/bootstrap.sh" --basic-only
            break
            ;;
        3)
            echo -e "${GREEN}安装 Homebrew...${NC}"
            /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
            break
            ;;
        4)
            echo -e "${GREEN}安装 Node.js 和 Python...${NC}"
            brew install node python@3.12
            break
            ;;
        5)
            echo -e "${GREEN}安装 Oh My Zsh...${NC}"
            sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
            break
            ;;
        6)
            echo -e "${YELLOW}退出安装${NC}"
            exit 0
            ;;
        *)
            echo -e "${YELLOW}无效选项，请重新选择${NC}"
            ;;
    esac
done

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  安装完成！${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${BLUE}别忘了手动配置：${NC}"
echo "  📖 查看 manual-steps.md 了解详情"
echo "  🔐 GitHub CLI: gh auth login"
echo "  🐳 Docker Desktop: brew install --cask docker"
