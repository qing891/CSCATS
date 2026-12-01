<template>
  <main class="detail">
    <div v-if="loading" class="skeleton" aria-busy="true" />

    <section v-else-if="!team" class="empty">
      <Users :size="26" />
      <strong>队伍不存在或已解散</strong>
      <el-button @click="router.push('/recruitments')">返回组队广场</el-button>
    </section>

    <template v-else>
      <header class="page-head">
        <div>
          <router-link :to="`/competitions/${team.competitionId}`" class="comp-link">
            {{ team.competitionName || '未关联竞赛' }}
          </router-link>
          <h1>{{ team.name }}</h1>
          <div class="meta">
            <span class="pill" :class="statusClass">{{ team.statusLabel }}</span>
            <span class="meta-item">
              <Users :size="14" />
              {{ team.memberCount }} / {{ team.memberLimit }} 人
            </span>
            <span class="meta-item">
              <Clock :size="14" />
              {{ formatDeadline(team.recruitDeadline) }}
            </span>
          </div>
        </div>
        <el-button size="large" @click="router.push('/recruitments')">返回广场</el-button>
      </header>

      <div class="layout">
        <div class="main-col">
          <section class="panel">
            <h2>队伍简介</h2>
            <p class="intro">{{ team.intro || '队长还没有填写队伍简介。' }}</p>
          </section>

          <section class="panel">
            <h2>需求角色</h2>
            <div v-if="team.roleNeeds && team.roleNeeds.length" class="roles">
              <div v-for="role in team.roleNeeds" :key="role.roleTagId" class="role-item">
                <span class="role-name">{{ role.roleName }}</span>
                <span class="role-count">需要 {{ role.needCount }} 人</span>
              </div>
            </div>
            <p v-else class="muted">队长暂未指定需求角色，也可以直接申请沟通。</p>
          </section>

          <section class="panel">
            <h2>队伍成员</h2>
            <ul class="members">
              <li v-for="member in team.members" :key="member.userId">
                <span class="avatar">{{ (member.realName || '?').slice(0, 1) }}</span>
                <span class="member-info">
                  <strong>{{ member.realName || '未命名' }}</strong>
                  <small>{{ member.role === 'LEADER' ? '队长' : (member.roleTagName || '队员') }}</small>
                </span>
                <span v-if="member.role === 'LEADER'" class="leader-tag">LEADER</span>
              </li>
            </ul>
          </section>

          <section class="panel">
            <h2>队员技能画像</h2>
            <div class="skill-rows">
              <div v-for="member in team.members" :key="member.userId" class="skill-row">
                <div class="skill-row__meta">
                  <span class="avatar">{{ (member.realName || '?').slice(0, 1) }}</span>
                  <span class="member-info">
                    <strong>{{ member.realName || '未命名' }}</strong>
                    <small>{{ member.role === 'LEADER' ? '队长' : (member.roleTagName || '队员') }}</small>
                  </span>
                </div>
                <div class="skill-row__chart">
                  <div
                    :ref="(el) => setChartRef(el, member.userId)"
                    class="chart"
                    :aria-label="`${member.realName || '队员'}的技能画像`"
                  />
                  <span v-if="!hasSkill(member)" class="chart-empty">尚未填写技能</span>
                </div>
              </div>
            </div>
          </section>
        </div>

        <aside class="side-col">
          <section class="panel panel--info">
            <h2>招募信息</h2>
            <dl class="info-list">
              <div>
                <dt>队长</dt>
                <dd>{{ team.leaderName || '—' }}</dd>
              </div>
              <div>
                <dt>所属竞赛</dt>
                <dd>{{ team.competitionName || '—' }}</dd>
              </div>
              <div>
                <dt>招新截止</dt>
                <dd>{{ formatDeadline(team.recruitDeadline) }}</dd>
              </div>
              <div>
                <dt>队伍状态</dt>
                <dd>{{ team.statusLabel }}</dd>
              </div>
            </dl>
            <template v-if="isLeader">
              <el-button size="large" class="apply-btn" @click="router.push('/applications')">
                管理申请
              </el-button>
            </template>
            <template v-else>
              <el-button
                type="primary"
                size="large"
                class="apply-btn"
                :disabled="team.status !== 1 || applied"
                :loading="applying"
                @click="openApply"
              >
                {{ applied ? '已提交申请' : '申请加入' }}
              </el-button>
              <p class="muted apply-hint">
                {{ team.status !== 1 ? '该队伍当前不在招募中。' : (applied ? '已提交申请，请等待队长处理。' : '申请后由队长审批，通过即可入队。') }}
              </p>
            </template>
          </section>
        </aside>
      </div>
    </template>

    <el-dialog v-model="applyDialog" title="申请加入队伍" width="480px" :close-on-click-modal="false">
      <p class="dialog-text">向「{{ team ? team.name : '' }}」提交申请，可在“我的申请”查看进度。</p>
      <el-input
        v-model="applyReason"
        type="textarea"
        :rows="4"
        maxlength="500"
        show-word-limit
        resize="none"
        placeholder="简单介绍你的技能与可投入时间，帮助队长判断。"
      />
      <template #footer>
        <el-button @click="applyDialog = false">取消</el-button>
        <el-button type="primary" :loading="applying" @click="submitApply">提交申请</el-button>
      </template>
    </el-dialog>
  </main>
