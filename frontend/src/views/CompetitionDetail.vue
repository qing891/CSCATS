<template>
  <main class="detail">
    <button class="back" type="button" @click="goBack">
      <ArrowLeft :size="16" />
      <span>返回竞赛广场</span>
    </button>

    <section v-if="loading" class="skeleton" aria-busy="true" />

    <template v-else-if="detail">
      <section class="hero">
        <div class="hero__main">
          <div class="chips">
            <span v-if="detail.categoryName" class="chip chip--category">{{ detail.categoryName }}</span>
            <span v-if="detail.levelName" class="chip chip--level">{{ detail.levelName }}</span>
            <span v-if="detail.participationLabel" class="chip chip--level">{{ detail.participationLabel }}</span>
          </div>
          <h1>{{ detail.name }}</h1>
          <p class="organizer">{{ detail.organizer || '主办方待补充' }}</p>

          <div v-if="detail.majorNames && detail.majorNames.length" class="majors">
            <span v-for="major in detail.majorNames" :key="major">{{ major }}</span>
          </div>

          <p v-if="detail.remark" class="remark">
            <Info :size="14" />
            <span>{{ detail.remark }}</span>
          </p>
        </div>

        <aside class="hero__side">
          <span class="status" :class="statusClass(detail.signupStatus)">{{ detail.signupStatusLabel }}</span>
          <p class="side-label">报名截止</p>
          <p class="side-value num">{{ formatDateTime(detail.signupEnd) }}</p>
          <p v-if="countdown" class="countdown">{{ countdown }}</p>

          <div class="hero__metrics">
            <span><Heart :size="14" /><span class="num">{{ detail.favoriteCount }}</span> 收藏</span>
            <span><Users :size="14" /><span class="num">{{ detail.teamCount }}</span> 支队伍</span>
          </div>

          <button
            type="button"
            class="fav-btn"
            :class="{ 'is-on': detail.favorited }"
            :disabled="favBusy"
            @click="toggleFavorite"
          >
            <Heart :size="15" :fill="detail.favorited ? 'currentColor' : 'none'" />
            <span>{{ detail.favorited ? '已收藏' : '收藏竞赛' }}</span>
          </button>
        </aside>
      </section>

      <div class="layout">
        <div class="main-col">
          <section class="panel">
            <h2>赛事简介</h2>
            <p class="body-text">{{ detail.description || '暂无简介，具体信息以官方通知为准。' }}</p>
          </section>

          <section class="panel">
            <h2>报名与赛程</h2>
            <div class="timeline">
              <div v-for="item in schedule" :key="item.label" class="timeline__row">
                <span class="timeline__label">{{ item.label }}</span>
                <span class="timeline__value num">{{ item.value }}</span>
              </div>
            </div>
            <p v-if="schedulePast" class="schedule-hint">
              <Info :size="14" />
              <span>2027 年赛程暂未公布，以下为上一届时间安排，仅供参考。</span>
            </p>
            <p v-else-if="schedulePending" class="schedule-hint">
              <Info :size="14" />
              <span>官方暂未公布赛程，请以官网通知为准。</span>
            </p>
          </section>

          <section class="panel">
            <div class="panel-head">
              <h2>本竞赛的招募队伍</h2>
              <span v-if="detail.participationMode !== 'SOLO' && teamsTotal" class="muted">
                共 {{ teamsTotal }} 支
              </span>
            </div>
            <div v-if="detail.participationMode === 'SOLO'" class="empty-inline">
              <Info :size="28" />
              <p>该竞赛为个人赛，无需组队，可直接按官网要求报名参赛。</p>
            </div>
            <template v-else>
              <div v-if="teams.length" class="team-list">
                <router-link
                  v-for="team in teams"
                  :key="team.id"
                  :to="`/teams/${team.id}`"
                  class="team-row"
                >
                  <div class="team-row__main">
                    <strong>{{ team.name }}</strong>
                    <p>{{ team.intro || '暂无队伍简介' }}</p>
                  </div>
                  <span class="team-row__meta num">
                    {{ team.memberCount || 1 }}/{{ team.memberLimit || '—' }} 人
                  </span>
                </router-link>
              </div>
              <div v-else class="empty-inline">
                <Users :size="28" />
                <p>该竞赛暂无招募队伍，去组队广场看看其他正在招募的队伍。</p>
              </div>
            </template>
          </section>
        </div>

        <aside class="side-col">
          <section class="panel panel--official">
            <h2>官方入口</h2>
            <template v-if="detail.officialUrl && detail.officialVerified === 1">
              <a :href="detail.officialUrl" target="_blank" rel="noopener noreferrer" class="official-link">
                <span>访问赛事官网</span>
                <ExternalLink :size="15" />
              </a>
              <p class="official-url">{{ detail.officialUrl }}</p>
            </template>
            <template v-else>
              <div class="official-pending">
                <ShieldAlert :size="18" />
                <span>官网链接待核实，暂不提供跳转</span>
              </div>
              <p class="hint">为避免误导，平台仅展示已核实的官方入口，请以主办方通知为准。</p>
            </template>
          </section>

          <section class="panel">
            <h2>赛事标签</h2>
            <div class="tag-list">
              <span v-for="tag in detail.tags" :key="tag.id" class="tag" :class="'tag--' + tag.type">
                {{ tag.name }}
              </span>
            </div>
          </section>

          <section class="panel">
            <h2>报名提醒</h2>
            <p class="hint">收藏的竞赛会出现在「我的收藏」，方便随时回看报名时间与状态。</p>
          </section>
        </aside>
      </div>
    </template>

    <section v-else class="empty">
      <Trophy :size="36" />
      <h3>竞赛不存在或已下架</h3>
      <p>该竞赛可能已被管理员下架，返回列表查看其他赛事。</p>
      <el-button @click="goBack">返回竞赛广场</el-button>
    </section>
  </main>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import {
  ArrowLeft,
  ExternalLink,
  Heart,
  Info,
  ShieldAlert,
  Trophy,
  Users
} from 'lucide-vue-next'
import { getCompetition } from '@/api/competitions'
import { addFavorite, removeFavorite } from '@/api/favorites'
import { listRecruitments } from '@/api/teams'

