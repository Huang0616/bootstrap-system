# 系统初始化 Bootstrap 脚本

这是一个用于 macOS 系统一键初始化的开发环境安装脚本。

## 🚀 快速开始

```bash
# 克隆或下载此项目后，执行：
./bootstrap.sh
```

## 📋 自动安装内容

| 工具 | 版本/说明 |
|------|----------|
| **Homebrew** | 包管理器（如未安装会自动安装） |
| **Node.js** | 最新 LTS 版本 |
| **Python 3** | 最新版本 |
| **Git** | 配置用户信息 |
| **Oh My Zsh** | Zsh 框架 |
| **Zsh 插件** | zsh-autosuggestions, zsh-completions |
| **基础 CLI 工具** | ripgrep, fd, htop, tree, jq |
| **Docker CLI** | 命令行工具 |

## 🔐 需要手动配置的内容

| 项目 | 说明 | 命令 |
|------|------|------|
| **GitHub CLI** | 登录 GitHub | `gh auth login` |
| **Docker Desktop** | 图形化 Docker 管理 | 需要手动下载安装 |
| **SSH 密钥** | 生成并添加到 GitHub | 见 `manual-steps.md` |

## 📁 目录结构

```
bootstrap-system/
├── bootstrap.sh           # 主安装脚本
├── manual-steps.md        # 手动步骤详细说明
├── dependencies/         # 依赖配置
│   ├── brew-bundle.txt  # Homebrew 依赖列表
│   ├── npm-packages.txt # npm 全局包列表
│   └── pip-packages.txt # pip 包列表
└── README.md            # 本文件
```

## ⚙️ 自定义配置

### 修改 Git 用户信息

编辑 `bootstrap.sh` 中的以下变量：

```bash
GIT_NAME="Your Name"
GIT_EMAIL="your.email@example.com"
```

### 添加/删除自动安装的包

编辑 `dependencies/` 目录下的对应文件：

- `brew-bundle.txt` - Homebrew 包
- `npm-packages.txt` - npm 全局包
- `pip-packages.txt` - Python 包

## 📖 手动步骤详情

详见 [manual-steps.md](./manual-steps.md)

## 🔧 故障排查

### Homebrew 安装失败

如果 Homebrew 安装失败，可以手动安装：

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### Node.js 版本问题

如需特定版本，使用 `nvm`：

```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
nvm install --lts
```

## 📝 更新日志

- **v1.0** (2026-02-22) - 初始版本，基础开发环境配置

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 License

MIT
