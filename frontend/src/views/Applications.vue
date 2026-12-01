<template>
  <main class="apps">
    <header class="page-head">
      <div>
        <p class="eyebrow">组队申请 · 我发出的与我收到的</p>
        <h1>我的申请</h1>
      </div>
      <div class="tabs" role="tablist">
        <button
          type="button"
          role="tab"
          :aria-selected="tab === 'mine'"
          :class="{ 'is-active': tab === 'mine' }"
          @click="switchTab('mine')"
        >
          我发出的
          <span v-if="mine.length" class="count">{{ mine.length }}</span>
        </button>
        <button
          type="button"
          role="tab"
          :aria-selected="tab === 'inbox'"
          :class="{ 'is-active': tab === 'inbox' }"
          @click="switchTab('inbox')"
        >
          我收到的
          <span v-if="pendingInbox" class="count">{{ pendingInbox }}</span>
        </button>
      </div>
    </header>

    <div v-if="loading" class="skeleton" aria-busy="true" />

    <template v-else>
      <section v-if="current.length" class="list">
        <article v-for="item in current" :key="item.id" class="card">
          <div class="card__top">
            <router-link :to="`/recruitments/${item.teamId}`" class="team-link">
              {{ item.teamName || '队伍' }}
            </router-link>
            <span class="pill" :class="pillClass(item.status)">{{ item.statusLabel }}</span>
          </div>
          <p class="comp">{{ item.competitionName || '未关联竞赛' }}</p>
          <p v-if="tab === 'inbox' && item.fromUserName" class="applicant">
            申请人：{{ item.fromUserName }}
            <span v-if="item.fromMajor">{{ item.fromMajor }}</span>
            <span v-if="item.fromGrade">{{ item.fromGrade }}</span>
          </p>
          <p class="reason">{{ item.reason || '未填写申请理由' }}</p>
          <p v-if="item.handleRemark" class="remark">处理备注：{{ item.handleRemark }}</p>

          <div class="card__foot">
            <span class="time">{{ formatTime(item.createdAt) }}</span>
            <div class="ops">
              <template v-if="tab === 'mine' && item.status === 0">
                <el-button text size="small" @click="withdraw(item)">撤回申请</el-button>
              </template>
              <template v-if="tab === 'inbox' && item.status === 0">
                <el-button size="small" @click="openHandle(item, false)">拒绝</el-button>
                <el-button type="primary" size="small" @click="openHandle(item, true)">通过</el-button>
              </template>
            </div>
          </div>
        </article>
      </section>

      <section v-else class="empty">
        <FileText :size="26" />
        <strong>{{ tab === 'mine' ? '还没有发出过申请' : '还没有收到申请' }}</strong>
        <span>{{ tab === 'mine' ? '去组队广场看看正在招募的队伍。' : '发布招募后，队员的申请会出现在这里。' }}</span>
        <el-button v-if="tab === 'mine'" type="primary" @click="router.push('/recruitments')">去组队广场</el-button>
        <el-button v-else type="primary" @click="router.push('/recruitments/create')">发布招募</el-button>
      </section>
    </template>

    <el-dialog v-model="handleDialog" :title="approve ? '通过申请' : '拒绝申请'" width="480px">
      <p class="dialog-text">
        {{ approve ? '确认让该同学加入队伍？' : '确认拒绝该申请？' }}（{{ currentHandle && currentHandle.fromUserName }}）
      </p>
      <el-input
        v-model="handleRemark"
        type="textarea"
        :rows="3"
        maxlength="255"
        show-word-limit
        resize="none"
        :placeholder="approve ? '可选，备注给申请人看的说明' : '可选，说明拒绝原因'"
      />
      <template #footer>
        <el-button @click="handleDialog = false">取消</el-button>
        <el-button type="primary" :loading="handling" @click="confirmHandle">
          {{ approve ? '确认通过' : '确认拒绝' }}
        </el-button>
      </template>
    </el-dialog>
  </main>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { FileText } from 'lucide-vue-next'
import {
  getInboxRequests,
  getMyRequests,
  handleRequest,
  withdrawRequest
} from '@/api/teamRequests'

const router = useRouter()

const loading = ref(true)
const tab = ref('mine')
const mine = ref([])
const inbox = ref([])

const handleDialog = ref(false)
const handling = ref(false)
const approve = ref(false)
const handleRemark = ref('')
const currentHandle = ref(null)

const current = computed(() => (tab.value === 'mine' ? mine.value : inbox.value))
const pendingInbox = computed(() => inbox.value.filter((item) => item.status === 0).length)

