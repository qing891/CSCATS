<template>
  <main class="profile">
    <header class="page-head">
      <div class="identity">
        <div class="avatar">{{ avatarText }}</div>
        <div class="identity__text">
          <p class="eyebrow">个人档案</p>
          <h1>{{ form.realName || '未填写姓名' }}</h1>
          <p class="username">@{{ profile.username || '—' }} · {{ roleLabel }}</p>
        </div>
      </div>

      <div class="completeness">
        <div class="completeness__top">
          <span class="num">{{ completeness }}%</span>
          <span>档案完整度</span>
        </div>
        <div class="bar">
          <span :style="{ width: completeness + '%' }" />
        </div>
      </div>
    </header>

    <div v-if="loading" class="skeleton" aria-busy="true" />

    <div v-else class="layout">
      <div class="main-col">
        <section class="panel">
          <div class="panel-head">
            <h2>基本信息</h2>
            <span class="muted">用于队伍展示与队友联系</span>
          </div>

          <el-form label-position="top" class="form-grid">
            <el-form-item label="姓名">
              <el-input v-model="form.realName" size="large" maxlength="32" placeholder="请输入姓名" />
            </el-form-item>
            <el-form-item label="手机号">
              <el-input v-model="form.phone" size="large" maxlength="11" placeholder="请输入 11 位手机号" />
            </el-form-item>
            <el-form-item label="邮箱">
              <el-input v-model="form.email" size="large" maxlength="64" placeholder="选填，用于接收通知" />
            </el-form-item>
            <el-form-item label="学号">
              <el-input v-model="form.studentNo" size="large" maxlength="32" placeholder="选填，仅档案展示" />
            </el-form-item>
            <el-form-item label="专业">
              <el-input v-model="form.major" size="large" maxlength="64" placeholder="如 计算机科学与技术" />
            </el-form-item>
            <el-form-item label="年级">
              <el-input v-model="form.grade" size="large" maxlength="16" placeholder="如 2023 级 / 大三" />
            </el-form-item>
          </el-form>
        </section>

        <section class="panel">
          <div class="panel-head">
            <h2>技能大类</h2>
          </div>
          <div class="skill-grid">
            <div v-for="tag in skillTags" :key="tag.id" class="skill-item">
              <button
                type="button"
                class="choice"
                :class="{ 'choice--active': selectedSkills[tag.id] }"
                :aria-pressed="Boolean(selectedSkills[tag.id])"
                @click="toggleSkill(tag.id)"
              >
                <Check v-if="selectedSkills[tag.id]" :size="14" />
                {{ tag.name }}
              </button>
              <el-select
                v-if="selectedSkills[tag.id]"
                v-model="selectedSkills[tag.id]"
                size="small"
                class="skill-level"
                aria-label="熟练度"
              >
                <el-option
                  v-for="level in proficiencyOptions"
                  :key="level.value"
                  :label="level.label"
                  :value="level.value"
                />
              </el-select>
            </div>
          </div>
        </section>

        <section class="panel">
          <div class="panel-head">
            <h2>个人能力与组队诉求描述</h2>
            <span class="muted">最多 500 字</span>
          </div>
          <el-input
            v-model="form.bio"
            type="textarea"
            :rows="5"
            maxlength="500"
            show-word-limit
            resize="none"
            placeholder="填写自身经历、擅长方向、期望的队友与分工等，便于他人了解你。"
          />
        </section>

        <section class="panel">
          <div class="panel-head">
            <h2>竞赛意向</h2>
            <span class="muted">按学科类别选择，可多选</span>
          </div>
          <div class="choices choices--wrap">
            <button
              v-for="tag in categoryTags"
              :key="tag.id"
              type="button"
              class="choice"
              :class="{ 'choice--active': intentionTagIds.includes(tag.id) }"
              @click="toggleIntention(tag.id)"
            >
              {{ tag.name }}
            </button>
          </div>
        </section>

        <div class="save-row">
          <el-button type="primary" size="large" :loading="saving" @click="save">保存档案</el-button>
          <span class="hint">保存后立即用于竞赛与队伍匹配。</span>
        </div>
      </div>

      <aside class="side-col">
        <section class="panel">
          <h2>完整度提示</h2>
          <el-progress :percentage="completeness" :stroke-width="8" :show-text="false" />
          <ul class="checklist">
            <li v-for="item in checklist" :key="item.label" :class="{ 'is-done': item.done }">
              <span class="dot" />
              <span>{{ item.label }}</span>
            </li>
          </ul>
          <p class="hint">完善基本信息、角色定位、技能与意向，可以提升匹配准确度。</p>
        </section>

        <section class="panel">
          <div class="panel-head">
            <h2>修改密码</h2>
          </div>
          <el-form label-position="top">
            <el-form-item label="原密码">
              <el-input v-model="password.oldPassword" type="password" size="large" show-password placeholder="请输入原密码" />
            </el-form-item>
            <el-form-item label="新密码">
              <el-input v-model="password.newPassword" type="password" size="large" show-password placeholder="6-20 位" />
            </el-form-item>
            <el-form-item label="确认新密码">
              <el-input v-model="password.confirm" type="password" size="large" show-password placeholder="再次输入新密码" />
            </el-form-item>
          </el-form>
          <el-button :loading="passwordSaving" @click="savePassword">更新密码</el-button>
        </section>

        <section class="panel">
          <div class="panel-head">
            <h2>个人技能能力画像</h2>
          </div>
          <div ref="radarEl" class="radar" />
        </section>
      </aside>
    </div>
  </main>
