#!/bin/bash

# view_recent_updates.sh
# 查看代码仓库最近更新的实用工具
# Utility to view recent updates of the code repository
#
# Usage: ./scripts/view_recent_updates.sh [number_of_commits]
# Default: shows 10 most recent commits

# Set default number of commits to show
DEFAULT_COMMITS=10
COMMITS=${1:-$DEFAULT_COMMITS}

# Colors for better readability
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Check if we're in a git repository
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo -e "${RED}错误: 当前目录不是git仓库 / Error: Not in a git repository${NC}"
    exit 1
fi

echo -e "${CYAN}================================================================${NC}"
echo -e "${CYAN}                Kaldi 代码仓库最近更新记录${NC}"
echo -e "${CYAN}            Recent Updates of Kaldi Repository${NC}"
echo -e "${CYAN}================================================================${NC}"
echo ""

# Get repository information
REPO_URL=$(git remote get-url origin 2>/dev/null || echo "本地仓库 / Local repository")
CURRENT_BRANCH=$(git branch --show-current 2>/dev/null || echo "未知 / Unknown")

echo -e "${YELLOW}仓库地址 / Repository:${NC} ${REPO_URL}"
echo -e "${YELLOW}当前分支 / Current Branch:${NC} ${CURRENT_BRANCH}"
echo -e "${YELLOW}显示最近 / Showing latest:${NC} ${COMMITS} commits"
echo ""

# Display commits with detailed formatting
echo -e "${GREEN}最近提交记录 / Recent Commits:${NC}"
echo -e "${PURPLE}================================================================${NC}"

git --no-pager log \
    --pretty=format:"%C(yellow)提交哈希 / Commit:%Creset %C(yellow)%h%Creset%n%C(blue)作者 / Author:%Creset %C(blue)%an <%ae>%Creset%n%C(green)日期 / Date:%Creset %C(green)%ad%Creset%n%C(magenta)消息 / Message:%Creset %C(white)%s%Creset%n%C(red)分支信息 / Refs:%Creset %C(red)%D%Creset%n%C(cyan)----------------------------------------------------------------%Creset" \
    --date=format:'%Y-%m-%d %H:%M:%S' \
    -${COMMITS}

echo ""
echo -e "${CYAN}================================================================${NC}"

# Additional repository statistics
echo -e "${YELLOW}仓库统计信息 / Repository Statistics:${NC}"
TOTAL_COMMITS=$(git rev-list --count HEAD 2>/dev/null || echo "无法计算 / Cannot calculate")
CONTRIBUTORS=$(git shortlog -sn | wc -l 2>/dev/null || echo "无法计算 / Cannot calculate")
LAST_COMMIT_DATE=$(git log -1 --format=%ad --date=format:'%Y-%m-%d %H:%M:%S' 2>/dev/null || echo "无法获取 / Cannot get")

echo -e "  ${BLUE}总提交数 / Total commits:${NC} ${TOTAL_COMMITS}"
echo -e "  ${BLUE}贡献者数量 / Contributors:${NC} ${CONTRIBUTORS}"
echo -e "  ${BLUE}最后提交时间 / Last commit:${NC} ${LAST_COMMIT_DATE}"

echo ""
echo -e "${GREEN}使用说明 / Usage:${NC}"
echo -e "  ${CYAN}./scripts/view_recent_updates.sh${NC}        - 显示最近10次提交 / Show latest 10 commits"
echo -e "  ${CYAN}./scripts/view_recent_updates.sh 20${NC}     - 显示最近20次提交 / Show latest 20 commits"
echo ""