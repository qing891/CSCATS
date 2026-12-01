<template>
  <main class="my-teams">
    <header class="page-head">
      <div>
        <h1>我的队伍</h1>
      </div>
      <el-button type="primary" size="large" @click="router.push('/recruitments/create')">
        <Plus :size="15" />
        <span class="btn-text">发布招募</span>
      </el-button>
    </header>

    <div v-if="loading" class="skeleton" aria-busy="true" />

    <template v-else-if="teams.length">
      <section v-for="group in groups" :key="group.key" class="group">
        <h2 class="group__title">
          {{ group.label }}
          <span class="group__count">{{ group.items.length }}</span>
        </h2>

        <div class="grid">
          <article v-for="item in group.items" :key="item.id" class="team-card">
            <div class="team-card__top">
              <p class="comp">{{ item.competitionName || '未关联竞赛' }}</p>
              <span class="pill" :class="statusClass(item.status)">{{ item.statusLabel }}</span>
            </div>

            <h3>{{ item.name }}</h3>
            <p class="intro">{{ item.intro || '还没有填写队伍简介。' }}</p>

            <div v-if="item.roleNeeds && item.roleNeeds.length" class="roles">
              <span v-for="role in item.roleNeeds" :key="role.roleTagId" class="role-chip">
                {{ role.roleName }} {{ role.needCount }}
              </span>
            </div>

            <div class="team-card__foot">
              <span class="members">
                <Users :size="14" />
                {{ item.memberCount }} / {{ item.memberLimit }}
              </span>
              <span class="deadline">
                <Clock :size="14" />
                {{ formatDeadline(item.recruitDeadline) }}
              </span>
              <span class="role-tag">{{ item.myRole === 'LEADER' ? '队长' : '队员' }}</span>
            </div>

            <div class="team-card__ops">
              <el-button size="small" @click="router.push(`/recruitments/${item.id}`)">查看详情</el-button>
              <el-button
                v-if="item.myRole === 'LEADER'"
                type="primary"
                size="small"
                @click="router.push('/applications')"
              >
                管理申请
              </el-button>
            </div>
          </article>
        </div>
      </section>
    </template>

    <section v-else class="empty">
      <Users :size="26" />
      <strong>还没有加入任何队伍</strong>
      <span>去组队广场寻找队友，或自己发布一条招募。</span>
      <div class="empty-ops">
        <el-button @click="router.push('/recruitments')">去组队广场</el-button>
        <el-button type="primary" @click="router.push('/recruitments/create')">发布招募</el-button>
      </div>
    </section>
  </main>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { Clock, Plus, Users } from 'lucide-vue-next'
import { getMyTeams } from '@/api/teams'

const router = useRouter()

const loading = ref(true)
const teams = ref([])

const groups = computed(() => [
  { key: 'leader', label: '我带领的', items: teams.value.filter((item) => item.myRole === 'LEADER') },
  { key: 'member', label: '我加入的', items: teams.value.filter((item) => item.myRole !== 'LEADER') }
].filter((group) => group.items.length))

const statusClass = (status) => {
  if (status === 2) return 'pill--full'
  if (status === 3) return 'pill--closed'
  return 'pill--open'
}

const formatDeadline = (value) => (value ? `${String(value).slice(5, 16)} 截止` : '未设置截止')

onMounted(async () => {
  try {
    teams.value = (await getMyTeams()) || []
  } finally {
    loading.value = false
  }
})
</script>

<style scoped>
.my-teams {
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

.page-head h1 {
  margin: var(--space-1) 0 0;
  font-family: var(--font-serif);
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
  font-weight: var(--weight-strong);
}

.btn-text {
  margin-left: var(--space-1);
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

.group {
  margin-top: var(--space-6);
}

.group__title {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  margin: 0 0 var(--space-3);
  font-family: var(--font-serif);
  font-size: var(--text-lg);
  font-weight: var(--weight-strong);
}

.group__count {
  padding: 0 var(--space-2);
  border-radius: var(--radius-full);
  background: var(--color-bg-muted);
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  font-weight: var(--weight-regular);
}

.grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: var(--space-5);
}

.team-card {
  display: flex;
  flex-direction: column;
  padding: var(--space-5);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  transition: border-color var(--dur-fast) var(--ease-out),
    box-shadow var(--dur-base) var(--ease-out);
}

.team-card:hover {
  border-color: var(--c-primary-300);
  box-shadow: var(--shadow-sm);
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
  font-family: var(--font-serif);
  font-size: var(--text-lg);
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

.role-chip {
  padding: 1px var(--space-2);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-full);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.team-card__foot {
  display: flex;
  align-items: center;
  gap: var(--space-3);
  margin-top: var(--space-3);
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

.role-tag {
  margin-left: auto;
  padding: 1px var(--space-2);
  border-radius: var(--radius-full);
  background: var(--color-primary-soft);
  color: var(--color-primary);
  font-weight: var(--weight-medium);
}

.team-card__ops {
  display: flex;
  gap: var(--space-2);
  margin-top: var(--space-4);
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

.empty-ops {
  display: flex;
  gap: var(--space-2);
  margin-top: var(--space-2);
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
}
</style>
