# 快速开始指南

## 一键安装（推荐新手）

```bash
# 1. 下载或克隆此项目
cd bootstrap-system

# 2. 运行安装向导
./install.sh

# 3. 选择 "全部安装（推荐）"
```

## 完全自动安装

```bash
# 直接运行主脚本（无交互）
./bootstrap.sh
```

## 验证安装

```bash
# 检查工具版本
node --version
python3 --version
git --version
docker --version
gh --version

# 检查 Oh My Zsh
echo $ZSH

# 检查 Zsh 插件
ls ~/.oh-my-zsh/custom/plugins/
```

## 手动配置清单

自动安装完成后，还需要：

- [ ] **GitHub CLI 登录**: `gh auth login`
- [ ] **Docker Desktop**: `brew install --cask docker`
- [ ] **SSH 密钥**: 见 `manual-steps.md`

## 目录说明

```
bootstrap-system/
├── bootstrap.sh           # 完全自动安装脚本
├── install.sh            # 交互式安装向导
├── manual-steps.md       # 手动配置详细说明
├── QUICKSTART.md         # 本文件
├── dependencies/         # 依赖配置
│   ├── brew-bundle.txt  # Homebrew 包
│   ├── npm-packages.txt # npm 全局包
│   └── pip-packages.txt # Python 包
└── README.md            # 完整文档
```

## 常见问题

### 脚本运行失败怎么办？

1. 确保有执行权限：`chmod +x *.sh`
2. 确认是 macOS 系统
3. 检查网络连接
4. 查看错误信息并搜索解决方案

### 想自定义安装哪些工具？

编辑 `bootstrap.sh` 中的包列表：

```bash
# 修改 Homebrew 包
brew_packages=(
    "git"
    "node"
    # 添加或删除你需要的包
)
```

### 如何卸载？

```bash
# 卸载 Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/uninstall.sh)"

# 删除 Oh My Zsh
rm -rf ~/.oh-my-zsh

# 恢复原 .zshrc（如果有备份）
mv ~/.zshrc.pre-oh-my-zsh ~/.zshrc
```

## 下一步

1. 完成 [manual-steps.md](./manual-steps.md) 中的手动配置
2. 根据需求安装开发工具（VS Code、IDE 等）
3. 开始你的开发之旅！🚀
