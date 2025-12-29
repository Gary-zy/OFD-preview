import typescript from '@rollup/plugin-typescript';
import resolve from '@rollup/plugin-node-resolve';
import commonjs from '@rollup/plugin-commonjs';
import dts from 'rollup-plugin-dts';
import peerDepsExternal from 'rollup-plugin-peer-deps-external';

export default [
  // 主构建配置
  {
    input: 'src/index.ts',
    output: [
      {
        file: 'dist/index.js',
        format: 'cjs',
        sourcemap: true,
        exports: 'named',
      },
      {
        file: 'dist/index.esm.js',
        format: 'esm',
        sourcemap: true,
      },
    ],
    plugins: [
      peerDepsExternal(),
      resolve({
        browser: true,
      }),
      commonjs(),
      typescript({
        tsconfig: './tsconfig.json',
        declaration: false,
      }),
    ],
    external: [
      'vue',
      'react',
      'react-dom',
      // 依赖项
      'jszip',
      'jszip-utils',
      'jspdf',
      'file-saver',
      'html2canvas',
      'ofd-xml-parser',
      'js-md5',
      'js-sha1',
      '@lapo/asn1js',
      'jsrsasign',
      'jsrsasign-util',
      'sm-crypto',
      'web-streams-polyfill',
    ],
  },
  // 类型定义文件构建配置
  {
    input: 'src/index.ts',
    output: {
      file: 'dist/index.d.ts',
      format: 'esm',
    },
    plugins: [
      dts({
        compilerOptions: {
          baseUrl: '.',
          paths: {
            '@/*': ['src/*'],
          },
        },
      }),
    ],
    external: [
      'vue',
      'react',
      'react-dom',
      'jszip',
      'jszip-utils',
      'jspdf',
      'file-saver',
      'html2canvas',
      'ofd-xml-parser',
      'js-md5',
      'js-sha1',
      '@lapo/asn1js',
      'jsrsasign',
      'jsrsasign-util',
      'sm-crypto',
      'web-streams-polyfill',
    ],
  },
];
