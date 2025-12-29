# Packages 目录

这个目录包含项目的所有独立包。

## ofd-converter

一个纯前端实现的 OFD 文档预览和转换库。

### 使用方法

#### 本地开发

```bash
# 进入包目录
cd ofd-converter

# 安装依赖
npm install

# 开发模式（监听文件变化）
npm run dev

# 构建
npm run build
```

#### 发布到 npm

```bash
# 1. 更新版本号
npm run version:patch  # 或 version:minor, version:major

# 2. 发布
npm run publish:npm
```

### 包结构

```
ofd-converter/
├── src/                    # 源代码
│   ├── components/         # React 组件示例
│   ├── core/              # 核心功能
│   ├── utils/             # 工具类
│   └── types/             # 类型定义
├── dist/                  # 构建输出
├── scripts/               # 脚本文件
├── rollup.config.js       # Rollup 配置
├── tsconfig.json          # TypeScript 配置
└── package.json           # 包配置
```

### 在其他项目中使用

```bash
# 从 npm 安装
npm install ofd-converter

# 或从本地 monorepo 安装（在根目录）
npm install
```
