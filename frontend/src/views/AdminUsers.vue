<template>
  <div class="admin-users" :aria-busy="loading">
    <header class="page-head">
      <div>
        <p class="kicker">ADMIN / USERS</p>
        <h1>用户管理</h1>
      </div>
    </header>

    <section class="toolbar">
      <label class="search">
        <Search :size="16" />
        <input
          v-model="query.keyword"
          type="text"
          placeholder="搜索姓名 / 账号 / 手机号 / 专业"
          aria-label="搜索用户"
          @keyup.enter="reload"
        />
        <button v-if="query.keyword" type="button" class="clear" aria-label="清空搜索" @click="clearKeyword">
          <X :size="14" />
        </button>
      </label>

      <div class="seg" role="group" aria-label="角色筛选">
        <button
          v-for="item in roleOptions"
          :key="String(item.value)"
          type="button"
          :class="{ 'is-active': query.role === item.value }"
          @click="setRole(item.value)"
        >
          {{ item.label }}
        </button>
      </div>

      <div class="seg" role="group" aria-label="状态筛选">
        <button
          v-for="item in statusOptions"
          :key="String(item.value)"
          type="button"
          :class="{ 'is-active': query.status === item.value }"
          @click="setStatus(item.value)"
        >
          {{ item.label }}
        </button>
      </div>

      <span class="total">共 {{ total }} 位用户</span>
    </section>

    <section class="table-wrap">
      <div class="row row--head">
        <span>用户</span>
        <span>手机号</span>
        <span>专业 / 年级</span>
        <span>角色</span>
        <span>状态</span>
        <span class="ops-head">操作</span>
      </div>

      <div v-if="loading" class="empty">正在读取用户…</div>

      <div v-else-if="!records.length" class="empty">
        <User :size="22" />
        <strong>没有匹配的用户</strong>
        <span>调整筛选条件后再试。</span>
      </div>

      <template v-else>
        <div v-for="item in records" :key="item.id" class="row">
          <div class="cell-name">
            <span class="name">
              {{ item.realName || item.username }}
              <span v-if="item.id === currentId" class="self">当前账号</span>
            </span>
            <span class="meta">@{{ item.username }}</span>
          </div>
          <span class="mono">{{ item.phone || '—' }}</span>
          <span class="major">{{ item.major || '—' }}<template v-if="item.grade"> · {{ item.grade }}</template></span>
          <span class="role-pill">{{ item.roleLabel }}</span>
          <span class="pill" :class="item.status === 1 ? 'pill--on' : 'pill--off'">
            <i></i>{{ item.statusLabel }}
          </span>
          <div class="ops">
            <button
              type="button"
              class="link"
              :disabled="item.id === currentId"
              @click="toggleRole(item)"
            >
              {{ item.role === 'ADMIN' ? '设为学生' : '设为管理员' }}
            </button>
            <button
              type="button"
              class="link"
              :class="{ 'link--danger': item.status === 1 }"
              :disabled="item.id === currentId"
              @click="toggleStatus(item)"
            >
              {{ item.status === 1 ? '禁用' : '启用' }}
            </button>
          </div>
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
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Search, User, X } from 'lucide-vue-next'
import { listAdminUsers, updateUserRole, updateUserStatus } from '@/api/adminUsers'
import { getMe } from '@/api/auth'

const roleOptions = [
  { label: '全部', value: null },
  { label: '学生', value: 'STUDENT' },
  { label: '管理员', value: 'ADMIN' }
]

const statusOptions = [
  { label: '全部', value: null },
  { label: '正常', value: 1 },
  { label: '已禁用', value: 0 }
]

const loading = ref(true)
const records = ref([])
const total = ref(0)
const currentId = ref(null)

const query = reactive({
  keyword: '',
  role: null,
  status: null,
  page: 1,
  size: 10
})

const load = async () => {
  loading.value = true
  try {
    const data = await listAdminUsers({ ...query })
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

const setRole = (value) => {
  query.role = value
  reload()
}

const setStatus = (value) => {
  query.status = value
  reload()
}

const clearKeyword = () => {
  query.keyword = ''
  reload()
}

const toggleStatus = async (item) => {
  const disable = item.status === 1
  if (disable) {
    try {
      await ElMessageBox.confirm(
        `确认禁用「${item.realName || item.username}」？禁用后该账号将无法登录。`,
        '禁用用户',
        { type: 'warning', confirmButtonText: '确认禁用' }
      )
    } catch (e) {
      return
    }
  }
  await updateUserStatus(item.id, disable ? 0 : 1)
  ElMessage.success(disable ? '已禁用' : '已启用')
  await load()
}

const toggleRole = async (item) => {
  const nextRole = item.role === 'ADMIN' ? 'STUDENT' : 'ADMIN'
  try {
    await ElMessageBox.confirm(
      `确认将「${item.realName || item.username}」设为${nextRole === 'ADMIN' ? '管理员' : '学生'}？`,
      '调整角色',
      { type: 'warning' }
    )
  } catch (e) {
    return
  }
  await updateUserRole(item.id, nextRole)
  ElMessage.success('角色已调整')
  await load()
}

onMounted(async () => {
  const me = await getMe()
  currentId.value = me ? me.id : null
  await load()
})
</script>

<style scoped>
.admin-users {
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
  grid-template-columns: minmax(0, 1.6fr) 130px minmax(0, 1fr) 72px 84px 140px;
  align-items: center;
  gap: var(--space-3);
  padding: var(--space-3) var(--space-2);
  border-bottom: 1px solid var(--color-border);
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
}

.cell-name {
  display: flex;
  flex-direction: column;
  gap: 2px;
  min-width: 0;
}

.name {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  font-weight: var(--weight-medium);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.self {
  padding: 0 6px;
  border: 1px solid var(--c-primary-300);
  border-radius: var(--radius-full);
  color: var(--color-primary);
  font-size: 10px;
  font-weight: 400;
}

.meta {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.mono,
.major {
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.mono {
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.role-pill {
  justify-self: start;
  padding: 1px 8px;
  border-radius: var(--radius-xs);
  background: var(--color-bg-muted);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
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

.ops {
  display: flex;
  gap: var(--space-3);
  justify-content: flex-end;
}

.link {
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

.link--danger {
  color: var(--c-danger);
}

.link:disabled {
  color: var(--color-text-disabled);
  cursor: default;
  text-decoration: none;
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

@media (max-width: 900px) {
  .row {
    grid-template-columns: minmax(0, 1.6fr) 120px 84px 130px;
  }

  .major,
  .role-pill {
    display: none;
  }
}
</style>
