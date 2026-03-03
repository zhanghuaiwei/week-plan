#!/bin/bash

# 部署脚本 - 将项目部署到阿里云服务器
# 服务器信息
SERVER_IP="8.152.103.199"
SERVER_USER="root"
SERVER_PATH="/var/www/weekend-plan-app"
LOCAL_DIST_PATH="./dist"

echo "🚀 开始部署到阿里云服务器..."
echo "📍 服务器地址: ${SERVER_IP}"
echo "📁 服务器路径: ${SERVER_PATH}"
echo ""

# 检查本地构建产物是否存在
if [ ! -d "$LOCAL_DIST_PATH" ]; then
    echo "❌ 错误: 本地构建产物目录不存在，请先运行 'npm run build'"
    exit 1
fi

echo "✅ 本地构建产物检查通过"
echo ""

# 创建远程目录
echo "📦 在服务器上创建目录..."
ssh ${SERVER_USER}@${SERVER_IP} "mkdir -p ${SERVER_PATH}"

# 备份现有文件（如果存在）
echo "💾 备份现有文件..."
ssh ${SERVER_USER}@${SERVER_IP} "
if [ -d '${SERVER_PATH}/assets' ]; then
    cp -r ${SERVER_PATH} ${SERVER_PATH}_backup_\$(date +%Y%m%d_%H%M%S)
    echo '✅ 备份完成'
else
    echo '⚠️  无需备份（首次部署）'
fi
"

# 上传构建产物
echo "📤 上传构建产物到服务器..."
scp -r ${LOCAL_DIST_PATH}/* ${SERVER_USER}@${SERVER_IP}:${SERVER_PATH}/

if [ $? -eq 0 ]; then
    echo "✅ 上传成功"
else
    echo "❌ 上传失败"
    exit 1
fi

echo ""
echo "🎉 部署完成！"
echo "🌐 访问地址: http://${SERVER_IP}"
echo ""
echo "📋 后续步骤:"
echo "1. 确保 Web 服务器（如 nginx）已配置并指向 ${SERVER_PATH}"
echo "2. 重启 Web 服务器使配置生效"
echo "3. 在浏览器中访问 http://${SERVER_IP} 验证部署"