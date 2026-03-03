# 部署指南 - 周末计划抽签应用

## 📋 部署前准备

### 1. 服务器信息
- **服务器IP**: 8.152.103.199
- **部署路径**: /var/www/weekend-plan-app
- **Web服务器**: Nginx（推荐）

### 2. 本地构建产物
项目已成功构建，构建产物位于 `dist/` 目录：
- `dist/index.html` - 主页面
- `dist/assets/index-*.js` - JavaScript 文件
- `dist/assets/index-*.css` - 样式文件

## 🚀 部署步骤

### 方法一：使用部署脚本（推荐）

1. **确保你有服务器的SSH访问权限**
   ```bash
   # 测试SSH连接
   ssh root@8.152.103.199
   ```

2. **运行部署脚本**
   ```bash
   ./deploy.sh
   ```

   脚本会自动完成以下操作：
   - 在服务器上创建目录
   - 备份现有文件
   - 上传构建产物
   - 显示部署结果

### 方法二：手动部署

#### 步骤 1: 连接到服务器
```bash
ssh root@8.152.103.199
```

#### 步骤 2: 在服务器上创建目录
```bash
# 创建网站根目录
mkdir -p /var/www/weekend-plan-app

# 设置目录权限
chown -R www-data:www-data /var/www/weekend-plan-app
chmod -R 755 /var/www/weekend-plan-app
```

#### 步骤 3: 上传构建产物

**从本地机器执行**（在另一个终端窗口）：
```bash
# 上传整个 dist 目录的内容
scp -r dist/* root@8.152.103.199:/var/www/weekend-plan-app/
```

或者使用 rsync（更高效）：
```bash
rsync -avz --delete dist/ root@8.152.103.199:/var/www/weekend-plan-app/
```

#### 步骤 4: 配置 Nginx

1. **创建 Nginx 配置文件**
   ```bash
   # 在服务器上执行
   nano /etc/nginx/sites-available/weekend-plan-app
   ```

2. **粘贴以下配置**
   ```nginx
   server {
       listen 80;
       server_name 8.152.103.199;

       root /var/www/weekend-plan-app;
       index index.html;

       access_log /var/log/nginx/weekend-plan-access.log;
       error_log /var/log/nginx/weekend-plan-error.log;

       # Gzip 压缩
       gzip on;
       gzip_vary on;
       gzip_min_length 1024;
       gzip_types text/plain text/css text/xml text/javascript 
                  application/x-javascript application/xml+rss 
                  application/javascript application/json;

       # 静态资源缓存
       location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2|ttf|eot)$ {
           expires 1y;
           add_header Cache-Control "public, immutable";
       }

       # Vue Router history 模式
       location / {
           try_files $uri $uri/ /index.html;
       }

       # 安全头部
       add_header X-Frame-Options "SAMEORIGIN" always;
       add_header X-Content-Type-Options "nosniff" always;
       add_header X-XSS-Protection "1; mode=block" always;

       # 禁止访问隐藏文件
       location ~ /\. {
           deny all;
       }
   }
   ```

3. **启用站点配置**
   ```bash
   # 创建符号链接
   ln -s /etc/nginx/sites-available/weekend-plan-app /etc/nginx/sites-enabled/

   # 测试配置
   nginx -t

   # 如果测试通过，重启 Nginx
   systemctl restart nginx
   ```

#### 步骤 5: 配置防火墙（如果需要）

```bash
# 确保 HTTP 端口开放
ufw allow 80/tcp
ufw allow 443/tcp

# 重新加载防火墙
ufw reload
```

## 🔍 验证部署

### 1. 检查文件是否上传成功
```bash
# 在服务器上执行
ls -la /var/www/weekend-plan-app/
```

应该看到以下文件：
- `index.html`
- `assets/` 目录

### 2. 检查 Nginx 状态
```bash
systemctl status nginx
```

### 3. 查看访问日志
```bash
tail -f /var/log/nginx/weekend-plan-access.log
```

### 4. 在浏览器中访问
打开浏览器访问：http://8.152.103.199

## 🛠️ 故障排查

### 问题 1: 无法访问网站

**检查步骤：**
```bash
# 1. 检查 Nginx 是否运行
systemctl status nginx

# 2. 检查端口是否监听
netstat -tlnp | grep :80

# 3. 检查防火墙
ufw status

# 4. 检查 Nginx 错误日志
tail -f /var/log/nginx/weekend-plan-error.log
```

### 问题 2: 404 Not Found

**可能原因：**
- 文件路径不正确
- Nginx 配置中的 root 路径错误

**解决方案：**
```bash
# 检查文件是否存在
ls -la /var/www/weekend-plan-app/index.html

# 检查 Nginx 配置
cat /etc/nginx/sites-available/weekend-plan-app
```

### 问题 3: Vue Router 路由不工作

**解决方案：**
确保 Nginx 配置中有以下内容：
```nginx
location / {
    try_files $uri $uri/ /index.html;
}
```

### 问题 4: 权限问题

**解决方案：**
```bash
# 设置正确的权限
chown -R www-data:www-data /var/www/weekend-plan-app
chmod -R 755 /var/www/weekend-plan-app
```

## 🔄 更新部署

当需要更新应用时：

1. **本地重新构建**
   ```bash
   npm run build
   ```

2. **上传新文件**
   ```bash
   # 使用部署脚本
   ./deploy.sh

   # 或手动上传
   scp -r dist/* root@8.152.103.199:/var/www/weekend-plan-app/
   ```

3. **清除浏览器缓存**
   - 在浏览器中按 Ctrl+Shift+R（Windows）或 Cmd+Shift+R（Mac）强制刷新

## 📊 性能优化建议

1. **启用 HTTPS**
   - 使用 Let's Encrypt 免费证书
   - 安装 certbot: `apt install certbot python3-certbot-nginx`
   - 运行: `certbot --nginx -d 8.152.103.199`

2. **配置 CDN**
   - 将静态资源上传到 CDN
   - 修改资源引用路径

3. **启用 Brotli 压缩**
   - 安装: `apt install brotli`
   - 在 Nginx 中配置

## 📞 技术支持

如遇到问题，请检查：
1. Nginx 错误日志: `/var/log/nginx/weekend-plan-error.log`
2. Nginx 访问日志: `/var/log/nginx/weekend-plan-access.log`
3. 系统日志: `journalctl -xe`

## ✅ 部署检查清单

- [ ] 服务器 SSH 连接正常
- [ ] 构建产物已生成
- [ ] 服务器目录已创建
- [ ] 文件已上传到服务器
- [ ] Nginx 已安装并运行
- [ ] Nginx 配置已创建并启用
- [ ] 防火墙规则已配置
- [ ] 网站可通过浏览器访问
- [ ] 所有功能正常工作