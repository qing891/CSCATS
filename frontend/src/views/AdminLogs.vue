<template>
  <div class="admin-logs" :aria-busy="loading">
    <header class="page-head">
      <div>
        <p class="kicker">ADMIN / LOGS</p>
        <h1>操作日志</h1>
      </div>
    </header>

    <section class="toolbar">
      <label class="search">
        <Search :size="16" />
        <input
          v-model="query.keyword"
          type="text"
          placeholder="搜索操作人 / 模块 / 动作 / IP"
          aria-label="搜索操作日志"
          @keyup.enter="reload"
        />
        <button v-if="query.keyword" type="button" class="clear" aria-label="清空搜索" @click="clearKeyword">
          <X :size="14" />
        </button>
      </label>

      <div class="seg" role="group" aria-label="模块筛选">
        <button
          v-for="item in moduleOptions"
          :key="String(item.value)"
          type="button"
          :class="{ 'is-active': query.module === item.value }"
          @click="setModule(item.value)"
        >
          {{ item.label }}
        </button>
      </div>

      <div class="seg" role="group" aria-label="结果筛选">
        <button
          v-for="item in resultOptions"
          :key="String(item.value)"
          type="button"
          :class="{ 'is-active': query.result === item.value }"
          @click="setResult(item.value)"
        >
          {{ item.label }}
        </button>
      </div>

      <span class="total">共 {{ total }} 条记录</span>
    </section>

    <section class="table-wrap">
      <div class="row row--head">
        <span>时间</span>
        <span>操作人</span>
        <span>模块 · 动作</span>
        <span>IP</span>
        <span>结果</span>
        <span class="ops-head">耗时</span>
        <span class="ops-head">详情</span>
      </div>

      <div v-if="loading" class="empty">正在读取操作日志…</div>

      <div v-else-if="!records.length" class="empty">
        <ScrollText :size="22" />
        <strong>暂无操作记录</strong>
        <span>执行管理操作后会在这里留下日志。</span>
      </div>

      <template v-else>
        <div v-for="item in records" :key="item.id" class="row" @click="openDetail(item)">
          <span class="mono">{{ formatTime(item.createdAt) }}</span>
          <div class="cell-user">
            <span class="name">{{ item.username || '—' }}</span>
            <span class="role">{{ item.roleLabel }}</span>
          </div>
          <span class="module-action">
            <em>{{ item.module }}</em>
            <i>·</i>
            {{ item.action }}
          </span>
          <span class="mono">{{ item.ip || '—' }}</span>
          <span class="pill" :class="item.result === 1 ? 'pill--on' : 'pill--off'">
            <i></i>{{ item.resultLabel }}
          </span>
          <span class="mono cost">{{ item.costMs ?? '—' }} ms</span>
          <button type="button" class="link" @click.stop="openDetail(item)">详情</button>
        </div>
      </template>
    </section>

    <div v-if="total > query.size" class="pager">
      <el-pagination
        v-model:current-page="query.page"
        layout="prev, pager, next"
        :page-size="query.size"
        :total="total"
        background
        @current-change="load"
      />
    </div>

    <el-drawer v-model="drawerOpen" title="日志详情" size="420px">
      <div v-if="active" class="detail">
        <div class="detail-grid">
          <span class="label">操作人</span>
          <span>{{ active.username || '—' }}（{{ active.roleLabel }}）</span>
          <span class="label">模块</span>
          <span>{{ active.module }}</span>
          <span class="label">动作</span>
          <span>{{ active.action }}</span>
          <span class="label">结果</span>
          <span class="pill" :class="active.result === 1 ? 'pill--on' : 'pill--off'">
            <i></i>{{ active.resultLabel }}
          </span>
          <span class="label">耗时</span>
          <span>{{ active.costMs ?? '—' }} ms</span>
          <span class="label">时间</span>
          <span>{{ formatTime(active.createdAt) }}</span>
          <span class="label">IP</span>
          <span class="mono">{{ active.ip || '—' }}</span>
          <span class="label">方法</span>
          <span class="mono method">{{ active.method || '—' }}</span>
        </div>

        <div class="detail-block">
          <p class="detail-title">请求参数</p>
          <pre class="code">{{ prettyParams(active.params) }}</pre>
        </div>

        <div v-if="active.result !== 1" class="detail-block">
          <p class="detail-title">错误信息</p>
          <pre class="code code--danger">{{ active.errorMsg || '—' }}</pre>
        </div>
      </div>
    </el-drawer>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { Search, ScrollText, X } from 'lucide-vue-next'