</template>

<script setup>
import { computed, nextTick, onBeforeUnmount, onMounted, reactive, ref, watch } from 'vue'
import { ElMessage } from 'element-plus'
import { Check } from 'lucide-vue-next'
import * as echarts from 'echarts/core'
import { RadarChart } from 'echarts/charts'
import { RadarComponent, TooltipComponent } from 'echarts/components'
import { CanvasRenderer } from 'echarts/renderers'
import { changePassword, getProfile, updateProfile } from '@/api/profile'
import { getTags } from '@/api/tags'

echarts.use([RadarChart, RadarComponent, TooltipComponent, CanvasRenderer])

const loading = ref(true)
const saving = ref(false)
const passwordSaving = ref(false)

const profile = ref({})
const tags = ref([])
const selectedSkills = ref({})
const intentionTagIds = ref([])
const radarEl = ref(null)

const form = reactive({
  realName: '',
  phone: '',
  email: '',
  studentNo: '',
  major: '',
  grade: '',
  bio: ''
})

const password = reactive({
  oldPassword: '',
  newPassword: '',
  confirm: ''
})

const proficiencyOptions = [
  { value: 1, label: '入门', score: 20 },
  { value: 2, label: '了解', score: 40 },
  { value: 3, label: '熟练', score: 70 },
  { value: 4, label: '精通', score: 95 }
]

const skillTags = computed(() => tags.value.filter((item) => item.type === 'SKILL'))
const categoryTags = computed(() => tags.value.filter((item) => item.type === 'CATEGORY'))

const completeness = computed(() => profile.value.completeness || 0)

const avatarText = computed(() => {
  const name = form.realName || profile.value.username || '同'
  return name.slice(0, 1)
})

const roleLabel = computed(() => (profile.value.role === 'ADMIN' ? '管理员' : '学生'))

const checklist = computed(() => [
  { label: '基本信息（姓名、手机号、专业、年级）', done: Boolean(form.realName && form.phone && form.major && form.grade) },
  { label: '至少一项技能大类', done: Object.keys(selectedSkills.value).length > 0 },
  { label: '至少一个竞赛意向', done: intentionTagIds.value.length > 0 },
  { label: '补充能力与组队诉求描述', done: Boolean(form.bio && form.bio.trim()) }
])

const applyProfile = (data) => {
  profile.value = data
  form.realName = data.realName || ''
  form.phone = data.phone || ''
  form.email = data.email || ''
  form.studentNo = data.studentNo || ''
  form.major = data.major || ''
  form.grade = data.grade || ''
  form.bio = data.bio || ''
  const skillMap = {}
  ;(data.skills || []).forEach((item) => {
    skillMap[item.tagId] = item.level || 2
  })
  selectedSkills.value = skillMap
  intentionTagIds.value = (data.intentions || []).map((item) => item.id)
}

