# 项目结构说明

## 整体结构

```
vue-ofd-example/                    # Monorepo 根目录
├── packages/                       # 独立包目录
│   ├── README.md                   # 包目录说明
│   └── ofd-converter/              # OFD 转换核心库
│       ├── src/                    # 源代码
│       │   ├── components/         # React 组件（示例）
│       │   │   ├── OfdPreview.tsx
│       │   │   ├── OfdProcessor.tsx
│       │   │   └── example.tsx
│       │   ├── core/               # 核心功能
│       │   │   ├── ofd.js
│       │   │   ├── ofd_parser.js
│       │   │   ├── ofd_render.js
│       │   │   ├── ofd_util.js
│       │   │   ├── verify_signature_util.js
│       │   │   ├── sm3.js
│       │   │   ├── pipeline.js
│       │   │   └── jbig2/           # JBIG2 解码器
│       │   ├── utils/              # 工具类
│       │   │   └── OfdConverter.ts
│       │   ├── types/              # 类型定义
│       │   │   └── index.ts
│       │   └── index.ts            # 入口文件
│       ├── dist/                   # 构建输出（生成）
│       │   ├── index.js            # CommonJS
│       │   ├── index.esm.js        # ES Module
│       │   └── index.d.ts          # TypeScript 类型
│       ├── scripts/                # 构建和发布脚本
│       │   ├── publish.sh          # 发布脚本
│       │   └── version.sh          # 版本管理脚本
│       ├── rollup.config.js        # Rollup 配置
│       ├── tsconfig.json           # TypeScript 配置
│       ├── package.json            # 包配置
│       ├── README.md               # 包文档
│       └── .npmignore              # npm 忽略文件
├── src/                            # Vue 示例应用
│   ├── assets/                     # 静态资源
│   │   └── main.css
│   ├── components/                 # Vue 组件
│   │   ├── OfdProcessor.vue        # OFD 处理组件
│   │   └── OfdPreview.vue          # OFD 预览组件
│   ├── views/                      # 页面视图
│   │   └── OfdView.vue             # 主页面
│   ├── lib/                        # ⚠️ 已废弃（使用 packages/ofd-converter）
│   ├── App.vue                     # 根组件
│   └── main.ts                     # 入口文件
├── index.html                      # HTML 模板
├── vite.config.ts                  # Vite 配置
├── tailwind.config.js              # Tailwind CSS 配置
├── postcss.config.js               # PostCSS 配置
├── tsconfig.json                   # TypeScript 配置
├── tsconfig.node.json              # Node TypeScript 配置
├── package.json                    # 主项目配置
├── README.md                       # 项目文档
├── MIGRATION_GUIDE.md              # 迁移指南
└── PROJECT_STRUCTURE.md            # 本文件
```

## 包的职责

### ofd-converter (packages/ofd-converter)

**职责：**
- OFD 文件解析和渲染
- 文档转换（OFD -> 图片/PDF）
- 提供核心 API
- 提供 React 组件示例

**导出内容：**
```typescript
// 核心 API
export { OfdConverter } from './utils/OfdConverter'
export { parseOfdDocument, renderOfd } from './core/ofd'
export { validateOfdFile, packBlobsToZip } from './utils/OfdConverter'

// React 组件（示例）
export { OfdPreview } from './components/OfdPreview'
export { OfdProcessor } from './components/OfdProcessor'

// 类型定义
export type { OfdTargetFormat, OfdPageRange, ... }
```

**目标用户：**
- 需要集成 OFD 功能的 Vue 项目
- 需要集成 OFD 功能的 React 项目
- 需要底层 API 的其他框架项目

### vue-ofd-example (根目录)

**职责：**
- Vue 3 示例应用
- 展示如何使用 ofd-converter
- 提供参考实现

**依赖关系：**
- 依赖于本地的 `ofd-converter` 包
- 不直接依赖 React

## 文件导入关系

### 主项目导入 ofd-converter

```vue
<!-- src/components/OfdProcessor.vue -->
<script setup lang="ts">
import { OfdConverter, packBlobsToZip } from 'ofd-converter'
</script>
```

### ofd-converter 包内部导入

```typescript
// src/index.ts
export { OfdConverter } from './utils/OfdConverter'
export { OfdPreview } from './components/OfdPreview'
```

## 构建流程

### 开发模式

```bash
# 1. 监听构建 ofd-converter
npm run dev:lib
# 输出: packages/ofd-converter/dist/*

# 2. 启动 Vue 开发服务器
npm run dev
# Vite 自动使用本地 ofd-converter 包
```

### 生产构建

```bash
# 1. 构建 ofd-converter
cd packages/ofd-converter && npm run build

# 2. 构建 Vue 项目
cd ../.. && npm run build
```

### 发布流程

```bash
cd packages/ofd-converter

# 1. 更新版本
npm run version:patch  # 自动提交 git

# 2. 发布到 npm
npm run publish:npm   # 构建 + 发布
```

## 关键配置文件

### packages/ofd-converter/package.json

**重要配置：**
```json
{
  "name": "ofd-converter",
  "main": "dist/index.js",           // CommonJS 入口
  "module": "dist/index.esm.js",     // ES Module 入口
  "types": "dist/index.d.ts",        // TypeScript 类型入口
  "peerDependencies": {
    "vue": "^3.0.0",                 // 可选
    "react": "^18.0.0"               // 可选
  }
}
```

### rollup.config.js

**功能：**
- 生成 CommonJS 和 ES Module 两种格式
- 自动处理 TypeScript 编译
- 生成类型定义文件
- 外部化所有依赖（不打包到 bundle 中）

### vite.config.ts

**变更：**
- 移除 `@vitejs/plugin-react`
- 保留 `@vitejs/plugin-vue`

## 路径别名

### 主项目
```typescript
// tsconfig.json & vite.config.ts
'@': './src'
```

### ofd-converter 包
```typescript
// 无路径别名，使用相对路径
import { xxx } from './utils/OfdConverter'
```

## 依赖关系图

```
vue-ofd-example (主项目)
    ↓ 依赖
ofd-converter (本地包)
    ↓ 依赖
- jszip
- jspdf
- html2canvas
- ofd-xml-parser
- 其他工具库...

vue-ofd-example (主项目)
    ↓ 不再依赖
❌ react
❌ react-dom
❌ @vitejs/plugin-react
```

## 最佳实践

1. **开发时**
   - 保持 `npm run dev:lib` 运行以监听变化
   - 修改核心代码后自动重新构建

2. **提交前**
   - 确保 `ofd-converter` 构建成功
   - 测试主项目功能正常

3. **发布时**
   - 更新版本号
   - 检查构建输出
   - 先发布到 npm 测试
   - 更新主项目的 npm 依赖

4. **版本管理**
   - 遵循语义化版本（Semantic Versioning）
   - major: 破坏性更新
   - minor: 新功能
   - patch: bug 修复
