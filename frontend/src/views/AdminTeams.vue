<template>
  <div class="admin-teams" :aria-busy="loading">
    <header class="page-head">
      <div>
        <p class="kicker">ADMIN / TEAMS</p>
        <h1>队伍管理</h1>
      </div>
    </header>

    <section class="toolbar">
      <label class="search">
        <Search :size="16" />
        <input
          v-model="query.keyword"
          type="text"
          placeholder="搜索队伍名称 / 简介"
          aria-label="搜索队伍"
          @keyup.enter="reload"
        />
        <button v-if="query.keyword" type="button" class="clear" aria-label="清空搜索" @click="clearKeyword">
          <X :size="14" />
        </button>
      </label>

      <div class="seg" role="group" aria-label="队伍状态筛选">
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

      <span class="total">共 {{ total }} 支队伍</span>
    </section>

    <section class="table-wrap">
      <div class="row row--head">
        <span>队伍</span>
        <span>队长</span>
        <span>成员</span>
        <span>需求角色</span>
        <span>状态</span>
        <span class="ops-head">操作</span>
      </div>

      <div v-if="loading" class="empty">正在读取队伍…</div>

      <div v-else-if="!records.length" class="empty">
        <Users :size="22" />
        <strong>没有匹配的队伍</strong>
        <span>调整筛选条件后再试。</span>
      </div>

      <template v-else>
        <div v-for="item in records" :key="item.id" class="row">
          <div class="cell-name">
            <span class="name">{{ item.name }}</span>
            <span class="meta">{{ item.competitionName || '未关联竞赛' }}</span>
          </div>
          <span class="leader">{{ item.leaderName || '—' }}</span>
          <span class="num">{{ item.memberCount || 0 }}/{{ item.memberLimit || '—' }}</span>
          <span class="roles">{{ item.roleNames || '—' }}</span>
          <span class="pill" :class="statusClass(item.status)">
            <i></i>{{ item.statusLabel }}
          </span>
          <div class="ops">
            <button type="button" class="link" @click="openDetail(item)">查看</button>
            <button
              type="button"
              class="link link--danger"
              :disabled="item.status === 4 || item.status === 5"
              @click="dissolve(item)"
            >
              解散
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

    <el-drawer v-model="drawerVisible" title="队伍详情" size="480px">
      <div v-if="detail" class="drawer">
        <div class="drawer-head">
          <h2>{{ detail.name }}</h2>
          <span class="pill" :class="statusClass(detail.status)"><i></i>{{ detail.statusLabel }}</span>
        </div>
        <p class="drawer-comp">{{ detail.competitionName || '未关联竞赛' }}</p>
        <p class="drawer-intro">{{ detail.intro || '这支队伍还没有填写简介。' }}</p>

        <dl class="facts">
          <div><dt>队长</dt><dd>{{ detail.leaderName || '—' }}</dd></div>
          <div><dt>成员</dt><dd>{{ detail.memberCount }}/{{ detail.memberLimit }}</dd></div>
          <div><dt>招募截止</dt><dd>{{ formatDateTime(detail.recruitDeadline) }}</dd></div>
        </dl>

        <h3 class="drawer-sub">需求角色</h3>
        <div class="role-list">
          <span v-for="need in detail.roleNeeds" :key="need.roleTagId" class="role">
            {{ need.roleName }} × {{ need.needCount }}
          </span>
          <span v-if="!detail.roleNeeds || !detail.roleNeeds.length" class="muted">暂无需求角色</span>
        </div>

        <h3 class="drawer-sub">队伍成员</h3>
        <ul class="member-list">
          <li v-for="member in detail.members" :key="member.userId">
            <span class="member__avatar">{{ (member.realName || '?').slice(0, 1) }}</span>
            <span class="member__name">{{ member.realName || '—' }}</span>
            <span class="member__role">{{ member.role === 'LEADER' ? '队长' : '队员' }}</span>
          </li>
          <li v-if="!detail.members || !detail.members.length" class="muted">暂无成员</li>
        </ul>
      </div>
    </el-drawer>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Search, Users, X } from 'lucide-vue-next'
import { dissolveTeam, getAdminTeam, listAdminTeams } from '@/api/adminTeams'

