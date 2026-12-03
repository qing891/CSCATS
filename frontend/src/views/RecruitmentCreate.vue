<template>
  <main class="create">
    <header class="page-head">
      <div>
        <p class="eyebrow">组队招募 · 找到一起上场的人</p>
        <h1>发布招募</h1>
        <p class="sub">选定竞赛，说明队伍情况与需求角色，等待合适的队友申请。</p>
      </div>
    </header>

    <section class="panel">
      <div class="panel-head">
        <h2>招募信息</h2>
        <span class="muted">发布后可在组队广场查看</span>
      </div>

      <el-form label-position="top" class="form-grid" @submit.prevent>
        <el-form-item label="所属竞赛" required class="span-2">
          <el-select
            v-model="form.competitionId"
            size="large"
            filterable
            placeholder="搜索并选择竞赛"
            class="full"
            @change="onCompetitionChange"
          >
            <el-option
              v-for="item in competitions"
              :key="item.id"
              :label="item.name"
              :value="item.id"
            />
          </el-select>
        </el-form-item>

        <el-form-item label="队伍名称" required>
          <el-input v-model="form.name" size="large" maxlength="64" placeholder="如 追光队" />
        </el-form-item>

        <el-form-item label="人数上限（含队长）" required>
          <el-input-number v-model="form.memberLimit" :min="2" :max="20" size="large" class="full" />
        </el-form-item>

        <el-form-item label="招新截止" required class="span-2">
          <el-date-picker
            v-model="form.recruitDeadline"
            type="datetime"
            value-format="YYYY-MM-DD HH:mm:ss"
            placeholder="选择截止时间"
            :disabled-date="isPastDate"
            class="full"
          />
        </el-form-item>

        <el-form-item label="队伍简介" class="span-2">
          <el-input
            v-model="form.intro"
            type="textarea"
            :rows="4"
            maxlength="500"
            show-word-limit
            resize="none"
            placeholder="介绍队伍目标、已有成员与分工、希望队友具备的特质。"
          />
        </el-form-item>
      </el-form>
    </section>

    <section class="panel">
      <div class="panel-head">
        <h2>需求角色</h2>
        <span class="muted">可选，便于申请者了解缺口</span>
      </div>

      <div v-if="form.roleNeeds.length" class="need-list">
        <div v-for="(need, index) in form.roleNeeds" :key="index" class="need-row">
          <el-select v-model="need.roleTagId" size="large" placeholder="选择角色" class="need-role">
            <el-option v-for="tag in roleTags" :key="tag.id" :label="tag.name" :value="tag.id" />
          </el-select>
          <el-input-number v-model="need.needCount" :min="1" :max="10" size="large" class="need-count" />
          <span class="need-unit">人</span>
          <el-button text size="large" @click="removeNeed(index)">移除</el-button>
        </div>
      </div>

      <div v-if="!roleTags.length" class="role-hint">
        该竞赛暂未配置推荐角色，可不填需求角色直接发布。
      </div>
      <button v-if="roleTags.length" type="button" class="add-need" @click="addNeed">
        <Plus :size="15" />
        添加需求角色
      </button>
    </section>

    <div class="save-row">
      <el-button type="primary" size="large" :loading="saving" @click="save">发布招募</el-button>
      <span class="hint">发布后可继续编辑队伍信息；队员申请需你确认。</span>
    </div>
  </main>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { Plus } from 'lucide-vue-next'
import { listCompetitions, getCompetition } from '@/api/competitions'
import { createTeam } from '@/api/teams'

const router = useRouter()

const saving = ref(false)
const competitions = ref([])
const roleTags = ref([])

const blankForm = () => ({
  competitionId: null,
  name: '',
  intro: '',
  memberLimit: 4,
  recruitDeadline: null,
  roleNeeds: []
})

const form = reactive(blankForm())

const isPastDate = (date) => date.getTime() < Date.now() - 24 * 60 * 60 * 1000

const onCompetitionChange = async (competitionId) => {
  form.roleNeeds = []
  roleTags.value = []
  if (!competitionId) {
    return
  }
  const detail = await getCompetition(competitionId)
  if (detail && detail.participationMode === 'SOLO') {
    ElMessage.warning('该竞赛为个人赛，无需组队，不能发布招募')
    form.competitionId = null
    return
  }
  roleTags.value = (detail && detail.roles) || []
  if (detail && detail.signupEnd) {
    form.recruitDeadline = detail.signupEnd
  }
  if (detail && detail.teamMax && form.memberLimit > detail.teamMax) {
    form.memberLimit = detail.teamMax
  }
  if (detail && detail.teamMin && form.memberLimit < detail.teamMin) {
    form.memberLimit = detail.teamMin
  }
}

