# 快速开始指南

## 📦 已完成的工作

✅ 成功将 `src/lib` 分离为独立的 npm 包 `ofd-converter`
✅ 移除了主项目中的 React 依赖
✅ 配置了完整的构建和发布流程
✅ 构建测试通过

## 🚀 立即使用

### 方式 1: 本地开发（Monorepo）

```bash
# 1. 安装所有依赖
npm install
cd packages/ofd-converter && npm install

# 2. 构建库文件
cd ../..
npm run build:lib

# 3. 启动开发服务器
npm run dev
```

访问 http://localhost:3000

### 方式 2: 发布到 npm 后使用

```bash
# 1. 进入包目录
cd packages/ofd-converter

# 2. 登录 npm
npm login

# 3. 更新版本
npm run version:patch

# 4. 发布
npm run publish:npm

# 5. 在其他项目中使用
# npm install ofd-converter
```

## 📝 使用示例

### 在 Vue 3 项目中

```vue
<template>
  <OfdProcessor
    @file-loaded="handleFileLoaded"
    @convert-complete="handleConvertComplete"
  />
</template>

<script setup lang="ts">
import { OfdConverter } from 'ofd-converter'
import OfdProcessor from './components/OfdProcessor.vue'

const handleFileLoaded = (file, converter) => {
  console.log('文件加载成功:', file.name)
  console.log('总页数:', converter.getPageCount())
}
</script>
```

### 纯 JavaScript/TypeScript

```typescript
import { OfdConverter } from 'ofd-converter'

const converter = new OfdConverter()
await converter.loadOfd(file)
await converter.renderToContainer(container)

// 转换为图片
const blobs = await converter.convertToImage({
  format: 'png',
  quality: 90,
  scale: 2
})

// 转换为 PDF
const pdf = await converter.convertToPdf({
  pageSize: 'A4',
  orientation: 'portrait'
})
```

## 📊 构建输出

构建成功生成的文件：

```
packages/ofd-converter/dist/
├── index.js           # CommonJS 格式
├── index.esm.js       # ES Module 格式
├── index.d.ts         # TypeScript 类型定义
└── *.map              # Source maps
```

## 🎯 关键变化

### 之前（React + Vue 混合）

```json
{
  "dependencies": {
    "react": "^18.3.1",
    "react-dom": "^18.3.1",
    "@types/react": "^18.3.27",
    "@vitejs/plugin-react": "^5.1.2"
  }
}
```

### 现在（纯 Vue）

```json
{
  "dependencies": {
    "ofd-converter": "file:./packages/ofd-converter"
  }
}
```

## 📚 相关文档

- `README.md` - 项目总览
- `PROJECT_STRUCTURE.md` - 详细的项目结构
- `MIGRATION_GUIDE.md` - 完整的迁移指南
- `packages/README.md` - 包目录说明
- `packages/ofd-converter/README.md` - ofd-converter 包文档

## ✅ 下一步建议

1. **测试功能**
   - 启动开发服务器并测试所有功能
   - 验证 OFD 文件预览和转换

2. **清理旧代码**（可选）
   - 删除 `src/lib` 目录（已迁移到 packages/ofd-converter）
   - 删除示例 React 组件（如果不需要）

3. **发布到 npm**
   - 注册 npm 账号（如果还没有）
   - 修改包名（如果 `ofd-converter` 已被占用）
   - 按照发布流程操作

4. **添加测试**
   - 为核心功能添加单元测试
   - 添加端到端测试

5. **完善文档**
   - 添加 API 文档
   - 添加更多使用示例
   - 添加贡献指南

## 🐛 常见问题

### Q: 导入 'ofd-converter' 报错？

A: 确保先构建库文件：
```bash
npm run build:lib
```

### Q: 构建失败？

A: 清除 node_modules 重新安装：
```bash
rm -rf node_modules packages/ofd-converter/node_modules
npm install
cd packages/ofd-converter && npm install
```

### Q: 类型定义错误？

A: 确保 TypeScript 配置正确：
```json
{
  "compilerOptions": {
    "moduleResolution": "bundler"
  }
}
```

## 🎉 成功！

你现在拥有一个：
- ✅ 纯 Vue 3 项目（无 React 依赖）
- ✅ 独立的 ofd-converter npm 包
- ✅ 完整的构建和发布流程
- ✅ TypeScript 类型支持
- ✅ 框架无关的核心功能

开始使用吧！🚀
