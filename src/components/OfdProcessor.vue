<template>
  <div class="ofd-processor-vue max-w-7xl mx-auto p-6" :class="className" :style="style">
    <!-- 文件上传区域 -->
    <div
      v-if="!ofdConverter"
      @drop="handleDrop"
      @dragover="handleDragOver"
      class="ofd-upload-area border-2 border-dashed border-gray-300 rounded-lg p-12 text-center cursor-pointer hover:border-blue-500 transition-colors"
      @click="triggerFileInput"
    >
      <input
        ref="fileInputRef"
        type="file"
        accept=".ofd"
        @change="handleFileChange"
        class="hidden"
      />
      <div class="text-4xl mb-4">📄</div>
      <h3 class="text-lg font-semibold mb-2">拖拽 OFD 文件到此处</h3>
      <p class="text-gray-600 mb-4">或点击选择文件</p>
      <p class="text-sm text-gray-500">支持 .ofd 格式，最大 50MB</p>
    </div>

    <!-- 加载进度 -->
    <div
      v-if="converting && !ofdConverter"
      class="ofd-loading-progress bg-white rounded-lg p-6 shadow-sm"
    >
      <div class="flex items-center justify-between mb-2">
        <span class="text-sm font-medium">{{ progress.status }}</span>
        <span class="text-sm text-gray-600">
          {{ progress.current }} / {{ progress.total }}
        </span>
      </div>
      <div class="w-full bg-gray-200 rounded-full h-2">
        <div
          class="bg-blue-500 h-2 rounded-full transition-all"
          :style="{ width: `${(progress.current / progress.total) * 100}%` }"
        />
      </div>
    </div>

    <!-- 主内容区域 -->
    <div v-if="ofdConverter" class="ofd-main-content flex flex-col gap-6">
      <!-- 预览区域 -->
      <div class="ofd-preview-section w-full">
        <h2 class="text-lg font-semibold mb-4">文档预览</h2>
        <OfdPreview
          :converter="ofdConverter"
          :currentPage="currentPage"
          @page-change="handlePageChange"
          :scale="scale"
          @scale-change="handleScaleChange"
        />
      </div>

      <!-- 设置区域 -->
      <div class="ofd-settings-section w-full">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <!-- 文件信息 -->
          <div class="ofd-file-info bg-white rounded-lg p-4 shadow-sm h-fit">
            <h3 class="font-semibold mb-2">文件信息</h3>
            <div class="text-sm text-gray-600 space-y-1">
              <p>文件名: {{ file?.name }}</p>
              <p>文件大小: {{ ((file?.size || 0) / 1024 / 1024).toFixed(2) }} MB</p>
              <p>总页数: {{ pageCount }}</p>
            </div>
            <button
              @click="handleReset"
              class="ofd-reset-btn mt-3 px-4 py-2 text-sm bg-gray-200 hover:bg-gray-300 rounded transition-colors"
            >
              重新上传
            </button>
          </div>

          <!-- 转换设置 -->
          <div class="ofd-conversion-settings bg-white rounded-lg p-4 shadow-sm">
            <h3 class="font-semibold mb-4">转换设置</h3>

            <!-- 输出格式 -->
            <div class="mb-4">
              <label class="block text-sm font-medium mb-2">输出格式</label>
              <div class="grid grid-cols-2 gap-2">
                <button
                  v-for="format in ['png', 'jpeg', 'webp', 'pdf']"
                  :key="format"
                  @click="targetFormat = format"
                  :class="[
                    'py-2 px-4 rounded text-sm font-medium transition-colors',
                    targetFormat === format
                      ? 'bg-blue-500 text-white'
                      : 'bg-gray-200 hover:bg-gray-300'
                  ]"
                >
                  {{ format.toUpperCase() }}
                </button>
              </div>
            </div>

            <!-- 图片选项 -->
            <template v-if="targetFormat !== 'pdf'">
              <!-- 页面范围 -->
              <div class="mb-4">
                <label class="block text-sm font-medium mb-2">转换页面</label>
                <div class="flex gap-2 mb-2">
                  <button
                    v-for="range in ['all', 'current', 'custom']"
                    :key="range"
                    @click="imagePages = range"
                    :class="[
                      'py-1 px-3 rounded text-sm',
                      imagePages === range
                        ? 'bg-blue-500 text-white'
                        : 'bg-gray-200 hover:bg-gray-300'
                    ]"
                  >
                    {{ range === 'all' ? '全部页' : range === 'current' ? '当前页' : '自定义' }}
                  </button>
                </div>
                <input
                  v-if="imagePages === 'custom'"
                  v-model="customPages"
                  type="text"
                  placeholder="例如: 1,3-5,8"
                  class="w-full px-3 py-2 border border-gray-300 rounded text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
                />
              </div>

              <!-- 图片质量 -->
              <div class="mb-4">
                <label class="block text-sm font-medium mb-2">
                  图片质量: {{ imageQuality }}%
                </label>
                <input
                  v-model.number="imageQuality"
                  type="range"
                  min="1"
                  max="100"
                  class="w-full"
                />
              </div>

              <!-- 分辨率 -->
              <div class="mb-4">
                <label class="block text-sm font-medium mb-2">分辨率</label>
                <select
                  v-model.number="imageScale"
                  class="w-full px-3 py-2 border border-gray-300 rounded text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
                >
                  <option :value="1">标准 (1x)</option>
                  <option :value="2">高清 (2x)</option>
                  <option :value="3">超清 (3x)</option>
                </select>
              </div>
            </template>

            <!-- PDF 选项 -->
            <template v-if="targetFormat === 'pdf'">
              <div class="mb-4">
                <label class="block text-sm font-medium mb-2">页面尺寸</label>
                <select
                  v-model="pdfPageSize"
                  class="w-full px-3 py-2 border border-gray-300 rounded text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
                >
                  <option value="A4">A4</option>
                  <option value="A3">A3</option>
                  <option value="original">原始尺寸</option>
                </select>
              </div>

              <div class="mb-4">
                <label class="block text-sm font-medium mb-2">页面方向</label>
                <div class="flex gap-2">
                  <button
                    @click="pdfOrientation = 'portrait'"
                    :class="[
                      'flex-1 py-2 rounded text-sm',
                      pdfOrientation === 'portrait'
                        ? 'bg-blue-500 text-white'
                        : 'bg-gray-200 hover:bg-gray-300'
                    ]"
                  >
                    纵向
                  </button>
                  <button
                    @click="pdfOrientation = 'landscape'"
                    :class="[
                      'flex-1 py-2 rounded text-sm',
                      pdfOrientation === 'landscape'
                        ? 'bg-blue-500 text-white'
                        : 'bg-gray-200 hover:bg-gray-300'
                    ]"
                  >
                    横向
                  </button>
                </div>
              </div>

              <div class="mb-4">
                <label class="flex items-center gap-2">
                  <input
                    v-model="pdfCompression"
                    type="checkbox"
                    class="rounded"
                  />
                  <span class="text-sm font-medium">启用压缩</span>
                </label>
              </div>
            </template>
          </div>
        </div>

        <!-- 转换按钮 -->
        <div class="ofd-convert-btn-wrapper mt-6">
          <button
            @click="handleConvert"
            :disabled="converting"
            class="w-full py-3 bg-blue-500 hover:bg-blue-600 disabled:bg-gray-400 disabled:cursor-not-allowed text-white font-semibold rounded-lg transition-colors"
          >
            {{ converting ? '转换中...' : '开始转换' }}
          </button>
        </div>

        <!-- 转换进度 -->
        <div
          v-if="converting && ofdConverter"
          class="ofd-convert-progress mt-4 bg-white rounded-lg p-4 shadow-sm"
        >
          <div class="flex items-center justify-between mb-2">
            <span class="text-sm font-medium">{{ progress.status }}</span>
            <span class="text-sm text-gray-600">
              {{ progress.current }} / {{ progress.total }}
            </span>
          </div>
          <div class="w-full bg-gray-200 rounded-full h-2">
            <div
              class="bg-blue-500 h-2 rounded-full transition-all"
              :style="{ width: `${(progress.current / progress.total) * 100}%` }"
            />
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import { saveAs } from 'file-saver'
import { OfdConverter, packBlobsToZip } from 'ofd-converter'
import OfdPreview from './OfdPreview.vue'

