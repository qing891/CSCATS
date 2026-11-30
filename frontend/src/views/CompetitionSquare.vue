<template>
  <main class="square">
    <header class="page-head">
      <div class="page-head__text">
        <p class="eyebrow">竞赛目录 · 全国普通高校大学生竞赛</p>
        <h1>竞赛广场</h1>
        <p class="sub">按学科、级别与报名状态筛选，找到下一场值得投入的比赛。</p>
      </div>
      <div class="head-stat">
        <span class="num">{{ total }}</span>
        <span>场赛事</span>
      </div>
    </header>

    <section class="filters">
      <div class="filters__row">
        <el-input
          v-model="filters.keyword"
          class="search"
          size="large"
          placeholder="搜索竞赛名称、简称或主办方"
          clearable
          @keyup.enter="search"
        >
          <template #prefix>
            <Search :size="16" />
          </template>
        </el-input>

        <el-select v-model="filters.categoryId" class="select" size="large" placeholder="学科类别" clearable>
          <el-option v-for="item in categoryOptions" :key="item.id" :label="item.name" :value="item.id" />
        </el-select>
        <el-select v-model="filters.levelId" class="select" size="large" placeholder="竞赛级别" clearable>
          <el-option v-for="item in levelOptions" :key="item.id" :label="item.name" :value="item.id" />
        </el-select>
        <el-select v-model="filters.majorId" class="select" size="large" placeholder="适合专业" clearable>
          <el-option v-for="item in majorOptions" :key="item.id" :label="item.name" :value="item.id" />
        </el-select>
      </div>

      <div class="filters__row filters__row--sub">
        <el-select v-model="filters.signupStatus" class="select select--status" size="large" placeholder="报名状态" clearable>
          <el-option v-for="item in statusOptions" :key="item.value" :label="item.label" :value="item.value" />
        </el-select>

        <el-radio-group v-model="filters.sort" size="small" @change="search">
          <el-radio-button label="latest">最新</el-radio-button>
          <el-radio-button label="deadline">报名截止</el-radio-button>
          <el-radio-button label="hot">热度</el-radio-button>
        </el-radio-group>

        <div class="spacer" />

        <el-button text size="large" @click="reset">
          <RotateCcw :size="15" />
          <span class="btn-text">重置</span>
        </el-button>
        <el-button type="primary" size="large" @click="search">
          <Search :size="15" />
          <span class="btn-text">查询</span>
        </el-button>
      </div>
    </section>

    <section v-if="loading" class="grid" aria-busy="true">
      <div v-for="n in 6" :key="n" class="skeleton" />
    </section>

    <section v-else-if="records.length" class="grid">
      <article
        v-for="(item, index) in records"
        :key="item.id"
        class="comp-card"
        role="button"
        tabindex="0"
        @click="openDetail(item.id)"
        @keyup.enter="openDetail(item.id)"
      >
        <div class="comp-card__top">
          <div class="chips">
            <span class="chip chip--category">{{ item.categoryName || '未分类' }}</span>
            <span v-if="item.levelName" class="chip chip--level">{{ item.levelName }}</span>
          </div>
          <span class="index num">{{ serial(index) }}</span>
        </div>

        <h2>{{ item.name }}</h2>
        <p class="organizer">{{ item.organizer || '主办方待补充' }}</p>

        <div v-if="item.majorNames && item.majorNames.length" class="majors">
          <span v-for="major in item.majorNames" :key="major">{{ major }}</span>
        </div>

        <p v-if="item.remark" class="remark">{{ item.remark }}</p>

        <div class="comp-card__foot">
          <span class="status" :class="statusClass(item.signupStatus)">{{ item.signupStatusLabel }}</span>
          <span class="deadline">
            <CalendarDays :size="14" />
            {{ item.signupEnd ? formatDate(item.signupEnd) + ' 截止' : '报名时间待公布' }}
          </span>
          <ArrowRight class="arrow" :size="16" />
        </div>

        <div class="metrics">
          <span><Heart :size="13" /><span class="num">{{ item.favoriteCount }}</span> 收藏</span>
          <span><Users :size="13" /><span class="num">{{ item.teamCount }}</span> 支队伍</span>
        </div>
      </article>
    </section>

    <section v-else class="empty">
      <Trophy :size="36" />
      <h3>没有找到符合条件的竞赛</h3>
      <p>试着放宽筛选条件，或清空关键词重新查找。</p>
      <el-button @click="reset">清空筛选</el-button>
    </section>

    <div v-if="!loading && total > filters.size" class="pager">
      <el-pagination
        background
        layout="total, prev, pager, next"
        :total="total"
        :page-size="filters.size"
        :current-page="filters.page"
        @current-change="handlePage"
      />
    </div>
  </main>
