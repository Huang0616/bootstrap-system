# 手动配置步骤

此文档列出了自动安装脚本无法完成的手动配置步骤。

## 📋 目录

1. [GitHub CLI 登录](#github-cli-登录)
2. [Docker Desktop 安装](#docker-desktop-安装)
3. [SSH 密钥配置](#ssh-密钥配置)
4. [其他可选配置](#其他可选配置)

---

## GitHub CLI 登录

### 为什么需要手动登录？

GitHub CLI (`gh`) 需要交互式授权来完成 OAuth 流程，无法自动完成。

### 登录步骤

```bash
# 1. 启动登录流程
gh auth login

# 2. 按提示选择：
#    - What account do you want to log into? → GitHub.com
#    - What is your preferred protocol for Git operations? → HTTPS
#    - Authenticate Git with your GitHub credentials? → Yes
#    - How would you like to authenticate GitHub CLI? → Login with a web browser

# 3. 按提示在浏览器中完成授权

# 4. 验证登录
gh auth status
```

### 验证是否成功

```bash
# 查看登录状态
gh auth status

# 测试 API 调用
gh repo view
```

---

## Docker Desktop 安装

### 为什么需要手动安装？

Docker Desktop 需要 GUI 交互和系统权限（root），无法通过脚本自动安装。

### 安装方法

#### 方法一：使用 Homebrew（推荐）

```bash
# 安装 Docker Desktop
brew install --cask docker

# 启动 Docker Desktop
open /Applications/Docker.app
```

#### 方法二：手动下载安装

1. 访问 Docker 官网：https://www.docker.com/products/docker-desktop
2. 下载 macOS 版本（Intel 或 Apple Silicon）
3. 双击 `.dmg` 文件拖拽到 Applications 文件夹
4. 启动 Docker Desktop

### 首次启动配置

1. **同意服务条款**
   - 启动后会弹出服务条款窗口，点击 "Accept"

2. **授予系统权限**
   - Docker 会请求系统权限（网络、文件访问等）
   - 点击 "Grant Access" 授予权限
   - 可能需要输入管理员密码

3. **等待初始化**
   - Docker Desktop 需要初始化虚拟机
   - 首次启动通常需要 2-5 分钟
   - 等待顶部菜单栏出现 Docker 图标（鲸鱼图标）

### 验证安装

```bash
# 检查 Docker 版本
docker --version

# 检查 Docker Compose 版本
docker-compose --version

# 测试运行容器
docker run hello-world
```

### 常见问题

**问题：Docker 命令找不到**

```bash
# 确保 Docker Desktop 正在运行
open /Applications/Docker.app

# 等待 1-2 分钟后重试
docker --version
```

**问题：Docker 图标一直显示启动中**

- 可能是权限问题，检查系统设置 → 隐私与安全性
- 重启 Docker Desktop 或重启电脑

---

## SSH 密钥配置

### 为什么需要？

用于免密码 Git 操作（克隆、推送代码到 GitHub）。

### 生成 SSH 密钥

```bash
# 1. 生成新密钥（使用 ED25519 算法）
ssh-keygen -t ed25519 -C "your.email@example.com"

# 按提示操作：
# - 保存路径：直接回车（使用默认 ~/.ssh/id_ed25519）
# - 密码短语：可以为空（直接回车），或者设置一个密码
```

### 添加密钥到 SSH 代理

```bash
# 1. 启动 SSH 代理
eval "$(ssh-agent -s)"

# 2. 添加私钥
ssh-add ~/.ssh/id_ed25519

# 3. 验证密钥已添加
ssh-add -l
```

### 添加公钥到 GitHub

```bash
# 1. 复制公钥内容
cat ~/.ssh/id_ed25519.pub

# 或使用 pbcopy（macOS）
pbcopy < ~/.ssh/id_ed25519.pub
```

然后在 GitHub 添加：

1. 访问 https://github.com/settings/keys
2. 点击 "New SSH key"
3. 粘贴公钥内容
4. 给密钥起个名字（如 "MacBook Pro"）
5. 点击 "Add SSH key"

### 测试 SSH 连接

```bash
# 测试 GitHub 连接
ssh -T git@github.com

# 成功会显示：Hi <username>! You've successfully authenticated...
```

---

## 其他可选配置

### 设置默认 Shell

```bash
# 将 Zsh 设置为默认 Shell
chsh -s $(which zsh)

# 重新登录后生效
```

### 配置 VS Code

```bash
# 安装 VS Code（如果未安装）
brew install --cask visual-studio-code

# 安装常用扩展（需要手动打开 VS Code 安装）
# - Prettier
# - ESLint
# - GitLens
# - GitHub Copilot
```

### 配置 Git 分支策略

```bash
# 设置默认分支为 main
git config --global init.defaultBranch main

# 设置拉取策略
git config --global pull.rebase false

# 设置凭证存储（免输入密码）
git config --global credential.helper store
```

### 安装 Oh My Zsh 主题（可选）

```bash
# 安装 Powerlevel10k 主题
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k

# 在 ~/.zshrc 中设置主题
sed -i '' 's/ZSH_THEME="robbyrussell"/ZSH_THEME="powerlevel10k\/powerlevel10k"/' ~/.zshrc

# 重启终端后运行配置向导
p10k configure
```

---

## 完成清单

完成以下所有步骤后，你的开发环境就完全配置好了：

- [ ] GitHub CLI 已登录
- [ ] Docker Desktop 已安装并运行
- [ ] SSH 密钥已生成并添加到 GitHub
- [ ] Docker 命令可用
- [ ] Git 配置正确
- [ ] Zsh 和插件正常工作

## 获取帮助

如果遇到问题：

1. 查看各工具的官方文档
2. 搜索错误信息
3. 在 GitHub Issues 中提问

---

祝开发愉快！🚀