</template>

<script setup>
import { computed, nextTick, onBeforeUnmount, onMounted, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { Clock, Users } from 'lucide-vue-next'
import * as echarts from 'echarts/core'
import { RadarChart } from 'echarts/charts'
import { RadarComponent, TooltipComponent } from 'echarts/components'
import { CanvasRenderer } from 'echarts/renderers'
import { getMe } from '@/api/auth'
import { applyTeam, getMyRequests } from '@/api/teamRequests'
import { getTeam } from '@/api/teams'

echarts.use([RadarChart, RadarComponent, TooltipComponent, CanvasRenderer])

const route = useRoute()
const router = useRouter()

const loading = ref(true)
const team = ref(null)
const currentUserId = ref(null)
const applied = ref(false)
const applying = ref(false)
const applyDialog = ref(false)
const applyReason = ref('')

const isLeader = computed(
  () => Boolean(team.value && currentUserId.value && team.value.leaderId === currentUserId.value)
)

const statusClass = computed(() => {
  if (!team.value) return ''
  if (team.value.status === 2) return 'pill--full'
  if (team.value.status === 3) return 'pill--closed'
  return 'pill--open'
})

const formatDeadline = (value) => {
  if (!value) return '未设置截止'
  return String(value).slice(0, 16)
}

const chartRefs = new Map()
let charts = []

const setChartRef = (el, userId) => {
  if (el) {
    chartRefs.set(String(userId), el)
  } else {
    chartRefs.delete(String(userId))
  }
}

const hasSkill = (member) =>
  (member.skills || []).some((skill) => (skill.proficiency || 0) > 0)

const scoreLabel = (score) => {
  if (score >= 90) return '精通'
  if (score >= 60) return '熟练'
  if (score >= 35) return '了解'
  return '入门'
}

const toRgba = (hex, alpha) => {
  const value = hex.replace('#', '')
  const full = value.length === 3
    ? value.split('').map((char) => char + char).join('')
    : value
  const r = parseInt(full.slice(0, 2), 16)
  const g = parseInt(full.slice(2, 4), 16)
  const b = parseInt(full.slice(4, 6), 16)
  return `rgba(${r}, ${g}, ${b}, ${alpha})`
}

const wrapAxisName = (name) => (name.length > 4 ? `${name.slice(0, 4)}\n${name.slice(4)}` : name)

const renderCharts = () => {
  charts.forEach((chart) => chart.dispose())
  charts = []
  if (!team.value) {
    return
  }
  const styles = getComputedStyle(document.documentElement)
  const primary = styles.getPropertyValue('--color-primary').trim() || '#1A5749'
  const textSecondary = styles.getPropertyValue('--color-text-secondary').trim() || '#6B6C66'
  const borderColor = styles.getPropertyValue('--color-border').trim() || '#E5E0D6'
  const textColor = styles.getPropertyValue('--color-text').trim() || '#22241F'

  for (const member of team.value.members || []) {
    const el = chartRefs.get(String(member.userId))
    const skills = member.skills || []
    if (!el || !skills.length) {
      continue
    }
    const chart = echarts.init(el)
    const names = skills.map((skill) => skill.name)
    const values = skills.map((skill) => skill.proficiency || 0)
    chart.setOption(
      {
        tooltip: {
          trigger: 'item',
          confine: true,
          backgroundColor: '#FFFFFF',
          borderColor,
          padding: [8, 10],
          textStyle: { color: textColor, fontSize: 12 },
          extraCssText: 'box-shadow: 0 8px 24px rgba(34, 36, 31, 0.08); border-radius: 6px;',
          formatter: () => {
            const rows = names
              .map((name, index) =>
                values[index] > 0
                  ? `${name}：${scoreLabel(values[index])}（${values[index]}）`
                  : `${name}：未填写`
              )
            return rows.join('<br/>')
          }
        },
        radar: {
          center: ['50%', '52%'],
          radius: '58%',
          splitNumber: 4,
          indicator: names.map((name) => ({ name: wrapAxisName(name), max: 100 })),
          axisName: { color: textSecondary, fontSize: 9, lineHeight: 11 },
          axisLine: { lineStyle: { color: borderColor } },
          splitLine: { lineStyle: { color: borderColor } },
          splitArea: { show: false }
        },
        series: [
          {
            type: 'radar',
            symbol: 'circle',
            symbolSize: 4,
            lineStyle: { color: primary, width: 1.5 },
            itemStyle: { color: primary },
            areaStyle: { color: toRgba(primary, 0.12) },
            data: [{ value: values }]
          }
        ]
      },
      true
    )
    charts.push(chart)
  }
}

const handleResize = () => {
  charts.forEach((chart) => chart.resize())
}

onMounted(async () => {
  try {
    const [teamData, me, myRequests] = await Promise.all([
      getTeam(route.params.id),
      getMe(),
      getMyRequests()
    ])
    team.value = teamData
    currentUserId.value = me ? me.id : null
    applied.value = (myRequests || []).some(
      (item) => String(item.teamId) === String(route.params.id) && (item.status === 0 || item.status === 1)
    )
  } catch (e) {
    team.value = null
  } finally {
    loading.value = false
  }
  await nextTick()
  renderCharts()
  window.addEventListener('resize', handleResize)
})

onBeforeUnmount(() => {
  window.removeEventListener('resize', handleResize)
  charts.forEach((chart) => chart.dispose())
  charts = []
})

const openApply = () => {
  applyReason.value = ''
  applyDialog.value = true
}

const submitApply = async () => {
  applying.value = true
  try {
    await applyTeam({ teamId: team.value.id, reason: applyReason.value })
    applied.value = true
    applyDialog.value = false
    ElMessage.success('申请已提交，请等待队长处理')
  } finally {
    applying.value = false
  }
}
</script>

<style scoped>
.detail {
  max-width: var(--container-max);
  margin: 0 auto;
  padding: var(--space-8) var(--space-6) var(--space-12);
}

.skeleton {
  height: 420px;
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
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--space-3);
  padding: var(--space-12) var(--space-4);
  color: var(--color-text-secondary);
  text-align: center;
}

