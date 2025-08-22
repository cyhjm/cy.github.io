# Hexo个人博客

这是一个基于Hexo的个人博客项目，已经配置完成并可以运行。

## 快速开始

### 安装依赖
```bash
npm install
```

### 本地开发
```bash
hexo server
# 或者
npm run server
```

访问 http://localhost:4000 查看博客

### 创建新文章
```bash
hexo new post "文章标题"
```

### 生成静态文件
```bash
hexo generate
# 或者
npm run build
```

### 部署到GitHub Pages
```bash
hexo deploy
```

## 目录结构

```
├── _config.yml          # 主配置文件
├── _config.landscape.yml # 主题配置文件
├── package.json          # 项目依赖
├── scaffolds/            # 模板文件
├── source/               # 博客内容
│   └── _posts/          # 文章文件
├── themes/              # 主题目录
└── public/              # 生成的静态文件
```

## 常用命令

- `hexo new post "标题"` - 创建新文章
- `hexo new page "页面"` - 创建新页面
- `hexo clean` - 清理缓存
- `hexo generate` - 生成静态文件
- `hexo server` - 启动本地服务器
- `hexo deploy` - 部署到远程

## 主题和配置

当前使用默认的Landscape主题。你可以在 `_config.yml` 中修改博客标题、描述等基本信息。

## 写作格式

使用Markdown格式写作，支持YAML前置元数据：

```markdown
---
title: 文章标题
date: 2025-08-22 12:00:00
tags: [标签1, 标签2]
categories: 分类
---

文章内容...
```

## 部署配置

要部署到GitHub Pages，请修改 `_config.yml` 中的deploy配置：

```yaml
deploy:
  type: git
  repo: https://github.com/yourusername/yourusername.github.io.git
  branch: main
```

然后安装部署插件：
```bash
npm install hexo-deployer-git --save
```