const pillClass = (status) => {
  if (status === 1) return 'pill--ok'
  if (status === 2) return 'pill--danger'
  if (status === 0) return 'pill--pending'
  return 'pill--muted'
}

const formatTime = (value) => (value ? String(value).slice(0, 16) : '')

const load = async () => {
  loading.value = true
  try {
    const [mineList, inboxList] = await Promise.all([getMyRequests(), getInboxRequests()])
    mine.value = mineList || []
    inbox.value = inboxList || []
  } finally {
    loading.value = false
  }
}

const switchTab = (value) => {
  tab.value = value
}

const withdraw = async (item) => {
  try {
    await ElMessageBox.confirm('确认撤回这条申请？', '撤回申请', { type: 'warning' })
  } catch (e) {
    return
  }
  await withdrawRequest(item.id)
  ElMessage.success('已撤回')
  await load()
}

const openHandle = (item, isApprove) => {
  currentHandle.value = item
  approve.value = isApprove
  handleRemark.value = ''
  handleDialog.value = true
}

const confirmHandle = async () => {
  if (!currentHandle.value) {
    return
  }
  handling.value = true
  try {
    await handleRequest(currentHandle.value.id, {
      approve: approve.value,
      remark: handleRemark.value
    })
    ElMessage.success(approve.value ? '已通过，队员已入队' : '已拒绝')
    handleDialog.value = false
    await load()
  } finally {
    handling.value = false
  }
}

onMounted(load)
</script>

<style scoped>
.apps {
  max-width: var(--container-max);
  margin: 0 auto;
  padding: var(--space-8) var(--space-6) var(--space-12);
}

.page-head {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: var(--space-6);
  padding-bottom: var(--space-5);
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

.tabs {
  display: inline-flex;
  padding: 3px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-full);
  background: var(--color-bg-surface);
}

.tabs button {
  display: inline-flex;
  align-items: center;
  gap: var(--space-1);
  padding: 5px var(--space-4);
  border: 0;
  border-radius: var(--radius-full);
  background: transparent;
  color: var(--color-text-secondary);
  font-family: inherit;
  font-size: var(--text-sm);
  cursor: pointer;
  transition: color var(--dur-fast) var(--ease-out),
    background var(--dur-fast) var(--ease-out);
}

.tabs button.is-active {
  background: var(--color-primary-soft);
  color: var(--color-primary);
}

.tabs button:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 2px;
}

.count {
  min-width: 18px;
  padding: 0 5px;
  border-radius: var(--radius-full);
  background: var(--color-bg-muted);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  text-align: center;
}

.tabs button.is-active .count {
  background: var(--color-bg-surface);
  color: var(--color-primary);
}

.skeleton {
  height: 240px;
  margin-top: var(--space-5);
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

.list {
  display: flex;
  flex-direction: column;
  gap: var(--space-3);
  margin-top: var(--space-5);
}

.card {
  padding: var(--space-5);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  transition: border-color var(--dur-fast) var(--ease-out);
}

.card:hover {
  border-color: var(--c-primary-300);
}

.card__top {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-3);
}

.team-link {
  color: var(--color-text);
  font-family: var(--font-serif);
  font-size: var(--text-lg);
  font-weight: var(--weight-strong);
  text-decoration: none;
}

.team-link:hover {
  color: var(--color-primary);
}

.comp {
  margin: var(--space-1) 0 0;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.applicant {
  margin: var(--space-2) 0 0;
  color: var(--color-text);
  font-size: var(--text-sm);
}

.applicant span {
  margin-left: var(--space-2);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.reason {
  margin: var(--space-2) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  line-height: 1.7;
}

.remark {
  margin: var(--space-1) 0 0;
  color: var(--c-warning);
  font-size: var(--text-xs);
}

.card__foot {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-3);
  margin-top: var(--space-3);
  padding-top: var(--space-3);
  border-top: 1px dashed var(--color-border);
}

.time {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.ops {
  display: flex;
  gap: var(--space-2);
}

.pill {
  padding: 1px var(--space-2);
  border: 1px solid;
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  font-weight: var(--weight-medium);
}

.pill--pending {
  border-color: var(--c-warning);
  color: var(--c-warning);
}

.pill--ok {
  border-color: var(--c-success);
  color: var(--c-success);
}

.pill--danger {
  border-color: var(--c-danger);
  color: var(--c-danger);
}

.pill--muted {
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

.dialog-text {
  margin: 0 0 var(--space-3);
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

@media (max-width: 720px) {
  .page-head {
    align-items: flex-start;
    flex-direction: column;
  }
}
</style>
