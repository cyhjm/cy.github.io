# Hexo博客Git工作流详解

## 🎯 理解.gitignore中的配置

### 当前.gitignore文件分析

```
.DS_Store          # macOS系统文件
Thumbs.db          # Windows缩略图缓存
db.json            # Hexo数据库文件
*.log              # 日志文件
node_modules/      # npm依赖包
public/            # 生成的静态文件 ❗重点
.deploy*/          # 部署临时文件
_multiconfig.yml   # 多环境配置
```

## 📁 文件夹分类说明

### ✅ **需要提交到Git的文件**

```
├── _config.yml          # 主配置文件 ✅
├── _config.landscape.yml # 主题配置 ✅
├── package.json         # 项目依赖 ✅
├── source/              # 文章内容 ✅
│   └── _posts/          # 所有博客文章 ✅
├── themes/              # 主题文件 ✅
├── scaffolds/           # 文章模板 ✅
├── .github/             # GitHub Actions ✅
└── README.md            # 项目说明 ✅
```

### ❌ **不需要提交的文件**

```
├── public/              # 生成的静态网站 ❌
├── node_modules/        # npm依赖包 ❌
├── db.json             # Hexo数据库 ❌
├── *.log               # 日志文件 ❌
└── .deploy*/           # 部署临时文件 ❌
```

## 🔄 正确的Git工作流

### 1. **日常开发流程**

```bash
# 1. 创建新文章
hexo new post "文章标题"

# 2. 编辑文章内容
# 编辑 source/_posts/文章标题.md

# 3. 本地预览（不提交public）
hexo server

# 4. 确认无误后提交源代码
# 只提交Markdown文章和配置
```

### 2. **Git提交规范**

```bash
# 添加新文章
git add source/_posts/新文章.md
git commit -m "feat: 添加新文章《文章标题》"

# 修改配置
git add _config.yml
git commit -m "config: 更新网站配置"

# 更新主题
git add themes/
git commit -m "style: 更新主题样式"
```

### 3. **部署流程**

```bash
# 本地生成（不提交到Git）
hexo generate

# 部署到GitHub Pages
hexo deploy
# 或者手动部署public文件夹
```

## 📊 两种部署策略对比

### 策略A：源代码仓库（推荐）

**仓库结构：**
- 主仓库：存储源代码
- GitHub Pages：自动部署生成的public

**优点：**
- Git仓库干净
- 部署自动化
- 易于协作

**缺点：**
- 需要配置GitHub Actions

### 策略B：双分支部署

**分支结构：**
- `main`分支：存储源代码
- `gh-pages`分支：存储生成的public

**优点：**
- 简单直接

**缺点：**
- public文件仍占用Git空间

## 🛠️ 配置GitHub Actions自动部署

创建 `.github/workflows/pages.yml`：

```yaml
name: Pages

on:
  push:
    branches:
      - main

jobs:
  pages:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Use Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
      - name: Install dependencies
        run: npm install
      - name: Build
        run: npm run build
      - name: Deploy
        uses: peaceiris/actions-gh-pages@v4
        with:
          github_token: ${{ secrets.GITHUB_TOKEN }}
          publish_dir: ./public
```

## 📋 常见问题解答

### Q1：如果误提交了public怎么办？

```bash
# 从Git历史中删除public
git rm -r --cached public/
git commit -m "fix: 移除已生成的public文件夹"
git push
```

### Q2：如何备份生成的网站？

**方法1：GitHub Releases**
```bash
# 创建发布版本
git tag v1.0.0
git push origin v1.0.0
```

**方法2：本地备份**
```bash
# 压缩public文件夹
zip -r website-backup.zip public/
```

### Q3：团队协作如何处理？

```bash
# 克隆仓库
git clone https://github.com/username/blog-source.git

# 安装依赖
npm install

# 本地预览
hexo server

# 添加文章并提交
git add source/_posts/
git commit -m "新增文章"
git push
```

## 🎯 最佳实践总结

1. **只提交源代码** ✅
2. **自动生成忽略** ✅
3. **使用CI/CD部署** ✅
4. **定期清理历史** ✅

## 📊 文件大小对比

| 内容类型 | 大小 | 是否提交 |
|----------|------|----------|
| Markdown文章 | ~5KB | ✅ 提交 |
| 配置文件 | ~3KB | ✅ 提交 |
| 主题文件 | ~2MB | ✅ 提交 |
| 生成的public | ~50MB | ❌ 忽略 |
| node_modules | ~200MB | ❌ 忽略 |

通过正确配置.gitignore，你的Git仓库将保持整洁，部署流程也会更加高效！