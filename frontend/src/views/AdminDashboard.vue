<template>
  <div class="dashboard" :aria-busy="loading">
    <header class="dash-head">
      <div class="dash-head__copy">
        <p class="dash-kicker">PLATFORM OVERVIEW / {{ year }}</p>
        <h1>赛季概览</h1>
        <p class="dash-sub">
          {{ loading ? '正在读取统计…' : summaryText }}
        </p>
      </div>

      <div class="dash-alert">
        <TriangleAlert :size="18" />
        <div>
          <strong>{{ loading ? '正在读取统计' : alertTitle }}</strong>
          <span>{{ loading ? '请稍候' : alertHint }}</span>
        </div>
        <router-link to="/admin/competitions">查看 →</router-link>
      </div>
    </header>

    <section class="kpi-band">
      <article v-for="item in kpis" :key="item.label" class="kpi">
        <p class="kpi__label">{{ item.label }}</p>
        <p class="kpi__value">{{ loading ? '—' : item.value }}</p>
        <p class="kpi__delta" :class="{ 'is-warning': item.warning }">{{ item.hint }}</p>
        <svg class="kpi__spark" :class="{ 'is-warning': item.warning }" viewBox="0 0 80 18" preserveAspectRatio="none" aria-hidden="true">
          <polyline :points="sparkPoints(item.trend)" fill="none" stroke="currentColor" stroke-width="1.5" />
        </svg>
      </article>
    </section>

    <section class="dash-grid">
      <article class="dash-panel">
        <div class="panel-head">
          <h2>报名预警</h2>
          <div class="panel-filters">
            <button
              v-for="item in filters"
              :key="item.value"
              type="button"
              :class="{ 'is-active': filter === item.value }"
              @click="filter = item.value"
            >
              {{ item.label }}
            </button>
          </div>
        </div>

        <div v-if="loading" class="empty-state">
          <strong>正在读取统计…</strong>
        </div>
        <div v-else-if="filteredWarnings.length" class="warning-table">
          <div class="warning-row warning-row--head">
            <span>竞赛</span>
            <span>截止</span>
            <span>状态</span>
            <span></span>
          </div>
          <div v-for="item in filteredWarnings" :key="item.id" class="warning-row">
            <span class="warning-name">{{ item.name }}</span>
            <span class="warning-date">{{ deadlineLabel(item.daysLeft) }}</span>
            <span class="pill" :class="item.daysLeft === 0 ? 'pill--danger' : 'pill--warning'">
              <i></i>{{ item.daysLeft === 0 ? '今天截止' : '即将截止' }}
            </span>
            <router-link
              :to="{ path: '/admin/competitions', query: { keyword: item.name } }"
              class="warning-action"
            >
              查看
            </router-link>
          </div>
        </div>
        <div v-else class="empty-state">
          <TriangleAlert :size="24" />
          <strong>暂无报名预警</strong>
          <span>{{ emptyWarningText }}</span>
          <router-link v-if="data.missingSignupCount > 0" to="/admin/competitions" class="empty-btn">
            去完善竞赛
          </router-link>
        </div>
      </article>

      <article class="dash-panel">
        <div class="panel-head">
          <h2>类别分布</h2>
          <span class="panel-total">{{ formatNumber(data.competitionCount) }} 场</span>
        </div>

        <div v-if="loading" class="empty-state empty-state--compact">正在读取统计…</div>
        <div v-else-if="categories.length" class="category-bars">
          <div v-for="item in categories" :key="item.name" class="category-row">
            <span>{{ item.name }}</span>
            <span class="category-track">
              <span class="category-fill" :style="{ width: categoryWidth(item.count) }"></span>
            </span>
            <em>{{ item.count }}</em>
          </div>
        </div>
        <div v-else class="empty-state empty-state--compact">暂无分类数据</div>
      </article>
    </section>
  </div>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { TriangleAlert } from 'lucide-vue-next'
import { getAdminDashboard } from '@/api/adminDashboard'

const year = new Date().getFullYear()
const loading = ref(true)
const updatedAt = ref('')
const filter = ref('all')

const data = ref({
  userCount: 0,
  competitionCount: 0,
  onShelfCount: 0,
  teamCount: 0,
  recruitingTeamCount: 0,
  requestCount: 0,
  pendingRequestCount: 0,
  warningCount: 0,
  missingSignupCount: 0,
  weeklyNewUsers: 0,
  weeklyNewCompetitions: 0,
  weeklyNewTeams: 0,
  weeklyNewRequests: 0,
  userTrend: [],
  competitionTrend: [],
  teamTrend: [],
  requestTrend: [],
  categories: [],
  warnings: []
})

const filters = [
  { value: 'all', label: '全部' },
  { value: 'today', label: '今天' },
  { value: '3d', label: '3 天内' }
]

const formatNumber = (value) => Number(value || 0).toLocaleString('zh-CN')

const summaryText = computed(() => {
  const time = updatedAt.value ? `，数据更新于 ${updatedAt.value}` : ''
  return `当前 ${formatNumber(data.value.competitionCount)} 场竞赛、${formatNumber(data.value.teamCount)} 支队伍${time}。`
})

