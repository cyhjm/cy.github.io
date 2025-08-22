@echo off
echo ================================
echo    Hexo博客部署脚本
echo ================================

echo 步骤1: 清理缓存...
hexo clean

echo 步骤2: 生成静态文件...
hexo generate

echo 步骤3: 部署到GitHub Pages...
hexo deploy

echo.
echo 部署完成！
echo 请访问 https://yourusername.github.io 查看效果
echo 注意: 部署可能需要几分钟生效

pause