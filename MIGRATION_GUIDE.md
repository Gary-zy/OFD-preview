# OFD Converter 分离指南

## 📋 概述

本文档说明如何将 `src/lib` 目录分离成独立的 npm 包。

## ✅ 已完成的工作

### 1. 创建独立包结构

```
packages/ofd-converter/
├── src/                    # 源代码
├── dist/                   # 构建输出（生成）
├── scripts/                # 构建和发布脚本
├── rollup.config.js        # Rollup 配置
├── tsconfig.json          # TypeScript 配置
├── package.json           # 包配置
├── README.md              # 包文档
└── .npmignore             # npm 忽略文件
```

### 2. 配置构建系统

- ✅ 使用 Rollup 进行构建
- ✅ 支持多种输出格式（CJS, ESM）
- ✅ 自动生成 TypeScript 类型定义
- ✅ 配置 peer dependencies（Vue 和 React 可选）

### 3. 更新主项目

- ✅ 移除 React 相关依赖
- ✅ 更新 vite.config.ts（移除 React 插件）
- ✅ 更新导入路径（使用 `ofd-converter` 包）
- ✅ 添加构建和开发脚本

### 4. 添加发布脚本

- ✅ `scripts/publish.sh` - 发布到 npm
- ✅ `scripts/version.sh` - 版本管理
- ✅ 支持 major/minor/patch 版本更新

## 🚀 使用方法

### 本地开发（Monorepo）

1. **安装依赖**

```bash
# 主项目依赖
npm install

# ofd-converter 包依赖
cd packages/ofd-converter && npm install
```

2. **开发模式**

```bash
# 终端 1: 监听构建 ofd-converter
npm run dev:lib

# 终端 2: 启动 Vue 开发服务器
npm run dev
```

3. **构建**

```bash
# 构建 ofd-converter
npm run build:lib

# 构建主项目
npm run build
```

### 发布到 npm

1. **进入包目录**

```bash
cd packages/ofd-converter
```

2. **更新版本**

```bash
# 补丁版本 (1.0.0 -> 1.0.1)
npm run version:patch

# 次版本 (1.0.0 -> 1.1.0)
npm run version:minor

# 主版本 (1.0.0 -> 2.0.0)
npm run version:major
```

3. **发布**

```bash
# 首先登录 npm
npm login

# 发布
npm run publish:npm
```

### 在其他项目中使用

1. **从 npm 安装**

```bash
npm install ofd-converter
```

2. **从本地安装（开发）**

```bash
npm install /path/to/vue-ofd-example/packages/ofd-converter
```

## 📦 包的依赖关系

### ofd-converter

**依赖（dependencies）：**
- jszip, jszip-utils
- jspdf, file-saver
- html2canvas
- ofd-xml-parser
- js-md5, js-sha1
- @lapo/asn1js
- jsrsasign, jsrsasign-util
- sm-crypto
- web-streams-polyfill

**可选的对等依赖（peerDependencies）：**
- vue (^3.0.0) - 可选
- react (^18.0.0) - 可选
- react-dom (^18.0.0) - 可选

### 主项目（vue-ofd-example）

**依赖：**
- ofd-converter (file:./packages/ofd-converter)
- vue
- vue-router
- file-saver

## 🔄 迁移清单

### 主项目更改

- [x] 创建 `packages/ofd-converter` 目录
- [x] 复制 `src/lib` 内容到新包
- [x] 配置 Rollup 和 TypeScript
- [x] 更新主项目 `package.json`
- [x] 移除 React 依赖
- [x] 更新 `vite.config.ts`
- [x] 更新组件导入路径
- [x] 添加构建和发布脚本
- [x] 更新 README 文档

### 待完成（可选）

- [ ] 添加单元测试
- [ ] 配置 GitHub Actions CI/CD
- [ ] 创建 CHANGELOG.md
- [ ] 添加示例代码
- [ ] 配置 Storybook（可选）

## 📝 注意事项

1. **React 组件示例保留**
   - React 组件仍然在 `src/lib/src/components/` 中
   - 这些是示例代码，不影响 Vue 项目
   - 用户可以根据需要使用或删除

2. **本地包链接**
   - 主项目通过 `file:./packages/ofd-converter` 链接本地包
   - 发布到 npm 后，其他项目可以直接安装

3. **版本同步**
   - 修改 `ofd-converter` 后需要重新构建
   - 使用 `npm run dev:lib` 监听变化

4. **npm 发布**
   - 首次发布前需要在 npm 注册账号
   - 包名 `ofd-converter` 可能已被占用，需要修改

## 🎯 下一步

1. **测试构建**
```bash
cd packages/ofd-converter
npm install
npm run build
```

2. **测试主项目**
```bash
npm install
npm run dev
```

3. **准备发布**
```bash
cd packages/ofd-converter
npm run version:patch
npm run publish:npm
```

## 📚 相关文档

- [Rollup 官方文档](https://rollupjs.org/)
- [npm 发布指南](https://docs.npmjs.com/cli/v9/commands/npm-publish)
- [TypeScript 声明文件](https://www.typescriptlang.org/docs/handbook/declaration-files/do-s-and-don-ts.html)