const kpis = computed(() => [
  {
    label: 'USERS',
    value: formatNumber(data.value.userCount),
    hint: data.value.weeklyNewUsers > 0
      ? `本周 +${formatNumber(data.value.weeklyNewUsers)}`
      : '本周无新增',
    trend: data.value.userTrend,
    warning: false
  },
  {
    label: 'COMPETITIONS',
    value: formatNumber(data.value.competitionCount),
    hint: `在架 ${formatNumber(data.value.onShelfCount)}`,
    trend: data.value.competitionTrend,
    warning: false
  },
  {
    label: 'TEAMS',
    value: formatNumber(data.value.teamCount),
    hint: data.value.recruitingTeamCount > 0
      ? `招募中 ${formatNumber(data.value.recruitingTeamCount)}`
      : '暂无招募',
    trend: data.value.teamTrend,
    warning: false
  },
  {
    label: 'PENDING',
    value: formatNumber(data.value.pendingRequestCount),
    hint: data.value.pendingRequestCount > 0 ? '待审申请' : '暂无待审',
    trend: data.value.requestTrend,
    warning: data.value.pendingRequestCount > 0
  }
])

const alertTitle = computed(() => {
  if (data.value.warningCount > 0) {
    return `${formatNumber(data.value.warningCount)} 场报名预警`
  }
  if (data.value.missingSignupCount > 0) {
    return `${formatNumber(data.value.missingSignupCount)} 场报名时间待补充`
  }
  return '暂无报名预警'
})

const alertHint = computed(() => {
  if (data.value.warningCount > 0) {
    return '按截止时间排序'
  }
  if (data.value.missingSignupCount > 0) {
    return '补充后才能生成报名预警'
  }
  return '报名时间已完善'
})

const categories = computed(() => data.value.categories || [])

const maxCategory = computed(() => {
  if (!categories.value.length) {
    return 0
  }
  return Math.max(...categories.value.map((item) => Number(item.count || 0)))
})

const categoryWidth = (count) => {
  if (!maxCategory.value) {
    return '0%'
  }
  return `${Math.round((Number(count || 0) / maxCategory.value) * 100)}%`
}

const filteredWarnings = computed(() => {
  const warnings = data.value.warnings || []
  if (filter.value === 'today') {
    return warnings.filter((item) => item.daysLeft === 0)
  }
  if (filter.value === '3d') {
    return warnings.filter((item) => item.daysLeft <= 3)
  }
  return warnings
})

const emptyWarningText = computed(() => {
  if (data.value.missingSignupCount > 0) {
    return `当前 ${formatNumber(data.value.missingSignupCount)} 场竞赛的报名时间待补充`
  }
  return '当前所有竞赛的报名时间已完善'
})

const deadlineLabel = (daysLeft) => (daysLeft === 0 ? '今天' : `${daysLeft} 天`)

const sparkPoints = (trend) => {
  const values = Array.isArray(trend) && trend.length ? trend : [0, 0, 0, 0, 0, 0, 0]
  const max = Math.max(...values, 1)
  const step = values.length > 1 ? 80 / (values.length - 1) : 80
  return values
    .map((value, index) => `${Math.round(index * step)},${18 - (Number(value || 0) / max) * 14}`)
    .join(' ')
}

const load = async () => {
  try {
    const result = await getAdminDashboard()
    if (result) {
      data.value = { ...data.value, ...result }
    }
  } finally {
    updatedAt.value = new Date().toLocaleTimeString('zh-CN', {
      hour: '2-digit',
      minute: '2-digit'
    })
    loading.value = false
  }
}

onMounted(load)
</script>

<style scoped>
.dashboard {
  display: flex;
  flex-direction: column;
  gap: var(--space-5);
  color: var(--color-text);
}

.dash-head {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: var(--space-6);
  padding-bottom: var(--space-4);
  border-bottom: 1px solid var(--color-text);
}

.dash-head__copy {
  min-width: 0;
}

.dash-kicker {
  margin: 0;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: 0.08em;
}

.dash-head h1 {
  margin: var(--space-1) 0 0;
  font-family: var(--font-serif);
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
  font-weight: var(--weight-strong);
}