const toggleSkill = (tagId) => {
  const next = { ...selectedSkills.value }
  if (next[tagId]) {
    delete next[tagId]
  } else {
    next[tagId] = 2
  }
  selectedSkills.value = next
}

const toggleIntention = (tagId) => {
  if (intentionTagIds.value.includes(tagId)) {
    intentionTagIds.value = intentionTagIds.value.filter((id) => id !== tagId)
  } else {
    intentionTagIds.value = [...intentionTagIds.value, tagId]
  }
}

const save = async () => {
  if (!form.phone) {
    ElMessage.warning('请填写手机号')
    return
  }
  saving.value = true
  try {
    const updated = await updateProfile({
      realName: form.realName,
      phone: form.phone,
      email: form.email,
      studentNo: form.studentNo,
      major: form.major,
      grade: form.grade,
      bio: form.bio,
      skills: Object.entries(selectedSkills.value).map(([tagId, level]) => ({
        tagId: Number(tagId),
        level
      })),
      intentionTagIds: intentionTagIds.value
    })
    applyProfile(updated)
    await nextTick()
    renderRadar()
    ElMessage.success('档案已保存')
  } finally {
    saving.value = false
  }
}

const savePassword = async () => {
  if (!password.oldPassword || !password.newPassword) {
    ElMessage.warning('请填写原密码与新密码')
    return
  }
  if (password.newPassword.length < 6 || password.newPassword.length > 20) {
    ElMessage.warning('新密码长度需为 6-20 位')
    return
  }
  if (password.newPassword !== password.confirm) {
    ElMessage.warning('两次输入的新密码不一致')
    return
  }
  passwordSaving.value = true
  try {
    await changePassword({
      oldPassword: password.oldPassword,
      newPassword: password.newPassword
    })
    password.oldPassword = ''
    password.newPassword = ''
    password.confirm = ''
    ElMessage.success('密码已更新')
  } finally {
    passwordSaving.value = false
  }
}

let radarChart = null

const levelScore = (level) => {
  const hit = proficiencyOptions.find((item) => item.value === level)
  return hit ? hit.score : 0
}

const levelLabelOfScore = (score) => {
  if (score >= 95) return '精通'
  if (score >= 70) return '熟练'
  if (score >= 40) return '了解'
  if (score > 0) return '入门'
  return '未选择'
}

const wrapAxisName = (name) => (name.length > 5 ? `${name.slice(0, 5)}\n${name.slice(5)}` : name)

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

const renderRadar = () => {
  if (!radarEl.value) {
    return
  }
  if (!radarChart) {
    radarChart = echarts.init(radarEl.value)
  }
  const styles = getComputedStyle(document.documentElement)
  const primary = styles.getPropertyValue('--color-primary').trim() || '#1F6B58'
  const textSecondary = styles.getPropertyValue('--color-text-secondary').trim() || '#6B6C66'
  const borderColor = styles.getPropertyValue('--color-border').trim() || '#E5E0D6'
  const textColor = styles.getPropertyValue('--color-text').trim() || '#22241F'

  const names = skillTags.value.map((tag) => tag.name)
  const values = skillTags.value.map((tag) => levelScore(selectedSkills.value[tag.id]))

  radarChart.setOption(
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
                ? `${name}：${levelLabelOfScore(values[index])}（${values[index]}）`
                : null
            )
            .filter(Boolean)
          return rows.length ? rows.join('<br/>') : '暂未勾选技能大类'
        }
      },
      radar: {
        center: ['50%', '50%'],
        radius: '54%',
        splitNumber: 4,
        indicator: names.map((name) => ({ name: wrapAxisName(name), max: 100 })),
        axisName: {
          color: textSecondary,
          fontSize: 10,
          lineHeight: 12
        },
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
}

const handleResize = () => {
  if (radarChart) {
    radarChart.resize()
  }
}

watch(
  selectedSkills,
  () => {
    nextTick(renderRadar)
  },
  { deep: true }
)

onMounted(async () => {
  window.addEventListener('resize', handleResize)
  try {
    const [profileData, tagList] = await Promise.all([getProfile(), getTags()])
    tags.value = tagList || []
    applyProfile(profileData)
  } finally {
    loading.value = false
  }
  await nextTick()
  renderRadar()
})