</template>

<script setup>
import { computed, onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import {
  ArrowRight,
  CalendarDays,
  Heart,
  RotateCcw,
  Search,
  Trophy,
  Users
} from 'lucide-vue-next'
import { listCompetitions } from '@/api/competitions'
import { getTags } from '@/api/tags'

const router = useRouter()

const loading = ref(true)
const records = ref([])
const total = ref(0)
const tags = ref([])

const filters = reactive({
  keyword: '',
  categoryId: '',
  levelId: '',
  majorId: '',
  signupStatus: '',
  sort: 'latest',
  page: 1,
  size: 12
})

const statusOptions = [
  { value: 'PENDING', label: '待公布' },
  { value: 'NOT_STARTED', label: '未开始' },
  { value: 'OPEN', label: '报名中' },
  { value: 'CLOSING_SOON', label: '即将截止' },
  { value: 'CLOSED', label: '已截止' }
]

const categoryOptions = computed(() => tags.value.filter((item) => item.type === 'CATEGORY'))
const levelOptions = computed(() => tags.value.filter((item) => item.type === 'LEVEL'))
const majorOptions = computed(() => tags.value.filter((item) => item.type === 'SUIT_MAJOR'))

const buildParams = () => {
  const params = { page: filters.page, size: filters.size, sort: filters.sort }
  const keyword = filters.keyword.trim()
  if (keyword) {
    params.keyword = keyword
  }
  if (filters.categoryId) {
    params.categoryId = filters.categoryId
  }
  if (filters.levelId) {
    params.levelId = filters.levelId
  }
  if (filters.majorId) {
    params.majorId = filters.majorId
  }
  if (filters.signupStatus) {
    params.signupStatus = filters.signupStatus
  }
  return params
}

const fetchList = async () => {
  loading.value = true
  try {
    const data = await listCompetitions(buildParams())
    records.value = data.records || []
    total.value = data.total || 0
  } finally {
    loading.value = false
  }
}

const search = () => {
  filters.page = 1
  fetchList()
}

const reset = () => {
  filters.keyword = ''
  filters.categoryId = ''
  filters.levelId = ''
  filters.majorId = ''
  filters.signupStatus = ''
  filters.sort = 'latest'
  filters.page = 1
  fetchList()
}

const handlePage = (page) => {
  filters.page = page
  fetchList()
}

const openDetail = (id) => {
  router.push(`/competitions/${id}`)
}

const serial = (index) => String((filters.page - 1) * filters.size + index + 1).padStart(2, '0')

const formatDate = (value) => (value ? value.slice(0, 10) : '待公布')

const statusClass = (status) => ({
  'status--open': status === 'OPEN',
  'status--soon': status === 'CLOSING_SOON',
  'status--pending': status === 'PENDING' || status === 'NOT_STARTED',
  'status--closed': status === 'CLOSED'
})

onMounted(async () => {
  try {
    tags.value = (await getTags()) || []
  } catch (e) {
    tags.value = []
  }
  fetchList()
})
</script>

<style scoped>
.square {
  max-width: var(--container-max);
  margin: 0 auto;
  padding: var(--space-8) var(--space-6) var(--space-12);
}

.page-head {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: var(--space-6);
  padding-bottom: var(--space-6);
  border-bottom: 1px solid var(--color-border);
}

.eyebrow {
  margin: 0;
  font-size: var(--text-xs);
  letter-spacing: 0.16em;
  color: var(--color-text-secondary);
}

.page-head h1 {
  margin: var(--space-2) 0 0;
  font-size: var(--text-3xl);
  line-height: var(--leading-3xl);
}

.sub {
  margin: var(--space-2) 0 0;
  color: var(--color-text-secondary);
  max-width: 560px;
}

.head-stat {
  display: flex;
  align-items: baseline;
  gap: var(--space-1);
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  white-space: nowrap;
}

.head-stat .num {
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
  font-weight: var(--weight-strong);
  color: var(--color-text);
}

.filters {
  margin-top: var(--space-6);
  padding: var(--space-4) var(--space-5);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-lg);
  display: flex;
  flex-direction: column;
  gap: var(--space-3);
}

.filters__row {
  display: flex;
  align-items: center;
  gap: var(--space-3);
  flex-wrap: wrap;
}