.empty strong {
  color: var(--color-text);
  font-size: var(--text-md);
  font-weight: var(--weight-medium);
}

.page-head {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: var(--space-6);
  padding-bottom: var(--space-5);
  border-bottom: 1px solid var(--color-border);
}

.comp-link {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: 0.04em;
  text-decoration: none;
}

.comp-link:hover {
  color: var(--color-primary);
}

.page-head h1 {
  margin: var(--space-2) 0 0;
  font-family: var(--font-serif);
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
  font-weight: var(--weight-strong);
}

.meta {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: var(--space-3);
  margin-top: var(--space-2);
}

.meta-item {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

.pill {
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

.layout {
  display: flex;
  align-items: stretch;
  gap: var(--space-5);
  margin-top: var(--space-5);
}

.main-col {
  flex: 1 1 auto;
  min-width: 0;
}

.side-col {
  flex: 0 0 320px;
  display: flex;
  align-self: stretch;
}

.main-col,
.side-col {
  display: flex;
  flex-direction: column;
  gap: var(--space-4);
}

.panel {
  padding: var(--space-5);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
}

.panel h2 {
  margin: 0 0 var(--space-3);
  font-size: var(--text-md);
  line-height: var(--leading-md);
  font-weight: var(--weight-medium);
}

.intro {
  margin: 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  line-height: 1.8;
  white-space: pre-wrap;
}

.roles {
  display: flex;
  flex-wrap: wrap;
  gap: var(--space-2);
}

.role-item {
  display: inline-flex;
  align-items: baseline;
  gap: var(--space-2);
  padding: var(--space-2) var(--space-3);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
}

.role-name {
  font-size: var(--text-sm);
  font-weight: var(--weight-medium);
}

.role-count {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.members {
  list-style: none;
  margin: 0;
  padding: 0;
  display: flex;
  flex-direction: column;
}

.members li {
  display: flex;
  align-items: center;
  gap: var(--space-3);
  padding: var(--space-2) 0;
  border-bottom: 1px dashed var(--color-border);
}

.members li:last-child {
  border-bottom: 0;
}

.avatar {
  display: grid;
  place-items: center;
  width: 32px;
  height: 32px;
  border-radius: var(--radius-full);
  background: var(--color-primary-soft);
  color: var(--color-primary);
  font-size: var(--text-sm);
  font-weight: var(--weight-strong);
}

.member-info {
  display: flex;
  flex-direction: column;
}

.member-info strong {
  font-size: var(--text-sm);
  font-weight: var(--weight-medium);
}

.member-info small {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.leader-tag {
  margin-left: auto;
  color: var(--color-primary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: 0.06em;
}

.info-list {
  margin: 0 0 var(--space-4);
}

.info-list > div {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  gap: var(--space-3);
  padding: var(--space-2) 0;
  border-bottom: 1px dashed var(--color-border);
}

.info-list > div:last-child {
  border-bottom: 0;
}

.info-list dt {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.info-list dd {
  margin: 0;
  font-size: var(--text-sm);
  text-align: right;
}

.apply-btn {
  width: 100%;
  margin-top: auto;
}

.panel--info {
  display: flex;
  flex-direction: column;
  flex: 1;
  height: 100%;
}

.skill-rows {
  display: flex;
  flex-direction: column;
}

.skill-row {
  display: flex;
  align-items: center;
  gap: var(--space-4);
  padding: var(--space-3) 0;
  border-bottom: 1px dashed var(--color-border);
}

.skill-row:first-child {
  padding-top: 0;
}

.skill-row:last-child {
  padding-bottom: 0;
  border-bottom: 0;
}

.skill-row__meta {
  display: flex;
  align-items: center;
  gap: var(--space-3);
  flex: 0 0 170px;
}

.skill-row__chart {
  position: relative;
  flex: 1;
  min-width: 0;
  display: flex;
  justify-content: center;
}

.chart {
  width: 100%;
  max-width: 300px;
  height: 190px;
}

.chart-empty {
  position: absolute;
  inset: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  color: var(--color-text-disabled);
  font-size: var(--text-xs);
  pointer-events: none;
}

.apply-hint {
  margin: var(--space-2) 0 0;
}

.dialog-text {
  margin: 0 0 var(--space-3);
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

.muted {
  margin: 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

@media (max-width: 1100px) {
  .layout {
    flex-direction: column;
  }

  .side-col {
    flex: none;
  }
}

@media (max-width: 720px) {
  .page-head {
    align-items: flex-start;
    flex-direction: column;
  }

  .skill-row {
    align-items: flex-start;
    flex-direction: column;
    gap: var(--space-2);
  }

  .skill-row__meta {
    flex: none;
  }

  .skill-row__chart {
    width: 100%;
  }
}
</style>
