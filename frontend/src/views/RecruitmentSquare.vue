<template>
  <main class="square">
    <header class="page-head">
      <div class="page-head__text">
        <h1>组队广场</h1>
      </div>
      <div class="head-actions">
        <div class="head-stat">
          <span class="num">{{ total }}</span>
          <span>支招募中</span>
        </div>
        <el-button type="primary" size="large" @click="goCreate">
          <Plus :size="15" />
          <span class="btn-text">发布招募</span>
        </el-button>
      </div>
    </header>

    <section class="filters">
      <div class="filters__row">
        <el-input
          v-model="filters.keyword"
          class="search"
          size="large"
          placeholder="搜索队伍名称、简介或竞赛"
          clearable
          @keyup.enter="search"
        >
          <template #prefix>
            <Search :size="16" />
          </template>
        </el-input>

        <el-select v-model="filters.competitionId" class="select" size="large" filterable placeholder="所属竞赛" clearable>
          <el-option v-for="item in competitions" :key="item.id" :label="item.name" :value="item.id" />
        </el-select>

        <el-select v-model="filters.roleTagId" class="select" size="large" placeholder="需求角色" clearable>
          <el-option v-for="item in roleTags" :key="item.id" :label="item.name" :value="item.id" />
        </el-select>
      </div>

      <div class="filters__row filters__row--sub">
        <el-radio-group v-model="filters.sort" size="small" @change="search">
          <el-radio-button label="latest">最新</el-radio-button>
          <el-radio-button label="deadline">招新截止</el-radio-button>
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
        v-for="item in records"
        :key="item.id"
        class="team-card"
        role="button"
        tabindex="0"
        @click="openDetail(item.id)"
        @keyup.enter="openDetail(item.id)"
      >
        <div class="team-card__top">
          <p class="comp">{{ item.competitionName || '未关联竞赛' }}</p>
          <span class="pill" :class="statusClass(item.status)">{{ item.statusLabel }}</span>
        </div>

        <h3>{{ item.name }}</h3>
        <p class="intro">{{ item.intro || '队长还没有填写队伍简介。' }}</p>

        <div v-if="item.roleNeeds && item.roleNeeds.length" class="roles">
          <span v-for="role in item.roleNeeds" :key="role.roleTagId" class="role-chip">
            {{ role.roleName }}
            <em>{{ role.needCount }}</em>
          </span>
        </div>
        <div v-else class="roles roles--empty">暂未指定需求角色</div>

        <div class="team-card__foot">
          <span class="members">
            <Users :size="14" />
            {{ item.memberCount }} / {{ item.memberLimit }}
          </span>
          <span class="deadline">
            <Clock :size="14" />
            {{ formatDeadline(item.recruitDeadline) }}
          </span>
          <span class="leader">{{ item.leaderName || '匿名队长' }}</span>
        </div>
      </article>
    </section>

    <section v-else class="empty">
      <Users :size="26" />
      <strong>还没有符合条件的招募</strong>
      <span>换个筛选条件，或发布第一条招募。</span>
      <el-button type="primary" @click="goCreate">发布招募</el-button>
    </section>

    <div v-if="total > filters.size" class="pager">
      <el-pagination
        v-model:current-page="filters.page"
        layout="prev, pager, next"
        :page-size="filters.size"
        :total="total"
        background
        @current-change="load"
      />
    </div>
  </main>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { Clock, Plus, RotateCcw, Search, Users } from 'lucide-vue-next'
import { listCompetitions } from '@/api/competitions'
import { getTags } from '@/api/tags'
import { listRecruitments } from '@/api/teams'

const router = useRouter()

const loading = ref(false)
const records = ref([])
const total = ref(0)
const competitions = ref([])
const roleTags = ref([])

const filters = reactive({
  keyword: '',
  competitionId: null,
  roleTagId: null,
  sort: 'latest',
  page: 1,
  size: 9
})

const statusClass = (status) => {
  if (status === 2) return 'pill--full'
  if (status === 3) return 'pill--closed'
  return 'pill--open'
}

const formatDeadline = (value) => {
  if (!value) return '未设置截止'
  return `${String(value).slice(5, 16)} 截止`
}

const load = async () => {
  loading.value = true
  try {
    const result = await listRecruitments({
      keyword: filters.keyword.trim() || undefined,
      competitionId: filters.competitionId || undefined,
      roleTagId: filters.roleTagId || undefined,
      sort: filters.sort,
      page: filters.page,
      size: filters.size
    })
    records.value = (result && result.records) || []
    total.value = (result && result.total) || 0
  } finally {
    loading.value = false
  }
}

const search = () => {
  filters.page = 1
  load()
}

