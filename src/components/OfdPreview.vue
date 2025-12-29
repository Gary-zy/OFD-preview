<template>
  <div class="ofd-preview-container flex flex-col bg-gray-50 rounded-lg p-4" :class="className" :style="style">
    <!-- 顶部信息栏 -->
    <div class="flex items-center justify-between mb-4">
      <div class="text-sm text-gray-600">
        文档尺寸: {{ pageSize.width }}mm x {{ pageSize.height }}mm
      </div>
      <div v-if="isRendering" class="text-sm text-blue-500">渲染中...</div>
    </div>

    <!-- 预览区域 -->
    <div
      ref="scrollContainerRef"
      class="ofd-preview-scroll-container flex-1 bg-gray-200 border-2 border-gray-300 rounded-lg overflow-auto"
      style="min-height: 500px; max-height: 70vh"
    >
      <div
        ref="containerRef"
        class="ofd-content-container"
        style="min-width: 800px; width: 100%"
      >
        <div v-if="!converter" class="flex items-center justify-center h-96 text-gray-400">
          请先上传 OFD 文件
        </div>
      </div>
    </div>

    <!-- 底部控制栏 -->
    <div class="ofd-preview-controls flex items-center justify-between mt-4 gap-4">
      <!-- 页面导航 -->
      <div class="ofd-page-navigation flex items-center gap-2">
        <button
          @click="handlePrevPage"
          :disabled="currentPage <= 0"
          class="px-3 py-1.5 bg-gray-200 hover:bg-gray-300 disabled:opacity-50 disabled:cursor-not-allowed rounded text-sm font-medium transition-colors"
        >
          上一页
        </button>
        <span class="text-sm font-medium px-3">
          {{ currentPage + 1 }} / {{ pageCount || 0 }}
        </span>
        <button
          @click="handleNextPage"
          :disabled="currentPage >= pageCount - 1"
          class="px-3 py-1.5 bg-gray-200 hover:bg-gray-300 disabled:opacity-50 disabled:cursor-not-allowed rounded text-sm font-medium transition-colors"
        >
          下一页
        </button>
      </div>

      <!-- 缩放控制 -->
      <div class="ofd-scale-control flex items-center gap-2">
        <span class="text-sm text-gray-600">缩放:</span>
        <select
          :value="scale"
          @change="handleScaleChange($event)"
          class="px-2 py-1.5 border border-gray-300 rounded text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
        >
          <option v-for="s in scaleOptions" :key="s" :value="s">
            {{ Math.round(s * 100) }}%
          </option>
        </select>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch, onMounted, nextTick } from 'vue'
import { OfdConverter } from '../lib/src/index'

interface Props {
  converter: OfdConverter | null
  currentPage: number
  scale: number
  className?: string
  style?: Record<string, any>
}

const props = withDefaults(defineProps<Props>(), {
  className: '',
  style: () => ({})
})

const emit = defineEmits<{
  pageChange: [page: number]
  scaleChange: [scale: number]
}>()

const containerRef = ref<HTMLDivElement | null>(null)
const scrollContainerRef = ref<HTMLDivElement | null>(null)
const isRendering = ref(false)
const hasRendered = ref(false)

const scaleOptions = [0.5, 0.75, 1, 1.5, 2, 3]

const pageCount = computed(() => props.converter?.getPageCount() || 0)
const pageSize = computed(() => {
  if (!props.converter) return { width: 210, height: 297 }
  return props.converter.getPageSize(props.currentPage)
})

// 监听 converter 变化
watch(() => props.converter, async (newConverter) => {
  if (newConverter) {
    hasRendered.value = false
    await renderDocument()
  }
})

// 监听 scale 变化
watch(() => props.scale, async () => {
  if (props.converter && containerRef.value) {
    hasRendered.value = false
    await renderDocument()
  }
})

// 监听页面变化
watch(() => props.currentPage, async (newPage) => {
  if (props.converter && hasRendered.value && newPage >= 0) {
    props.converter?.scrollToPage(newPage)
  }
})

const renderDocument = async () => {
  if (!props.converter || !containerRef.value || hasRendered.value) {
    return
  }

  const container = containerRef.value
  if (!container) return

  // 等待容器获得有效尺寸
  const checkAndRender = async () => {
    if (container.clientWidth === 0) {
      setTimeout(checkAndRender, 100)
      return
    }

    isRendering.value = true
    try {
      await props.converter!.renderToContainer(container, undefined, props.scale)
      hasRendered.value = true
    } catch (error) {
      console.error('渲染失败:', error)
    } finally {
      isRendering.value = false
    }
  }

  await nextTick()
  setTimeout(checkAndRender, 100)
}

const handlePrevPage = () => {
  if (props.currentPage > 0) {
    emit('pageChange', props.currentPage - 1)
  }
}

const handleNextPage = () => {
  if (props.currentPage < pageCount.value - 1) {
    emit('pageChange', props.currentPage + 1)
  }
}

const handleScaleChange = (e: Event) => {
  const target = e.target as HTMLSelectElement
  const newScale = parseFloat(target.value)
  emit('scaleChange', Math.max(0.5, Math.min(3, newScale)))
}

onMounted(() => {
  if (props.converter) {
    renderDocument()
  }
})
</script>