interface Props {
  className?: string
  style?: Record<string, any>
}

const props = withDefaults(defineProps<Props>(), {
  className: '',
  style: () => ({})
})

const emit = defineEmits<{
  fileLoaded: [file: File, converter: OfdConverter]
  convertComplete: [blob: Blob | Blob[], format: string]
  error: [error: string]
}>()

// 状态
const file = ref<File | null>(null)
const ofdConverter = ref<OfdConverter | null>(null)
const currentPage = ref(0)
const scale = ref(1)
const converting = ref(false)
const progress = ref({ current: 0, total: 0, status: '' })
const fileInputRef = ref<HTMLInputElement | null>(null)

// 转换设置
const targetFormat = ref<'png' | 'jpeg' | 'webp' | 'pdf'>('png')
const imageQuality = ref(90)
const imageScale = ref(2)
const imagePages = ref<'all' | 'current' | 'custom'>('all')
const customPages = ref('')
const pdfPageSize = ref<'A4' | 'A3' | 'original'>('A4')
const pdfOrientation = ref<'portrait' | 'landscape'>('portrait')
const pdfCompression = ref(true)

const pageCount = computed(() => ofdConverter.value?.getPageCount() || 0)

// 文件上传
const triggerFileInput = () => {
  fileInputRef.value?.click()
}