import { listAdminLogs } from '@/api/adminLogs'

const moduleOptions = [
  { label: '全部', value: null },
  { label: '竞赛', value: '竞赛' },
  { label: '标签', value: '标签' },
  { label: '队伍', value: '队伍' },
  { label: '用户', value: '用户' },
  { label: '公告', value: '公告' },
  { label: '个人档案', value: '个人档案' }
]

const resultOptions = [
  { label: '全部', value: null },
  { label: '成功', value: 1 },
  { label: '失败', value: 0 }
]

const loading = ref(true)
const records = ref([])
const total = ref(0)
const drawerOpen = ref(false)
const active = ref(null)

const query = reactive({
  keyword: '',
  module: null,
  result: null,
  page: 1,
  size: 10
})

const load = async () => {
  loading.value = true
  try {
    const data = await listAdminLogs({ ...query })
    records.value = data.records || []
    total.value = data.total || 0
  } finally {
    loading.value = false
  }
}

const reload = () => {
  query.page = 1
  load()
}

const setModule = (value) => {
  query.module = value
  reload()
}

const setResult = (value) => {
  query.result = value
  reload()
}

const clearKeyword = () => {
  query.keyword = ''
  reload()
}

const openDetail = (item) => {
  active.value = item
  drawerOpen.value = true
}

const formatTime = (value) => (value ? String(value).slice(0, 19).replace('T', ' ') : '—')

const prettyParams = (params) => {
  if (!params) return '无'
  try {
    return JSON.stringify(JSON.parse(params), null, 2)
  } catch (e) {
    return params
  }
}

onMounted(load)
</script>

<style scoped>
.admin-logs {
  display: flex;
  flex-direction: column;
  gap: var(--space-4);
  color: var(--color-text);
}

.page-head {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: var(--space-6);
  padding-bottom: var(--space-4);
  border-bottom: 1px solid var(--color-text);
}

.kicker {
  margin: 0;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: 0.08em;
}

.page-head h1 {
  margin: var(--space-1) 0 0;
  font-family: var(--font-serif);
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
  font-weight: var(--weight-strong);
}

.toolbar {
  display: flex;
  align-items: center;
  gap: var(--space-3);
  flex-wrap: wrap;
}

.search {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  flex: 0 1 320px;
  min-width: 220px;
  height: 34px;
  padding: 0 var(--space-3);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
  background: var(--color-bg-surface);
  transition: border-color var(--dur-fast) var(--ease-out),
    box-shadow var(--dur-fast) var(--ease-out);
}

.search:focus-within {
  border-color: var(--color-primary);
  box-shadow: var(--ring-focus);
}

.search > svg {
  flex: 0 0 auto;
  color: var(--color-text-secondary);
}

.search input {
  width: 100%;
  border: 0;
  outline: none;
  background: transparent;
  color: var(--color-text);
  font-family: inherit;
  font-size: var(--text-sm);
}

.clear {
  display: grid;
  place-items: center;
  width: 20px;
  height: 20px;
  border: 0;
  border-radius: var(--radius-full);
  background: var(--color-bg-muted);
  color: var(--color-text-secondary);
  cursor: pointer;
}

.seg {
  display: inline-flex;
  padding: 3px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-full);
  background: var(--color-bg-surface);
}