const addNeed = () => {
  form.roleNeeds.push({ roleTagId: null, needCount: 1 })
}

const removeNeed = (index) => {
  form.roleNeeds.splice(index, 1)
}

const save = async () => {
  if (!form.competitionId) {
    ElMessage.warning('请选择所属竞赛')
    return
  }
  if (!form.name.trim()) {
    ElMessage.warning('请填写队伍名称')
    return
  }
  if (!form.recruitDeadline) {
    ElMessage.warning('请选择招新截止时间')
    return
  }
  const roleNeeds = []
  const seen = new Set()
  for (const need of form.roleNeeds) {
    if (!need.roleTagId) {
      ElMessage.warning('请选择需求角色，或先移除空行')
      return
    }
    if (seen.has(need.roleTagId)) {
      ElMessage.warning('需求角色不能重复')
      return
    }
    seen.add(need.roleTagId)
    roleNeeds.push({ roleTagId: need.roleTagId, needCount: need.needCount })
  }

  saving.value = true
  try {
    const teamId = await createTeam({
      competitionId: form.competitionId,
      name: form.name.trim(),
      intro: form.intro,
      memberLimit: form.memberLimit,
      recruitDeadline: form.recruitDeadline,
      roleNeeds
    })
    ElMessage.success('招募已发布')
    Object.assign(form, blankForm())
    router.push(`/recruitments/${teamId}`)
  } finally {
    saving.value = false
  }
}

onMounted(async () => {
  const competitionResult = await listCompetitions({ page: 1, size: 100, sort: 'latest' })
  competitions.value = (competitionResult && competitionResult.records) || []
})
</script>

<style scoped>
.create {
  max-width: 960px;
  margin: 0 auto;
  padding: var(--space-8) var(--space-6) var(--space-12);
}

.page-head {
  padding-bottom: var(--space-6);
  border-bottom: 1px solid var(--color-border);
}

.eyebrow {
  margin: 0;
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  letter-spacing: 0.16em;
}

.page-head h1 {
  margin: var(--space-1) 0 0;
  font-family: var(--font-serif);
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
  font-weight: var(--weight-strong);
}

.sub {
  margin: var(--space-1) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

.panel {
  margin-top: var(--space-5);
  padding: var(--space-6);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
}

.panel-head {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  gap: var(--space-4);
  margin-bottom: var(--space-3);
}

.panel-head h2 {
  margin: 0;
  font-size: var(--text-lg);
  line-height: var(--leading-lg);
}

.muted {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.form-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  column-gap: var(--space-4);
}

.form-grid .span-2 {
  grid-column: 1 / -1;
}

.form-grid .full {
  width: 100%;
}

.need-list {
  display: flex;
  flex-direction: column;
  gap: var(--space-2);
}

.need-row {
  display: flex;
  align-items: center;
  gap: var(--space-2);
}

.need-role {
  width: 220px;
}

.need-count {
  width: 120px;
}

.need-unit {
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

.add-need {
  display: inline-flex;
  align-items: center;
  gap: var(--space-1);
  margin-top: var(--space-3);
  padding: 6px var(--space-3);
  border: 1px dashed var(--color-border-strong);
  border-radius: var(--radius-sm);
  background: transparent;
  color: var(--color-text-secondary);
  font-family: inherit;
  font-size: var(--text-sm);
  cursor: pointer;
  transition: color var(--dur-fast) var(--ease-out),
    border-color var(--dur-fast) var(--ease-out);
}

.add-need:hover {
  color: var(--color-primary);
  border-color: var(--color-primary);
}

.role-hint {
  margin-top: var(--space-3);
  padding: var(--space-3) var(--space-4);
  background: var(--color-bg-muted);
  border-radius: var(--radius-sm);
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

.add-need:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 2px;
}

.save-row {
  display: flex;
  align-items: center;
  gap: var(--space-4);
  margin-top: var(--space-5);
}

.hint {
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

@media (max-width: 720px) {
  .form-grid {
    grid-template-columns: 1fr;
  }

  .need-row {
    flex-wrap: wrap;
  }
}
</style>
