#!/bin/bash

# GitHub 代码推送脚本
# 用于自动推送代码更新到 GitHub 仓库

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# GitHub 仓库信息
REPO_URL="git@github.com:zhanghuaiwei/week-plan.git"
BRANCH="main"

# 显示帮助信息
show_help() {
    echo -e "${BLUE}GitHub 代码推送脚本${NC}"
    echo ""
    echo "用法: ./push.sh [选项] [提交信息]"
    echo ""
    echo "选项:"
    echo "  -h, --help       显示帮助信息"
    echo "  -f, --force      强制推送（覆盖远程）"
    echo "  -t, --tag TAG    创建并推送标签"
    echo "  -n, --no-build   跳过构建步骤"
    echo ""
    echo "示例:"
    echo "  ./push.sh \"修复登录bug\""
    echo "  ./push.sh -f \"强制更新\""
    echo "  ./push.sh -t v1.0.0 \"发布1.0.0版本\""
    echo ""
}

# 解析参数
FORCE_PUSH=false
CREATE_TAG=""
SKIP_BUILD=false
COMMIT_MSG=""

while [[ $# -gt 0 ]]; do
    case $1 in
        -h|--help)
            show_help
            exit 0
            ;;
        -f|--force)
            FORCE_PUSH=true
            shift
            ;;
        -t|--tag)
            CREATE_TAG="$2"
            shift 2
            ;;
        -n|--no-build)
            SKIP_BUILD=true
            shift
            ;;
        *)
            COMMIT_MSG="$1"
            shift
            ;;
    esac
done

# 如果没有提供提交信息，使用默认信息
if [ -z "$COMMIT_MSG" ]; then
    COMMIT_MSG="更新代码 $(date '+%Y-%m-%d %H:%M:%S')"
fi

echo -e "${BLUE}🚀 开始推送代码到 GitHub...${NC}"
echo ""

# 检查是否在 git 仓库中
if [ ! -d ".git" ]; then
    echo -e "${RED}❌ 错误：当前目录不是 Git 仓库${NC}"
    echo -e "${YELLOW}提示：请先运行 git init 初始化仓库${NC}"
    exit 1
fi

# 检查远程仓库配置
echo -e "${BLUE}📋 检查远程仓库配置...${NC}"
REMOTE_URL=$(git remote get-url origin 2>/dev/null || echo "")
if [ -z "$REMOTE_URL" ]; then
    echo -e "${YELLOW}⚠️  未配置远程仓库，正在添加...${NC}"
    git remote add origin "$REPO_URL"
    echo -e "${GREEN}✅ 远程仓库已添加${NC}"
else
    echo -e "${GREEN}✅ 远程仓库: $REMOTE_URL${NC}"
fi
echo ""

# 检查是否有未提交的更改
echo -e "${BLUE}📋 检查代码更改...${NC}"
if git diff-index --quiet HEAD --; then
    echo -e "${YELLOW}⚠️  没有需要提交的更改${NC}"
    
    # 检查是否有未跟踪的文件
    UNTRACKED=$(git ls-files --others --exclude-standard)
    if [ -z "$UNTRACKED" ]; then
        echo -e "${YELLOW}💡 提示：工作区是干净的，无需推送${NC}"
        
        # 如果指定了标签，仍然推送标签
        if [ -n "$CREATE_TAG" ]; then
            echo ""
            echo -e "${BLUE}🏷️  创建标签: $CREATE_TAG${NC}"
            git tag -a "$CREATE_TAG" -m "版本 $CREATE_TAG"
            echo -e "${BLUE}📤 推送标签到远程...${NC}"
            git push origin "$CREATE_TAG"
            echo -e "${GREEN}✅ 标签推送成功！${NC}"
        fi
        
        exit 0
    fi
fi
echo ""

# 显示更改摘要
echo -e "${BLUE}📊 更改摘要:${NC}"
git status --short
echo ""

# 构建项目（除非跳过）
if [ "$SKIP_BUILD" = false ]; then
    echo -e "${BLUE}🔨 构建项目...${NC}"
    
    # 检查是否有 npm
    if ! command -v npm &> /dev/null; then
        echo -e "${RED}❌ 错误：未找到 npm，请确保 Node.js 已安装${NC}"
        exit 1
    fi
    
    # 安装依赖
    echo -e "${BLUE}📦 安装依赖...${NC}"
    npm install
    
    # 构建项目
    echo -e "${BLUE}🏗️  构建生产版本...${NC}"
    npm run build
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ 构建成功${NC}"
    else
        echo -e "${RED}❌ 构建失败，请检查错误信息${NC}"
        exit 1
    fi
    echo ""
fi

# 添加所有更改
echo -e "${BLUE}➕ 添加更改到暂存区...${NC}"
git add .
echo -e "${GREEN}✅ 更改已添加${NC}"
echo ""

# 提交更改
echo -e "${BLUE}💾 提交更改...${NC}"
echo -e "${YELLOW}提交信息: $COMMIT_MSG${NC}"
git commit -m "$COMMIT_MSG" --no-gpg-sign
echo -e "${GREEN}✅ 提交成功${NC}"
echo ""

# 推送到远程仓库
echo -e "${BLUE}📤 推送到远程仓库...${NC}"
if [ "$FORCE_PUSH" = true ]; then
    echo -e "${YELLOW}⚠️  使用强制推送模式${NC}"
    git push -u origin "$BRANCH" --force
else
    # 先尝试拉取更新，避免冲突
    echo -e "${BLUE}🔄 尝试拉取远程更新...${NC}"
    if git pull origin "$BRANCH" --rebase --no-gpg-sign 2>/dev/null; then
        echo -e "${GREEN}✅ 已同步远程更新${NC}"
    else
        echo -e "${YELLOW}⚠️  拉取失败，尝试直接推送...${NC}"
    fi
    
    # 推送
    git push -u origin "$BRANCH"
fi

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ 代码推送成功！${NC}"
else
    echo -e "${RED}❌ 推送失败${NC}"
    echo -e "${YELLOW}提示：如果推送被拒绝，可以尝试使用 -f 参数强制推送${NC}"
    exit 1
fi
echo ""

# 创建并推送标签（如果指定）
if [ -n "$CREATE_TAG" ]; then
    echo -e "${BLUE}🏷️  创建标签: $CREATE_TAG${NC}"
    git tag -a "$CREATE_TAG" -m "版本 $CREATE_TAG"
    echo -e "${BLUE}📤 推送标签到远程...${NC}"
    git push origin "$CREATE_TAG"
    echo -e "${GREEN}✅ 标签推送成功！${NC}"
    echo ""
fi

# 显示推送结果
echo -e "${BLUE}📈 推送统计:${NC}"
git log --oneline -1
echo ""

echo -e "${GREEN}🎉 所有操作完成！${NC}"
echo -e "${BLUE}🌐 仓库地址: https://github.com/zhanghuaiwei/week-plan${NC}"
