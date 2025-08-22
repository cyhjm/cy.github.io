# Hexo博客部署到GitHub Pages指南

## 前提条件

1. 拥有一个GitHub账号
2. 创建了 `yourusername.github.io` 仓库
3. 本博客已经准备好发布

## 配置步骤

### 1. 安装部署插件

```bash
npm install hexo-deployer-git --save
```

### 2. 配置部署信息

编辑 `_config.yml` 文件，添加以下内容：

```yaml
# Deployment
deploy:
  type: git
  repo: https://github.com/yourusername/yourusername.github.io.git
  branch: main
  message: Site updated: {{ now('YYYY-MM-DD HH:mm:ss') }}
```

将 `yourusername` 替换为你的GitHub用户名。

### 3. 配置网站URL

在 `_config.yml` 中修改：

```yaml
url: https://yourusername.github.io
root: /
```

### 4. 部署命令

```bash
hexo clean
hexo generate
hexo deploy
```

或者使用npm脚本：

```bash
npm run clean
npm run build
npm run deploy
```

## 首次部署

1. 确保GitHub仓库已经创建
2. 本地已经配置Git用户信息：
   ```bash
   git config --global user.name "你的名字"
   git config --global user.email "你的邮箱"
   ```
3. 运行部署命令
4. 等待5-10分钟，访问 `https://yourusername.github.io`

## 自动化部署（可选）

可以配置GitHub Actions实现自动部署：

创建 `.github/workflows/pages.yml` 文件，内容如下：

```yaml
name: Pages

on:
  push:
    branches:
      - main  # default branch

jobs:
  pages:
    runs-on: ubuntu-latest
    permissions:
      contents: write
    steps:
      - uses: actions/checkout@v4
        with:
          token: ${{ secrets.GITHUB_TOKEN }}
          submodules: true
      - name: Use Node.js 20
        uses: actions/setup-node@v4
        with:
          node-version: '20'
      - name: Cache NPM dependencies
        uses: actions/cache@v4
        with:
          path: node_modules
          key: ${{ runner.OS }}-npm-cache
          restore-keys: |
            ${{ runner.OS }}-npm-cache
      - name: Install Dependencies
        run: npm install
      - name: Build
        run: npm run build
      - name: Deploy
        uses: peaceiris/actions-gh-pages@v4
        with:
          github_token: ${{ secrets.GITHUB_TOKEN }}
          publish_dir: ./public
```

## 常见问题

### 1. 部署后样式丢失

确保 `_config.yml` 中的 `url` 和 `root` 配置正确。

### 2. 页面404错误

- 检查GitHub Pages设置是否启用
- 确认部署分支正确（通常是main或gh-pages）
- 等待几分钟让GitHub Pages生效

### 3. 部署失败

- 检查GitHub Token权限
- 确认仓库名称格式正确：`username.github.io`
- 检查网络连接

## 自定义域名（可选）

1. 在GitHub仓库设置中添加自定义域名
2. 在DNS提供商处配置CNAME记录
3. 在source目录添加CNAME文件

## 更新博客

每次更新博客后，只需运行：

```bash
hexo deploy
```

即可自动部署最新内容。