const statusOptions = [
  { label: '全部', value: null },
  { label: '招募中', value: 1 },
  { label: '已满员', value: 2 },
  { label: '已关闭', value: 3 },
  { label: '已解散', value: 4 },
  { label: '已结束', value: 5 }
]

const loading = ref(true)
const records = ref([])
const total = ref(0)

const query = reactive({
  keyword: '',
  status: null,
  page: 1,
  size: 10
})

const drawerVisible = ref(false)
const detail = ref(null)

const statusClass = (status) => {
  if (status === 1) return 'pill--on'
  if (status === 2) return 'pill--full'
  if (status === 4 || status === 5) return 'pill--off'
  return 'pill--muted'
}

const formatDateTime = (value) => (value ? String(value).slice(0, 16).replace('T', ' ') : '未设置')

const load = async () => {
  loading.value = true
  try {
    const data = await listAdminTeams({ ...query })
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

const setStatus = (value) => {
  query.status = value
  reload()
}

const clearKeyword = () => {
  query.keyword = ''
  reload()
}

const openDetail = async (item) => {
  detail.value = await getAdminTeam(item.id)
  drawerVisible.value = true
}

const dissolve = async (item) => {
  try {
    await ElMessageBox.confirm(
      `确认解散队伍「${item.name}」？成员会收到通知，待处理申请将自动失效。`,
      '解散队伍',
      { type: 'warning', confirmButtonText: '确认解散' }
    )
  } catch (e) {
    return
  }
  await dissolveTeam(item.id)
  ElMessage.success('队伍已解散')
  if (detail.value && detail.value.id === item.id) {
    drawerVisible.value = false
  }
  await load()
}

onMounted(load)
</script>

<style scoped>
.admin-teams {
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
  grid-template-columns: minmax(0, 1.8fr) 100px 64px minmax(0, 1fr) 84px 100px;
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
  font-weight: var(--weight-medium);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.meta {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.leader,
.roles {
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.num {
  font-family: var(--font-mono);
  font-size: var(--text-sm);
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

.pill--full {
  border-color: var(--c-warning);
  color: var(--c-warning);
}

.pill--off {
  border-color: var(--color-border-strong);
  color: var(--color-text-secondary);
}

.pill--muted {
  border-color: var(--color-border-strong);
  color: var(--color-text-disabled);
}

.ops {
  display: flex;
  gap: var(--space-2);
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

.drawer {
  display: flex;
  flex-direction: column;
  gap: var(--space-3);
}

.drawer-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-3);
}

.drawer-head h2 {
  margin: 0;
  font-family: var(--font-serif);
  font-size: var(--text-lg);
}

.drawer-comp {
  margin: 0;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.drawer-intro {
  margin: 0;
  padding: var(--space-3);
  background: var(--color-bg-page);
  border-radius: var(--radius-sm);
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  line-height: 1.7;
}

.facts {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: var(--space-2);
  margin: 0;
}

.facts div {
  padding: var(--space-2) var(--space-3);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
}

.facts dt {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.facts dd {
  margin: 2px 0 0;
  font-size: var(--text-sm);
}

.drawer-sub {
  margin: var(--space-2) 0 0;
  font-size: var(--text-sm);
}

.role-list {
  display: flex;
  flex-wrap: wrap;
  gap: var(--space-2);
}

.role {
  padding: 2px 8px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-full);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.member-list {
  display: flex;
  flex-direction: column;
  gap: var(--space-2);
  margin: 0;
  padding: 0;
  list-style: none;
}

.member-list li {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  padding: var(--space-2) var(--space-3);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
}

.member__avatar {
  display: grid;
  place-items: center;
  width: 26px;
  height: 26px;
  border-radius: var(--radius-full);
  background: var(--color-primary-soft);
  color: var(--color-primary);
  font-size: var(--text-xs);
}

.member__name {
  font-size: var(--text-sm);
}

.member__role {
  margin-left: auto;
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.muted {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

@media (max-width: 900px) {
  .row {
    grid-template-columns: minmax(0, 1.6fr) 90px 60px 84px;
  }

  .roles {
    display: none;
  }

  .ops {
    justify-self: end;
  }
}
</style>
