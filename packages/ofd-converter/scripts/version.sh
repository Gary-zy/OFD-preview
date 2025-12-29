#!/bin/bash

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

if [ -z "$1" ]; then
    echo -e "${RED}用法: npm run version [major|minor|patch]${NC}"
    echo "  major: 1.0.0 -> 2.0.0 (破坏性更新)"
    echo "  minor: 1.0.0 -> 1.1.0 (新功能)"
    echo "  patch: 1.0.0 -> 1.0.1 (bug 修复)"
    exit 1
fi

echo -e "${YELLOW}更新版本号: $1${NC}"

# 更新版本号
npm version $1 --no-git-tag-version

# 获取新版本号
NEW_VERSION=$(node -p "require('./package.json').version")

echo -e "${GREEN}新版本号: $NEW_VERSION${NC}"

# 提交更改
echo -e "\n${YELLOW}提交更改...${NC}"
git add package.json
git commit -m "chore: bump version to $NEW_VERSION"

echo -e "${GREEN}✅ 版本更新完成${NC}"
echo -e "${YELLOW}运行以下命令发布:${NC}"
echo "  npm run publish"