const route = useRoute()
const router = useRouter()

const loading = ref(true)
const detail = ref(null)
const favBusy = ref(false)
const teams = ref([])
const teamsTotal = ref(0)

const toggleFavorite = async () => {
  if (!detail.value || favBusy.value) {
    return
  }
  favBusy.value = true
  try {
    if (detail.value.favorited) {
      await removeFavorite(detail.value.id)
      detail.value.favorited = false
      detail.value.favoriteCount = Math.max(0, (detail.value.favoriteCount || 0) - 1)
      ElMessage.success('已取消收藏')
    } else {
      await addFavorite(detail.value.id)
      detail.value.favorited = true
      detail.value.favoriteCount = (detail.value.favoriteCount || 0) + 1
      ElMessage.success('已收藏，可在「我的收藏」查看')
    }
  } finally {
    favBusy.value = false
  }
}

const formatDateTime = (value) => (value ? value.slice(0, 16) : '待公布')

const schedule = computed(() => {
  const data = detail.value || {}
  return [
    { label: '报名开始', value: formatDateTime(data.signupStart) },
    { label: '报名截止', value: formatDateTime(data.signupEnd) },
    { label: '比赛开始', value: formatDateTime(data.contestStart) },
    { label: '比赛结束', value: formatDateTime(data.contestEnd) }
  ]
})

const schedulePending = computed(() => {
  const data = detail.value || {}
  return !data.signupStart && !data.signupEnd && !data.contestStart && !data.contestEnd
})

const schedulePast = computed(() => {
  const data = detail.value || {}
  if (!data.contestEnd) {
    return false
  }
  const end = new Date(data.contestEnd.replace(' ', 'T')).getTime()
  return !Number.isNaN(end) && end < Date.now()
})

const countdown = computed(() => {
  if (!detail.value || !detail.value.signupEnd || detail.value.signupStatus === 'PENDING') {
    return ''
  }
  const end = new Date(detail.value.signupEnd.replace(' ', 'T')).getTime()
  const diff = end - Date.now()
  if (Number.isNaN(end)) {
    return ''
  }
  if (diff <= 0) {
    return '报名已结束'
  }
  const days = Math.ceil(diff / 86400000)
  return days <= 3 ? `距报名截止还有 ${days} 天` : ''
})

