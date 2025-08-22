@echo off
echo ================================
echo    Hexo博客更新脚本
echo ================================

echo 正在清理缓存...
hexo clean

echo 正在生成静态文件...
hexo generate

echo 正在启动本地服务器...
echo 访问 http://localhost:4000 查看效果
echo 按 Ctrl+C 停止服务器
echo.
hexo server

pause