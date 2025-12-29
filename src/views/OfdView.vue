<template>
  <div class="ofd-view">
    <OfdProcessor
      @file-loaded="handleFileLoaded"
      @convert-complete="handleConvertComplete"
      @error="handleError"
    />
  </div>
</template>

<script setup lang="ts">
import OfdProcessor from '../components/OfdProcessor.vue'
import { OfdConverter } from '../lib/src/index'

const handleFileLoaded = (file: File, converter: OfdConverter) => {
  console.log('✅ 文件加载成功')
  console.log('文件名:', file.name)
  console.log('文件大小:', (file.size / 1024 / 1024).toFixed(2), 'MB')
  console.log('总页数:', converter.getPageCount())
}

const handleConvertComplete = (blob: Blob | Blob[], format: string) => {
  console.log('✅ 转换完成')
  console.log('输出格式:', format)
  if (Array.isArray(blob)) {
    console.log('输出文件数:', blob.length)
  } else {
    console.log('输出大小:', (blob.size / 1024 / 1024).toFixed(2), 'MB')
  }
}

const handleError = (error: string) => {
  console.error('❌ 发生错误:', error)
}
</script>