.seg button {
  padding: 4px var(--space-3);
  border: 0;
  border-radius: var(--radius-full);
  background: transparent;
  color: var(--color-text-secondary);
  font-family: inherit;
  font-size: var(--text-xs);
  cursor: pointer;
  transition: background var(--dur-fast) var(--ease-out),
    color var(--dur-fast) var(--ease-out);
}

.seg button:hover {
  color: var(--color-text);
}

.seg button.is-active {
  background: var(--color-primary-soft);
  color: var(--color-primary);
}

.seg button:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 2px;
}

.total {
  margin-left: auto;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.table-wrap {
  border-top: 1px solid var(--color-border);
}

.row {
  display: grid;
  grid-template-columns: 150px minmax(0, 1fr) minmax(0, 1.2fr) 120px 80px 72px 48px;
  align-items: center;
  gap: var(--space-3);
  padding: var(--space-3) var(--space-2);
  border-bottom: 1px solid var(--color-border);
  cursor: pointer;
  transition: background var(--dur-fast) var(--ease-out);
}

.row:not(.row--head):hover {
  background: var(--color-bg-surface);
}

.row--head {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  letter-spacing: 0.06em;
  border-bottom-color: var(--color-text);
  cursor: default;
}

.cell-user {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  min-width: 0;
}

.name {
  font-weight: var(--weight-medium);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.role {
  padding: 0 6px;
  border-radius: var(--radius-xs);
  background: var(--color-bg-muted);
  color: var(--color-text-secondary);
  font-size: 10px;
  white-space: nowrap;
}

.module-action {
  color: var(--color-text);
  font-size: var(--text-sm);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.module-action em {
  font-style: normal;
  font-weight: var(--weight-medium);
}

.module-action i {
  margin: 0 6px;
  color: var(--color-text-secondary);
  font-style: normal;
}

.mono {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.cost {
  justify-self: start;
}

.pill {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  justify-self: start;
  padding: 2px 8px;
  border: 1px solid;
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  white-space: nowrap;
}

.pill i {
  width: 5px;
  height: 5px;
  border-radius: 50%;
  background: currentColor;
}

.pill--on {
  border-color: var(--c-primary-300);
  color: var(--color-primary);
}

.pill--off {
  border-color: var(--c-danger);
  color: var(--c-danger);
}

.link {
  justify-self: end;
  padding: 0;
  border: 0;
  background: none;
  color: var(--color-primary);
  font-family: inherit;
  font-size: var(--text-xs);
  cursor: pointer;
}

.link:hover {
  text-decoration: underline;
}

.empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--space-1);
  padding: var(--space-10) var(--space-4);
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  text-align: center;
}

.empty strong {
  color: var(--color-text);
  font-weight: var(--weight-medium);
}

.pager {
  display: flex;
  justify-content: flex-end;
}

.detail {
  display: flex;
  flex-direction: column;
  gap: var(--space-5);
  color: var(--color-text);
}

.detail-grid {
  display: grid;
  grid-template-columns: 72px minmax(0, 1fr);
  align-items: center;
  gap: var(--space-3) var(--space-3);
  font-size: var(--text-sm);
}

.detail-grid .label {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.method {
  word-break: break-all;
  white-space: normal;
}

.detail-block {
  display: flex;
  flex-direction: column;
  gap: var(--space-2);
}

.detail-title {
  margin: 0;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: 0.06em;
}

.code {
  margin: 0;
  padding: var(--space-3);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
  background: var(--color-bg-muted);
  color: var(--color-text);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  line-height: 1.6;
  white-space: pre-wrap;
  word-break: break-all;
  max-height: 320px;
  overflow: auto;
}

.code--danger {
  border-color: var(--c-danger);
  color: var(--c-danger);
}

@media (max-width: 960px) {
  .row {
    grid-template-columns: 140px minmax(0, 1fr) minmax(0, 1fr) 80px 48px;
  }

  .row > .mono:nth-child(4),
  .cost {
    display: none;
  }
}
</style>
