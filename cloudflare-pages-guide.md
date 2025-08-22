# Cloudflare Pages 部署指南

## 🎯 问题分析

根据部署日志，主要问题是：
```
hexo: not found
```

这是因为Cloudflare Pages环境中没有全局安装hexo-cli，需要使用本地安装的版本。

## ✅ 解决方案

### 步骤1：确认package.json已修复

已更新package.json中的scripts：
```json
{
  "scripts": {
    "build": "npx hexo generate",
    "clean": "npx hexo clean",
    "deploy": "npx hexo deploy",
    "server": "npx hexo server",
    "dev": "npx hexo server"
  }
}
```

### 步骤2：Cloudflare Pages配置

**构建命令：**
```bash
npm run build
```

**构建输出目录：**
```
public
```

**Node.js版本：**
```
20
```

### 步骤3：重新部署

1. **提交修复后的代码**
```bash
git add package.json
git commit -m "fix: 修复Cloudflare Pages构建问题"
git push
```

2. **Cloudflare Pages自动构建**
- 等待Cloudflare Pages检测到推送
- 自动执行 `npm run build`
- 构建成功后会自动部署

## 🔧 高级配置（可选）

### 创建wrangler.toml（Cloudflare Pages配置）

```toml
name = "cy-github-io"
compatibility_date = "2024-01-01"

[build]
command = "npm run build"
output_dir = "public"

[env.production]
name = "cy-github-io"

[[redirects]]
from = "/old-post"
to = "/new-post"
status = 301

[[headers]]
for = "/css/*"
[headers.values]
Cache-Control = "public, max-age=31536000"
```

### 环境变量配置

在Cloudflare Pages设置中添加：

| 变量名 | 值 | 说明 |
|--------|-----|------|
| NODE_VERSION | 20 | Node.js版本 |
| NPM_FLAGS | --progress=false | npm标志 |

## 📋 验证步骤

### 本地测试（推荐）

```bash
# 清理缓存
npm run clean

# 构建测试
npm run build

# 检查public目录是否生成
ls public/
```

### 构建状态检查

1. 登录Cloudflare Dashboard
2. 进入Pages项目
3. 查看构建日志
4. 确认状态为"成功"

## 🚨 常见错误及解决

### 错误1：hexo命令未找到
```
✅ 已修复：使用npx hexo代替全局hexo
```

### 错误2：Node.js版本不兼容
```
✅ 解决方案：设置NODE_VERSION=20
```

### 错误3：构建超时
```
✅ 解决方案：检查package.json依赖
```

## 🎯 成功部署后的检查

1. **访问网站**：https://your-project.pages.dev
2. **检查页面**：确保所有链接正常
3. **检查样式**：确认CSS加载正常
4. **检查功能**：搜索、归档等功能正常

## 🔄 后续更新流程

```bash
# 1. 本地更新内容
hexo new post "新文章"

# 2. 本地预览
npm run server

# 3. 提交代码
git add .
git commit -m "添加新文章"
git push

# 4. Cloudflare自动构建部署
```

## 📊 性能优化建议

### 1. 启用缓存

在Cloudflare Pages设置中启用：
- 自动压缩：HTML, CSS, JS
- 缓存级别：标准

### 2. 图片优化

```bash
# 安装图片优化插件
npm install hexo-image-optimizer --save
```

### 3. CDN加速

Cloudflare Pages自动提供全球CDN加速，无需额外配置。

## ✅ 验证清单

- [ ] package.json中的scripts已更新
- [ ] 构建命令设置为`npm run build`
- [ ] 输出目录设置为`public`
- [ ] Node.js版本设置为20
- [ ] 提交并推送了修复代码
- [ ] Cloudflare Pages构建成功
- [ ] 网站正常访问

修复完成后，你的博客应该能够成功部署到Cloudflare Pages！