.dash-sub {
  margin: var(--space-1) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

.dash-alert {
  display: flex;
  align-items: center;
  gap: var(--space-3);
  flex: 0 0 auto;
  padding: var(--space-2) var(--space-3);
  border: 1px solid var(--color-border);
  border-left: 3px solid var(--c-warning);
  border-radius: var(--radius-sm);
  background: var(--color-bg-surface);
}

.dash-alert > svg {
  flex: 0 0 auto;
  color: var(--c-warning);
}

.dash-alert strong {
  display: block;
  font-size: var(--text-sm);
  font-weight: var(--weight-medium);
}

.dash-alert span {
  display: block;
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.dash-alert a {
  margin-left: var(--space-2);
  color: var(--color-primary);
  font-size: var(--text-xs);
  text-decoration: none;
  white-space: nowrap;
}

.kpi-band {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  border-bottom: 1px solid var(--color-border);
}

.kpi {
  min-width: 0;
  padding: var(--space-3);
  border-right: 1px solid var(--color-border);
}

.kpi:last-child {
  border-right: 0;
}

.kpi__label {
  margin: 0;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: 0.06em;
}

.kpi__value {
  margin: var(--space-1) 0 0;
  font-size: var(--text-xl);
  line-height: var(--leading-xl);
  font-weight: var(--weight-strong);
  font-variant-numeric: tabular-nums;
}

.kpi__delta {
  margin: var(--space-1) 0 0;
  color: var(--color-primary);
  font-size: var(--text-xs);
}

.kpi__delta.is-warning {
  color: var(--c-warning);
}

.kpi__spark {
  display: block;
  width: 100%;
  height: 18px;
  margin-top: var(--space-2);
  color: var(--color-primary);
}

.kpi__spark.is-warning {
  color: var(--c-warning);
}

.dash-grid {
  display: grid;
  grid-template-columns: minmax(0, 1.5fr) minmax(0, 1fr);
  gap: var(--space-5);
}

.dash-panel {
  min-width: 0;
}

.panel-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-3);
  margin-bottom: var(--space-2);
}

.panel-head h2 {
  margin: 0;
  font-size: var(--text-md);
  line-height: var(--leading-md);
  font-weight: var(--weight-medium);
}

.panel-total {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.panel-filters {
  display: flex;
  gap: var(--space-1);
}

.panel-filters button {
  padding: 2px var(--space-2);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-full);
  background: transparent;
  color: var(--color-text-secondary);
  font-family: inherit;
  font-size: var(--text-xs);
  cursor: pointer;
}

.panel-filters button:hover {
  color: var(--color-text);
}

.panel-filters button.is-active {
  border-color: var(--color-primary);
  background: var(--color-primary-soft);
  color: var(--color-primary);
}

.panel-filters button:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 2px;
}

.warning-table {
  border-top: 1px solid var(--color-border);
}

.warning-row {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 52px 88px 36px;
  align-items: center;
  gap: var(--space-2);
  padding: var(--space-2) 0;
  border-bottom: 1px solid var(--color-border);
  font-size: var(--text-xs);
}

.warning-row--head {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.warning-name {
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.warning-date {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  text-align: right;
}

.pill {
  display: inline-flex;
  align-items: center;
  gap: var(--space-1);
  justify-self: start;
  padding: 1px var(--space-2);
  border: 1px solid;
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  font-weight: var(--weight-medium);
}

.pill i {
  width: 5px;
  height: 5px;
  border-radius: var(--radius-full);
  background: currentColor;
}

.pill--warning {
  border-color: var(--c-warning);
  color: var(--c-warning);
}

.pill--danger {
  border-color: var(--c-danger);
  color: var(--c-danger);
}

.warning-action {
  color: var(--color-primary);
  font-size: var(--text-xs);
  text-align: right;
  text-decoration: none;
}

.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--space-2);
  padding: var(--space-6) var(--space-4);
  text-align: center;
}

.empty-state > svg {
  color: var(--color-text-disabled);
}

.empty-state strong {
  font-size: var(--text-sm);
  font-weight: var(--weight-medium);
}

.empty-state span {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.empty-state--compact {
  padding: var(--space-4);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.empty-btn {
  display: inline-flex;
  align-items: center;
  height: 32px;
  margin-top: var(--space-1);
  padding: 0 var(--space-3);
  border: 1px solid var(--color-primary);
  border-radius: var(--radius-sm);
  color: var(--color-primary);
  font-size: var(--text-xs);
  text-decoration: none;
}

.empty-btn:hover {
  background: var(--color-primary-soft);
}

.category-bars {
  display: flex;
  flex-direction: column;
  gap: var(--space-2);
  padding-top: var(--space-1);
}

.category-row {
  display: grid;
  grid-template-columns: 72px minmax(0, 1fr) 32px;
  align-items: center;
  gap: var(--space-2);
  font-size: var(--text-xs);
}

.category-row em {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-style: normal;
  text-align: right;
}

.category-track {
  height: 6px;
  border-radius: var(--radius-full);
  background: var(--c-neutral-200);
  overflow: hidden;
}

.category-fill {
  display: block;
  height: 100%;
  border-radius: var(--radius-full);
  background: var(--color-primary);
  transition: width var(--dur-base) var(--ease-out);
}

@media (max-width: 1100px) {
  .dash-grid {
    grid-template-columns: 1fr;
  }

  .kpi-band {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }

  .kpi:nth-child(2) {
    border-right: 0;
  }
}

@media (max-width: 720px) {
  .dash-head {
    align-items: flex-start;
    flex-direction: column;
  }

  .kpi-band {
    grid-template-columns: 1fr;
  }

  .kpi {
    border-right: 0;
    border-bottom: 1px solid var(--color-border);
  }

  .kpi:last-child {
    border-bottom: 0;
  }

  .warning-row {
    grid-template-columns: minmax(0, 1fr) 48px 76px;
  }

  .warning-row > :last-child {
    display: none;
  }
}
</style>
