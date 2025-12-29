# Vue 3 + OFD 预览组件示例

这是一个使用 Vue 3 + TypeScript + Vite 构建的 OFD 文档预览和转换应用。

## ✨ 功能特性

- ✅ OFD 文档在线预览
- ✅ 页面导航（上一页/下一页）
- ✅ 缩放控制（50% - 300%）
- ✅ 转换为 PNG/JPEG/WebP
- ✅ 转换为 PDF
- ✅ 自定义页面范围
- ✅ 图片质量和分辨率调节
- ✅ PDF 页面设置

## 🏗️ 项目结构

本项目采用 **Monorepo** 架构，包含：

```
vue-ofd-example/
├── packages/                    # 独立包目录
│   └── ofd-converter/          # OFD 转换核心库（可独立发布）
│       ├── src/                # 源代码
│       ├── dist/               # 构建输出
│       └── scripts/            # 构建和发布脚本
├── src/                        # Vue 示例应用
│   ├── components/            # Vue 组件
│   ├── views/                 # 页面视图
│   └── lib/                   # 库文件（已废弃，使用 packages/ofd-converter）
├── package.json               # 主项目配置
└── vite.config.ts            # Vite 配置
```

## 📦 ofd-converter 包

`ofd-converter` 是一个独立的 npm 包，可以单独使用和发布。

### 特点

- 📦 **独立发布**：可以单独发布到 npm
- 🔄 **框架无关**：核心功能不依赖任何框架
- 🎯 **TypeScript**：完整的类型定义
- 🚀 **零依赖 React**：主项目不再需要 React 依赖

### 使用方法

#### 在其他项目中使用

```bash
npm install ofd-converter
```

#### 本地开发

```bash
# 进入包目录
cd packages/ofd-converter

# 安装依赖
npm install

# 开发模式
npm run dev

# 构建
npm run build

# 发布到 npm
npm run publish:npm
```

详见 [packages/ofd-converter/README.md](./packages/ofd-converter/README.md)

## 🚀 快速开始

### 1. 安装依赖

```bash
# 安装主项目依赖
npm install

# 安装 ofd-converter 包依赖
cd packages/ofd-converter && npm install
```

### 2. 启动开发服务器

```bash
npm run dev
```

### 3. 构建库文件

```bash
# 构建 ofd-converter 包
npm run build:lib
```

## 🔧 可用脚本

### 主项目

```bash
npm run dev          # 启动开发服务器
npm run build        # 构建生产版本
npm run preview      # 预览生产构建
npm run build:lib    # 构建 ofd-converter 包
npm run dev:lib      # 监听模式构建 ofd-converter 包
```

### ofd-converter 包

```bash
npm run build           # 构建
npm run dev             # 监听模式构建
npm run version:patch   # 更新补丁版本 (1.0.0 -> 1.0.1)
npm run version:minor   # 更新次版本 (1.0.0 -> 1.1.0)
npm run version:major   # 更新主版本 (1.0.0 -> 2.0.0)
npm run publish:npm     # 发布到 npm
```

## 📝 组件使用示例

### 基础使用

```vue
<template>
  <OfdProcessor
    @file-loaded="handleFileLoaded"
    @convert-complete="handleConvertComplete"
    @error="handleError"
  />
</template>

<script setup lang="ts">
import OfdProcessor from './components/OfdProcessor.vue'

const handleFileLoaded = (file, converter) => {
  console.log('文件加载:', file.name)
  console.log('总页数:', converter.getPageCount())
}

const handleConvertComplete = (blob, format) => {
  console.log('转换完成:', format)
}

const handleError = (error) => {
  console.error('错误:', error)
}
</script>
```

## 🎯 迁移说明

如果你的项目之前使用 `src/lib`，现在需要更新导入路径：

### 之前

```typescript
import { OfdConverter } from '../lib/src/index'
```

### 现在

```typescript
import { OfdConverter } from 'ofd-converter'
```

## 📄 许可证

MIT

## 🙏 致谢

基于 [ofd.js](https://github.com/DLTech21/ofd.js) 构建
# OFD-preview