const handleFileChange = async (e: Event) => {
  const target = e.target as HTMLInputElement
  const selectedFile = target.files?.[0]
  if (selectedFile) {
    await handleFileUpload(selectedFile)
  }
}

const handleFileUpload = async (uploadedFile: File) => {
  // 验证文件
  const extension = uploadedFile.name.toLowerCase().split('.').pop()
  if (extension !== 'ofd') {
    alert('文件格式不正确，请上传 .ofd 文件')
    emit('error', '文件格式不正确')
    return
  }

  const maxSize = 50 * 1024 * 1024
  if (uploadedFile.size > maxSize) {
    alert('文件过大，最大支持 50MB')
    emit('error', '文件过大')
    return
  }

  file.value = uploadedFile
  converting.value = true
  progress.value = { current: 0, total: 4, status: '正在加载文件...' }

  try {
    console.log('开始创建 OfdConverter...')
    const conv = new OfdConverter()
    console.log('OfdConverter 创建成功，开始加载文件...')
    await conv.loadOfd(uploadedFile, (current, total, status) => {
      console.log(`加载进度: ${current}/${total} - ${status}`)
      progress.value = { current, total, status }
    })
    console.log('文件加载成功')
    ofdConverter.value = conv
    currentPage.value = 0
    emit('fileLoaded', uploadedFile, conv)
  } catch (error) {
    console.error('文件加载失败，详细错误:', error)
    const errorMsg = `文件加载失败: ${error instanceof Error ? error.message : '未知错误'}`
    console.error('错误堆栈:', error instanceof Error ? error.stack : '无堆栈')
    alert(errorMsg)
    emit('error', errorMsg)
  } finally {
    converting.value = false
    progress.value = { current: 0, total: 0, status: '' }
  }
}

const handleDrop = (e: DragEvent) => {
  e.preventDefault()
  const droppedFile = e.dataTransfer.files[0]
  if (droppedFile) {
    handleFileUpload(droppedFile)
  }
}

const handleDragOver = (e: DragEvent) => {
  e.preventDefault()
}

// 页面和缩放控制
const handlePageChange = (page: number) => {
  currentPage.value = page
}

const handleScaleChange = (newScale: number) => {
  scale.value = Math.max(0.5, Math.min(3, newScale))
}

// 转换处理
const handleConvert = async () => {
  if (!ofdConverter.value || !file.value) return

  converting.value = true

  try {
    if (targetFormat.value === 'pdf') {
      // 转 PDF
      const blob = await ofdConverter.value.convertToPdf(
        {
          pageSize: pdfPageSize.value,
          orientation: pdfOrientation.value,
          quality: imageQuality.value,
          compression: pdfCompression.value,
        },
        (current, total, status) => {
          progress.value = { current, total, status }
        }
      )
      saveAs(blob, `${file.value.name.replace('.ofd', '')}.pdf`)
      emit('convertComplete', blob, 'pdf')
    } else {
      // 转图片
      const blobs = await ofdConverter.value.convertToImage(
        {
          format: targetFormat.value,
          quality: imageQuality.value,
          scale: imageScale.value,
          pages: imagePages.value,
          background: '#ffffff',
          customPagesInput: imagePages.value === 'custom' ? customPages.value : undefined,
        },
        currentPage.value,
        (current, total, status) => {
          progress.value = { current, total, status }
        }
      )

      if (blobs.length === 1) {
        const ext = targetFormat.value === 'jpeg' ? 'jpg' : targetFormat.value
        saveAs(blobs[0], `${file.value.name.replace('.ofd', '')}.${ext}`)
        emit('convertComplete', blobs[0], targetFormat.value)
      } else {
        // 打包为 ZIP
        const ext = targetFormat.value === 'jpeg' ? 'jpg' : targetFormat.value
        const filenames = blobs.map((_, i) => `${file.value.name.replace('.ofd', '')}_page_${i + 1}.${ext}`)
        const zipBlob = await packBlobsToZip(blobs, filenames)
        saveAs(zipBlob, `${file.value.name.replace('.ofd', '')}_images.zip`)
        emit('convertComplete', blobs, targetFormat.value)
      }
    }
  } catch (error) {
    const errorMsg = `转换失败: ${error instanceof Error ? error.message : '未知错误'}`
    alert(errorMsg)
    emit('error', errorMsg)
  } finally {
    converting.value = false
    progress.value = { current: 0, total: 0, status: '' }
  }
}

const handleReset = () => {
  ofdConverter.value = null
  file.value = null
  currentPage.value = 0
  if (fileInputRef.value) {
    fileInputRef.value.value = ''
  }
}
</script>