const reset = () => {
  filters.keyword = ''
  filters.competitionId = null
  filters.roleTagId = null
  filters.sort = 'latest'
  search()
}

const openDetail = (id) => router.push(`/recruitments/${id}`)

const goCreate = () => router.push('/recruitments/create')

onMounted(async () => {
  const [competitionResult, roleTagList] = await Promise.all([
    listCompetitions({ page: 1, size: 100, sort: 'latest' }),
    getTags('ROLE')
  ])
  competitions.value = (competitionResult && competitionResult.records) || []
  roleTags.value = roleTagList || []
  load()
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

.page-head h1 {
  margin: var(--space-1) 0 0;
  font-family: var(--font-serif);
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
  font-weight: var(--weight-strong);
}

.head-actions {
  display: flex;
  align-items: center;
  gap: var(--space-5);
  flex: 0 0 auto;
}

.head-stat {
  display: flex;
  align-items: baseline;
  gap: var(--space-1);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.head-stat .num {
  color: var(--color-text);
  font-family: var(--font-serif);
  font-size: var(--text-xl);
  font-weight: var(--weight-strong);
}

.filters {
  margin-top: var(--space-5);
  padding: var(--space-4);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
}

.filters__row {
  display: flex;
  align-items: center;
  gap: var(--space-3);
  flex-wrap: wrap;
}

.filters__row--sub {
  margin-top: var(--space-3);
}

.filters__row .search {
  flex: 1 1 280px;
  min-width: 220px;
}

.filters__row .select {
  width: 200px;
}

.spacer {
  flex: 1;
}

.btn-text {
  margin-left: var(--space-1);
}

.grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: var(--space-5);
  margin-top: var(--space-5);
}

.skeleton {
  height: 216px;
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

.team-card {
  display: flex;
  flex-direction: column;
  min-height: 216px;
  padding: var(--space-5);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  cursor: pointer;
  transition: border-color var(--dur-fast) var(--ease-out),
    box-shadow var(--dur-base) var(--ease-out),
    transform var(--dur-base) var(--ease-out);
}

.team-card:hover {
  border-color: var(--c-primary-300);
  box-shadow: var(--shadow-sm);
  transform: translateY(-2px);
}

.team-card:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 2px;
}

.team-card__top {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-2);
}

.comp {
  margin: 0;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.team-card h3 {
  margin: var(--space-2) 0 0;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  font-family: var(--font-serif);
  font-size: var(--text-lg);
  line-height: var(--leading-lg);
  font-weight: var(--weight-strong);
}

.intro {
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
  margin: var(--space-2) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  line-height: 1.6;
}

.roles {
  display: flex;
  flex-wrap: wrap;
  gap: var(--space-1);
  margin-top: var(--space-3);
}

.roles--empty {
  color: var(--color-text-disabled);
  font-size: var(--text-xs);
}

.role-chip {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  padding: 2px var(--space-2);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-full);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.role-chip em {
  color: var(--color-primary);
  font-style: normal;
  font-weight: var(--weight-medium);
}

.team-card__foot {
  display: flex;
  align-items: center;
  gap: var(--space-3);
  margin-top: auto;
  padding-top: var(--space-3);
  border-top: 1px dashed var(--color-border);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.members,
.deadline {
  display: inline-flex;
  align-items: center;
  gap: 4px;
}

.leader {
  margin-left: auto;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  max-width: 90px;
}

.pill {
  flex: 0 0 auto;
  padding: 1px var(--space-2);
  border: 1px solid;
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  font-weight: var(--weight-medium);
}

.pill--open {
  border-color: var(--c-success);
  color: var(--c-success);
}

.pill--full {
  border-color: var(--c-warning);
  color: var(--c-warning);
}

.pill--closed {
  border-color: var(--color-border-strong);
  color: var(--color-text-secondary);
}

.empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--space-2);
  margin-top: var(--space-6);
  padding: var(--space-12) var(--space-4);
  color: var(--color-text-secondary);
  text-align: center;
}

.empty > svg {
  color: var(--color-text-disabled);
}

.empty strong {
  color: var(--color-text);
  font-size: var(--text-md);
  font-weight: var(--weight-medium);
}

.empty span {
  font-size: var(--text-sm);
}

.empty .el-button {
  margin-top: var(--space-2);
}

.pager {
  display: flex;
  justify-content: flex-end;
  margin-top: var(--space-5);
}

@media (max-width: 1100px) {
  .grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 720px) {
  .page-head {
    align-items: flex-start;
    flex-direction: column;
  }

  .grid {
    grid-template-columns: 1fr;
  }

  .filters__row .select {
    width: 100%;
  }
}
</style>
