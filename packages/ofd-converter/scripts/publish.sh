#!/bin/bash

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  OFD Converter 发布脚本${NC}"
echo -e "${GREEN}========================================${NC}"

# 检查是否登录 npm
echo -e "\n${YELLOW}检查 npm 登录状态...${NC}"
if ! npm whoami > /dev/null 2>&1; then
    echo -e "${RED}错误: 请先登录 npm${NC}"
    echo "运行: npm login"
    exit 1
fi

# 构建
echo -e "\n${YELLOW}开始构建...${NC}"
npm run build

if [ $? -ne 0 ]; then
    echo -e "${RED}构建失败${NC}"
    exit 1
fi

# 检查 dist 目录
if [ ! -d "dist" ]; then
    echo -e "${RED}错误: dist 目录不存在${NC}"
    exit 1
fi

echo -e "${GREEN}构建成功！${NC}"

# 显示将要发布的内容
echo -e "\n${YELLOW}将要发布的内容:${NC}"
ls -lh dist/

# 确认发布
echo -e "\n${YELLOW}准备发布到 npm${NC}"
read -p "确认发布? (y/n) " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}正在发布...${NC}"
    npm publish --access public
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ 发布成功！${NC}"
    else
        echo -e "${RED}❌ 发布失败${NC}"
        exit 1
    fi
else
    echo -e "${YELLOW}已取消发布${NC}"
    exit 0
fi
