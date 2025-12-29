<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <header class="bg-white shadow-sm">
      <div class="max-w-7xl mx-auto px-4 py-6">
        <h1 class="text-3xl font-bold text-gray-900">Vue 3 + OFD 预览组件示例</h1>
        <p class="text-gray-600 mt-2">
          使用 Vue 3 和 TypeScript 集成的 OFD 文档预览组件
        </p>
      </div>
    </header>

    <!-- Main Content -->
    <main class="max-w-7xl mx-auto px-4 py-8">
      <router-view />
    </main>

    <!-- Footer -->
    <footer class="border-t border-gray-200 bg-white mt-12">
      <div class="max-w-7xl mx-auto px-4 py-6">
        <p class="text-center text-sm text-gray-500">
          基于 Vue 3 + TypeScript + Vite 构建
        </p>
      </div>
    </footer>
  </div>
</template>

<script setup lang="ts">
</script>