.filters__row--sub {
  padding-top: var(--space-3);
  border-top: 1px solid var(--color-border);
}

.search {
  flex: 1 1 280px;
  max-width: 380px;
}

.select {
  width: 136px;
}

.select--status {
  width: 140px;
}

.spacer {
  flex: 1;
}

.btn-text {
  margin-left: var(--space-1);
}

.grid {
  margin-top: var(--space-6);
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: var(--space-4);
}

.comp-card {
  display: flex;
  flex-direction: column;
  gap: var(--space-3);
  min-height: 248px;
  padding: var(--space-5);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  cursor: pointer;
  outline: none;
  transition: transform var(--dur-base) var(--ease-out),
    border-color var(--dur-base) var(--ease-out),
    box-shadow var(--dur-base) var(--ease-out);
}

.comp-card:hover {
  transform: translateY(-2px);
  border-color: var(--c-primary-300);
  box-shadow: var(--shadow-sm);
}

.comp-card:focus-visible {
  box-shadow: var(--ring-focus);
  border-color: var(--color-primary);
}

.comp-card__top {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: var(--space-3);
}

.chips {
  display: flex;
  flex-wrap: wrap;
  gap: var(--space-2);
}

.chip {
  display: inline-flex;
  align-items: center;
  padding: 2px 8px;
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  line-height: var(--leading-xs);
}

.chip--category {
  background: var(--color-primary-soft);
  color: var(--color-primary);
}

.chip--level {
  background: var(--color-bg-muted);
  color: var(--color-text-secondary);
}

.index {
  color: var(--color-text-disabled);
  font-size: var(--text-sm);
  letter-spacing: 0.08em;
}

.comp-card h2 {
  margin: 0;
  font-size: var(--text-md);
  line-height: var(--leading-md);
  min-height: calc(var(--leading-md) * 2);
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.organizer {
  margin: 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

.majors {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
}

.majors span {
  padding: 0 6px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-xs);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  line-height: var(--leading-xs);
}

.remark {
  margin: 0;
  color: var(--color-text-disabled);
  font-size: var(--text-xs);
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.comp-card__foot {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  margin-top: auto;
  padding-top: var(--space-3);
  border-top: 1px solid var(--color-border);
}

.status {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  padding: 2px 8px;
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  line-height: var(--leading-xs);
  white-space: nowrap;
}

.status::before {
  content: '';
  width: 6px;
  height: 6px;
  border-radius: 50%;
  background: currentColor;
}

.status--open {
  color: var(--color-primary);
  background: var(--color-primary-soft);
}

.status--soon {
  color: var(--color-warning);
  background: var(--color-warning-soft);
}

.status--pending {
  color: var(--color-info);
  background: var(--color-info-soft);
}

.status--closed {
  color: var(--color-text-disabled);
  background: var(--color-bg-muted);
}

.deadline {
  display: flex;
  align-items: center;
  gap: 4px;
  margin-left: auto;
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  white-space: nowrap;
}

.arrow {
  color: var(--color-text-disabled);
  transition: transform var(--dur-fast) var(--ease-out),
    color var(--dur-fast) var(--ease-out);
}

.comp-card:hover .arrow {
  color: var(--color-primary);
  transform: translateX(2px);
}

.metrics {
  display: flex;
  gap: var(--space-4);
  color: var(--color-text-disabled);
  font-size: var(--text-xs);
}

.metrics span {
  display: inline-flex;
  align-items: center;
  gap: 4px;
}

.skeleton {
  min-height: 248px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  background: linear-gradient(
    90deg,
    var(--color-bg-muted) 25%,
    var(--color-bg-page) 37%,
    var(--color-bg-muted) 63%
  );
  background-size: 400% 100%;
  animation: shimmer 1.4s ease infinite;
}

@keyframes shimmer {
  0% {
    background-position: 100% 50%;
  }
  100% {
    background-position: 0 50%;
  }
}

.empty {
  margin-top: var(--space-6);
  padding: var(--space-16) var(--space-6);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--space-3);
  background: var(--color-bg-surface);
  border: 1px dashed var(--color-border-strong);
  border-radius: var(--radius-md);
  color: var(--color-text-secondary);
  text-align: center;
}

.empty h3 {
  margin: 0;
  font-size: var(--text-lg);
  line-height: var(--leading-lg);
}

.empty p {
  margin: 0;
  font-size: var(--text-sm);
}

.pager {
  margin-top: var(--space-8);
  display: flex;
  justify-content: center;
}

@media (max-width: 1365px) {
  .grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}
</style>