onBeforeUnmount(() => {
  window.removeEventListener('resize', handleResize)
  if (radarChart) {
    radarChart.dispose()
    radarChart = null
  }
})
</script>

<style scoped>
.profile {
  max-width: var(--container-max);
  margin: 0 auto;
  padding: var(--space-8) var(--space-6) var(--space-12);
}

.page-head {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: var(--space-8);
  padding-bottom: var(--space-6);
  border-bottom: 1px solid var(--color-border);
}

.identity {
  display: flex;
  align-items: center;
  gap: var(--space-4);
}

.avatar {
  display: grid;
  place-items: center;
  width: 64px;
  height: 64px;
  border-radius: var(--radius-full);
  background: var(--color-primary-soft);
  color: var(--color-primary);
  font-family: var(--font-serif);
  font-size: var(--text-xl);
  font-weight: var(--weight-strong);
}

.eyebrow {
  margin: 0;
  font-size: var(--text-xs);
  letter-spacing: 0.16em;
  color: var(--color-text-secondary);
}

.identity h1 {
  margin: var(--space-1) 0 0;
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
}

.username {
  margin: var(--space-1) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

.completeness {
  width: 220px;
  flex: 0 0 auto;
}

.completeness__top {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  gap: var(--space-2);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.completeness__top .num {
  font-size: var(--text-xl);
  line-height: var(--leading-xl);
  color: var(--color-text);
  font-weight: var(--weight-strong);
}

.bar {
  height: 6px;
  margin-top: var(--space-2);
  border-radius: var(--radius-full);
  background: var(--color-bg-muted);
  overflow: hidden;
}

.bar span {
  display: block;
  height: 100%;
  border-radius: var(--radius-full);
  background: var(--color-primary);
  transition: width var(--dur-slow) var(--ease-out);
}

.layout {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 340px;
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

.panel-head {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  gap: var(--space-4);
  margin-bottom: var(--space-2);
}

.muted {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.form-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  column-gap: var(--space-4);
  margin-top: var(--space-3);
}

.form-grid :deep(.el-form-item) {
  margin-bottom: var(--space-4);
}

.choices {
  display: flex;
  flex-wrap: wrap;
  gap: var(--space-2);
  margin-top: var(--space-3);
}

.choice {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  padding: 6px 14px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-full);
  background: var(--color-bg-surface);
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  cursor: pointer;
  transition: color var(--dur-fast) var(--ease-out),
    border-color var(--dur-fast) var(--ease-out),
    background var(--dur-fast) var(--ease-out);
}

.choice:hover {
  color: var(--color-primary);
  border-color: var(--c-primary-300);
}

.choice--active {
  background: var(--color-primary-soft);
  border-color: var(--c-primary-300);
  color: var(--color-primary);
  font-weight: var(--weight-medium);
}

.skill-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: var(--space-2) var(--space-3);
  margin-top: var(--space-3);
}

.skill-item {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  min-width: 0;
}

.skill-item .choice {
  flex: 0 0 auto;
}

.skill-level {
  width: 96px;
  flex: 0 0 auto;
}

.radar {
  width: 100%;
  height: 264px;
  margin-top: var(--space-2);
}

.hint {
  margin: var(--space-3) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  line-height: 1.7;
}

.save-row {
  display: flex;
  align-items: center;
  gap: var(--space-4);
  padding: var(--space-2) 0 var(--space-4);
}

.save-row .hint {
  margin: 0;
}

.checklist {
  list-style: none;
  margin: var(--space-4) 0 0;
  padding: 0;
  display: flex;
  flex-direction: column;
  gap: var(--space-2);
}

.checklist li {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  color: var(--color-text-disabled);
  font-size: var(--text-sm);
}

.checklist .dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  border: 1px solid var(--color-border-strong);
  flex: 0 0 auto;
}

.checklist li.is-done {
  color: var(--color-text-secondary);
}

.checklist li.is-done .dot {
  background: var(--color-primary);
  border-color: var(--color-primary);
}

.skeleton {
  margin-top: var(--space-6);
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

@media (max-width: 1100px) {
  .layout {
    grid-template-columns: minmax(0, 1fr);
  }

  .completeness {
    width: 180px;
  }
}

@media (max-width: 640px) {
  .skill-grid {
    grid-template-columns: 1fr;
  }
}
</style>