const statusClass = (status) => ({
  'status--open': status === 'OPEN',
  'status--soon': status === 'CLOSING_SOON',
  'status--pending': status === 'PENDING' || status === 'NOT_STARTED',
  'status--closed': status === 'CLOSED'
})

const goBack = () => router.push('/competitions')

const loadTeams = async () => {
  if (!detail.value || detail.value.participationMode === 'SOLO') {
    teams.value = []
    teamsTotal.value = 0
    return
  }
  try {
    const result = await listRecruitments({
      competitionId: detail.value.id,
      page: 1,
      size: 6,
      sort: 'latest'
    })
    teams.value = (result && result.records) || []
    teamsTotal.value = (result && result.total) || teams.value.length
  } catch (e) {
    teams.value = []
    teamsTotal.value = 0
  }
}

onMounted(async () => {
  try {
    detail.value = await getCompetition(route.params.id)
    await loadTeams()
  } catch (e) {
    detail.value = null
  } finally {
    loading.value = false
  }
})
</script>

<style scoped>
.detail {
  max-width: var(--container-max);
  margin: 0 auto;
  padding: var(--space-6) var(--space-6) var(--space-12);
}

.back {
  display: inline-flex;
  align-items: center;
  gap: var(--space-2);
  padding: var(--space-1) 0;
  border: none;
  background: none;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  cursor: pointer;
  transition: color var(--dur-fast) var(--ease-out);
}

.back:hover {
  color: var(--color-primary);
}

.hero {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 300px;
  margin-top: var(--space-4);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-lg);
  overflow: hidden;
}

.hero__main {
  padding: var(--space-8);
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

.hero h1 {
  margin: var(--space-4) 0 0;
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
}

.organizer {
  margin: var(--space-2) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

.majors {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  margin-top: var(--space-4);
}

.majors span {
  padding: 2px 8px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-xs);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  line-height: var(--leading-xs);
}

.remark {
  display: flex;
  align-items: flex-start;
  gap: var(--space-2);
  margin: var(--space-5) 0 0;
  padding: var(--space-3) var(--space-4);
  background: var(--color-warning-soft);
  border-radius: var(--radius-sm);
  color: var(--color-warning);
  font-size: var(--text-sm);
}

.hero__side {
  padding: var(--space-8);
  background: var(--color-bg-page);
  border-left: 1px solid var(--color-border);
}

.status {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  padding: 3px 10px;
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  line-height: var(--leading-xs);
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

.side-label {
  margin: var(--space-6) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  letter-spacing: 0.12em;
}

.side-value {
  margin: var(--space-1) 0 0;
  font-size: var(--text-md);
  line-height: var(--leading-md);
}

.countdown {
  margin: var(--space-2) 0 0;
  color: var(--color-warning);
  font-size: var(--text-sm);
}

.hero__metrics {
  display: flex;
  gap: var(--space-5);
  margin-top: var(--space-8);
  padding-top: var(--space-4);
  border-top: 1px solid var(--color-border);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.hero__metrics span {
  display: inline-flex;
  align-items: center;
  gap: 4px;
}

.fav-btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: var(--space-2);
  width: 100%;
  margin-top: var(--space-4);
  padding: 7px var(--space-4);
  border: 1px solid var(--color-primary);
  border-radius: var(--radius-sm);
  background: transparent;
  color: var(--color-primary);
  font-family: inherit;
  font-size: var(--text-sm);
  cursor: pointer;
  transition: background var(--dur-fast) var(--ease-out),
    color var(--dur-fast) var(--ease-out);
}

.fav-btn:hover {
  background: var(--color-primary-soft);
}

.fav-btn.is-on {
  background: var(--color-primary);
  color: #fff;
}

.fav-btn:disabled {
  opacity: 0.6;
  cursor: default;
}

.fav-btn:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 2px;
}

.layout {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 320px;
  gap: var(--space-6);
  margin-top: var(--space-6);
  align-items: start;
}

.main-col,
.side-col {
  display: flex;
  flex-direction: column;
  gap: var(--space-4);
}

.panel {
  padding: var(--space-6);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
}

.panel h2 {
  font-size: var(--text-lg);
  line-height: var(--leading-lg);
}

.body-text {
  margin: var(--space-4) 0 0;
  color: var(--color-text-secondary);
  line-height: 1.8;
}

.timeline {
  margin-top: var(--space-3);
}

.timeline__row {
  display: grid;
  grid-template-columns: 96px minmax(0, 1fr);
  gap: var(--space-4);
  padding: var(--space-3) 0;
  border-bottom: 1px dashed var(--color-border);
  font-size: var(--text-sm);
}

.timeline__row:last-child {
  border-bottom: none;
}

.timeline__label {
  color: var(--color-text-secondary);
}

.timeline__value {
  color: var(--color-text);
}

.schedule-hint {
  display: flex;
  align-items: flex-start;
  gap: var(--space-2);
  margin: var(--space-4) 0 0;
  padding: var(--space-3) var(--space-4);
  background: var(--color-warning-soft);
  border-radius: var(--radius-sm);
  color: var(--color-warning);
  font-size: var(--text-sm);
  line-height: 1.6;
}

.panel-head {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  gap: var(--space-4);
}

.muted {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.empty-inline {
  display: flex;
  align-items: center;
  gap: var(--space-3);
  margin-top: var(--space-4);
  padding: var(--space-6);
  background: var(--color-bg-page);
  border: 1px dashed var(--color-border-strong);
  border-radius: var(--radius-sm);
  color: var(--color-text-secondary);
}

.empty-inline p {
  margin: 0;
  font-size: var(--text-sm);
}

.team-list {
  display: flex;
  flex-direction: column;
  gap: var(--space-2);
  margin-top: var(--space-4);
}

.team-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-4);
  padding: var(--space-4);
  background: var(--color-bg-page);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
  color: inherit;
  text-decoration: none;
  transition: border-color var(--dur-fast) var(--ease-out);
}

.team-row:hover {
  border-color: var(--c-primary-300);
}

.team-row__main {
  min-width: 0;
}

.team-row__main strong {
  font-size: var(--text-sm);
  font-weight: var(--weight-medium);
}

.team-row__main p {
  margin: var(--space-1) 0 0;
  overflow: hidden;
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  text-overflow: ellipsis;
  white-space: nowrap;
}

.team-row__meta {
  flex: none;
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.official-link {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-top: var(--space-4);
  padding: var(--space-3) var(--space-4);
  background: var(--color-primary-soft);
  border-radius: var(--radius-sm);
  color: var(--color-primary);
  font-size: var(--text-sm);
  text-decoration: none;
  transition: background var(--dur-fast) var(--ease-out);
}

.official-link:hover {
  background: var(--c-primary-200);
}

.official-url {
  margin: var(--space-2) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  word-break: break-all;
  user-select: all;
}

.official-pending {
  display: flex;
  align-items: flex-start;
  gap: var(--space-2);
  margin-top: var(--space-4);
  padding: var(--space-3) var(--space-4);
  background: var(--color-warning-soft);
  border-radius: var(--radius-sm);
  color: var(--color-warning);
  font-size: var(--text-sm);
}

.hint {
  margin: var(--space-3) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  line-height: 1.7;
}

.tag-list {
  display: flex;
  flex-wrap: wrap;
  gap: var(--space-2);
  margin-top: var(--space-4);
}

.tag {
  padding: 2px 8px;
  border-radius: var(--radius-xs);
  font-size: var(--text-xs);
  line-height: var(--leading-xs);
}

.tag--CATEGORY {
  background: var(--color-primary-soft);
  color: var(--color-primary);
}

.tag--LEVEL {
  background: var(--color-bg-muted);
  color: var(--color-text-secondary);
}

.tag--SUIT_MAJOR {
  background: var(--color-info-soft);
  color: var(--color-info);
}

.skeleton {
  margin-top: var(--space-4);
  height: 280px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-lg);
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
</style>
