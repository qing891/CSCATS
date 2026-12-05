<template>
  <main class="match-page">
    <header class="page-head">
      <h1>智能匹配</h1>
      <div class="head-ops">
        <span class="mode-tag" :title="profileSummary">{{ profileSource === 'AI' ? 'AI 画像' : '规则画像' }}</span>
        <el-button text @click="router.push('/profile')">完善技能画像</el-button>
      </div>
    </header>

    <!-- 板块一：作为队员 -->
    <section class="panel">
      <div class="panel__head">
        <div>
          <p class="kicker">AS MEMBER</p>
          <h2>作为队员</h2>
        </div>
        <span class="count">按档案意向学科</span>
      </div>

      <div v-if="loading" class="skeleton" aria-busy="true" />

      <template v-else>
        <div v-if="competitions.length" class="comp-list">
          <article v-for="comp in competitions" :key="comp.competitionId" class="comp-card">
            <header class="comp-head">
              <router-link :to="`/competitions/${comp.competitionId}`" class="comp-name">
                {{ comp.competitionName }}
              </router-link>
              <div class="comp-tags">
                <span v-for="name in comp.categoryNames" :key="name" class="category">{{ name }}</span>
              </div>
            </header>

            <div class="team-list">
              <div v-for="team in comp.teams" :key="team.teamId" class="team-row">
                <div class="score" :class="scoreClass(team.score)">
                  <strong>{{ team.score }}</strong>
                  <span>匹配</span>
                </div>
                <div class="team-body">
                  <div class="team-top">
                    <router-link :to="`/recruitments/${team.teamId}`" class="team-link">
                      {{ team.teamName }}
                    </router-link>
                    <span class="reason">{{ team.reason }}</span>
                  </div>
                  <div class="tags">
                    <span
                      v-for="role in team.needRoles"
                      :key="role"
                      class="role"
                      :class="{ 'role--matched': (team.matchedRoles || []).includes(role) }"
                    >
                      {{ role }}
                    </span>
                  </div>
                  <div class="meta">
                    <span>队长 {{ team.leaderName || '待补充' }}</span>
                    <FriendButton
                      v-if="team.leaderId"
                      :user-id="team.leaderId"
                      :relation="relationOf(team.leaderId)"
                      @sent="markSent"
                    />
                    <span class="num">{{ team.memberCount }}/{{ team.memberLimit }} 人</span>
                    <span>招募截止 {{ formatDate(team.recruitDeadline) }}</span>
                  </div>
                </div>
                <router-link :to="`/recruitments/${team.teamId}`" class="go">
                  查看
                  <ChevronRight :size="14" />
                </router-link>
              </div>
            </div>
          </article>
        </div>

        <div v-else class="empty">
          <Compass :size="24" />
          <strong>暂时没有可推荐的竞赛</strong>
          <span>在个人档案中勾选竞赛意向学科并填写技能画像后再来看看。</span>
          <div class="empty-ops">
            <el-button @click="router.push('/profile')">完善档案</el-button>
            <el-button type="primary" @click="router.push('/competitions')">去竞赛广场</el-button>
          </div>
        </div>
      </template>
    </section>

    <!-- 板块二：作为队长 -->
    <section class="panel">
      <div class="panel__head">
        <div>
          <p class="kicker">AS CAPTAIN</p>
          <h2>作为队长</h2>
        </div>
        <span class="count">按队伍招新角色</span>
      </div>

      <div v-if="loading" class="skeleton" aria-busy="true" />

      <template v-else>
        <div v-if="captainTeams.length" class="captain-list">
          <article v-for="team in captainTeams" :key="team.teamId" class="comp-card">
            <header class="comp-head">
              <div class="comp-head__left">
                <router-link :to="`/teams/${team.teamId}`" class="comp-name">{{ team.teamName }}</router-link>
                <span class="comp-sub">{{ team.competitionName || '未关联竞赛' }}</span>
              </div>
              <div class="comp-tags">
                <span class="num-tag">{{ team.memberCount }}/{{ team.memberLimit }} 人</span>
                <span v-for="role in team.needRoles" :key="role" class="role">{{ role }}</span>
              </div>
            </header>

            <div v-if="team.candidates.length" class="member-list">
              <div v-for="member in team.candidates" :key="member.userId" class="member-row">
                <span class="avatar">{{ (member.name || '同').slice(0, 1) }}</span>
                <div class="member-body">
                  <div class="member-top">
                    <span class="member-name">{{ member.name }}</span>
                    <span class="member-meta">{{ member.major || '专业待补充' }}<template v-if="member.grade"> · {{ member.grade }}</template></span>
                    <span class="member-reason">{{ member.reason }}</span>
                  </div>
                  <div v-if="member.matchedRoles && member.matchedRoles.length" class="tags">
                    <span v-for="role in member.matchedRoles" :key="role" class="role role--matched">{{ role }}</span>
                  </div>
                  <div v-if="member.matchedSkills && member.matchedSkills.length" class="skills">
                    <span v-for="skill in member.matchedSkills" :key="skill" class="skill">{{ skill }}</span>
                  </div>
                </div>
                <div class="score score--sm" :class="scoreClass(member.score)">
                  <strong>{{ member.score }}</strong>
                  <span>匹配</span>
                </div>
                <FriendButton
                  :user-id="member.userId"
                  :relation="relationOf(member.userId)"
                  @sent="markSent"
                />
              </div>
            </div>

            <div v-else class="team-empty">
              暂无合适队员{{ team.needRoles.length ? '' : '，先补充招新角色' }}。
            </div>
          </article>
        </div>

        <div v-else class="empty">
          <Users :size="24" />
          <strong>你还没有正在招募的队伍</strong>
          <span>发布招募并设置招新角色后，这里会推荐合适的队员。</span>
          <div class="empty-ops">
            <el-button type="primary" @click="router.push('/recruitments/create')">发布招募</el-button>
          </div>
        </div>
      </template>
    </section>
  </main>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ChevronRight, Compass, Users } from 'lucide-vue-next'
import { getMatchCompetitions, getMatchMembers } from '@/api/matches'
import { getFriendRelations } from '@/api/friends'
import FriendButton from '@/components/FriendButton.vue'

const router = useRouter()

const loading = ref(true)
const competitions = ref([])
const captainTeams = ref([])
const profileSource = ref('RULE')
const profileSummary = ref('')
const relations = ref({})

const relationOf = (userId) => relations.value[userId] || 'NONE'

const markSent = (userId) => {
  relations.value = { ...relations.value, [userId]: 'PENDING_OUT' }
}

const loadRelations = async () => {
  const ids = new Set()
  competitions.value.forEach((comp) => {
    ;(comp.teams || []).forEach((team) => {
      if (team.leaderId) {
        ids.add(team.leaderId)
      }
    })
  })
  captainTeams.value.forEach((team) => {
    ;(team.candidates || []).forEach((member) => {
      if (member.userId) {
        ids.add(member.userId)
      }
    })
  })
  if (!ids.size) {
    return
  }
  try {
    const list = (await getFriendRelations([...ids])) || []
    const map = {}
    list.forEach((item) => {
      map[item.userId] = item.relation
    })
    relations.value = map
  } catch (e) {
    relations.value = {}
  }
}

const formatDate = (value) => (value ? String(value).slice(0, 10) : '不限')

const scoreClass = (score) => {
  if (score >= 80) return 'score--high'
  if (score >= 50) return 'score--mid'
  return 'score--low'
}

onMounted(async () => {
  try {
    const [compRes, memberRes] = await Promise.allSettled([
      getMatchCompetitions(),
      getMatchMembers()
    ])
    if (compRes.status === 'fulfilled') {
      const data = compRes.value || {}
      competitions.value = data.competitions || []
      profileSource.value = data.profileSource || 'RULE'
      profileSummary.value = data.profileSummary || ''
    }
    if (memberRes.status === 'fulfilled') {
      captainTeams.value = memberRes.value || []
    }
    await loadRelations()
  } finally {
    loading.value = false
  }
})
</script>

<style scoped>
.match-page {
  max-width: var(--container-max);
  margin: 0 auto;
  padding: var(--space-8) var(--space-6) var(--space-12);
}

.page-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-4);
  padding-bottom: var(--space-5);
  border-bottom: 1px solid var(--color-border);
}

.page-head h1 {
  margin: 0;
  font-family: var(--font-serif);
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
  font-weight: var(--weight-strong);
}

.head-ops {
  display: flex;
  align-items: center;
  gap: var(--space-3);
}

.mode-tag {
  padding: 0 8px;
  border: 1px solid var(--c-primary-300);
  border-radius: var(--radius-full);
  color: var(--color-primary);
  font-size: var(--text-xs);
}

.panel {
  margin-top: var(--space-8);
}

.panel__head {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: var(--space-4);
  padding-bottom: var(--space-3);
  border-bottom: 1px solid var(--color-border);
}

.kicker {
  margin: 0;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: 0.08em;
}

.panel__head h2 {
  margin: var(--space-1) 0 0;
  font-family: var(--font-serif);
  font-size: var(--text-lg);
  font-weight: var(--weight-strong);
}

.count {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.skeleton {
  height: 180px;
  margin-top: var(--space-4);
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

.comp-list,
.captain-list {
  display: flex;
  flex-direction: column;
  gap: var(--space-4);
  margin-top: var(--space-4);
}

.comp-card {
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  overflow: hidden;
  transition: border-color var(--dur-fast) var(--ease-out);
}

.comp-card:hover {
  border-color: var(--c-primary-300);
}

.comp-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-4);
  padding: var(--space-4) var(--space-5);
  border-bottom: 1px solid var(--color-border);
  background: var(--color-bg-muted);
}

.comp-head__left {
  display: flex;
  align-items: baseline;
  gap: var(--space-3);
  min-width: 0;
}

.comp-name {
  color: var(--color-text);
  font-family: var(--font-serif);
  font-size: var(--text-lg);
  font-weight: var(--weight-strong);
  text-decoration: none;
}

.comp-name:hover {
  color: var(--color-primary);
}

.comp-sub {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.comp-tags {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  flex-wrap: wrap;
}

.category {
  padding: 0 var(--space-2);
  border: 1px solid var(--c-primary-300);
  border-radius: var(--radius-full);
  color: var(--color-primary);
  font-size: var(--text-xs);
}

.num-tag {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.team-row {
  display: flex;
  align-items: stretch;
  gap: var(--space-4);
  padding: var(--space-4) var(--space-5);
  border-bottom: 1px solid var(--color-border);
}

.team-row:last-child {
  border-bottom: 0;
}

.score {
  flex: none;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  width: 60px;
  border-radius: var(--radius-sm);
  font-family: var(--font-mono);
}

.score strong {
  font-size: 20px;
  line-height: 1.1;
}

.score span {
  font-size: 10px;
}

.score--sm {
  width: 52px;
  align-self: center;
  padding: var(--space-2) 0;
}

.score--sm strong {
  font-size: 16px;
}

.score--high {
  background: var(--color-primary-soft);
  color: var(--color-primary);
}

.score--mid {
  background: var(--color-warning-soft);
  color: var(--color-warning);
}

.score--low {
  background: var(--color-bg-muted);
  color: var(--color-text-secondary);
}

.team-body {
  flex: 1;
  min-width: 0;
}

.team-top {
  display: flex;
  align-items: baseline;
  gap: var(--space-3);
  flex-wrap: wrap;
}

.team-link {
  color: var(--color-text);
  font-size: var(--text-md);
  font-weight: var(--weight-medium);
  text-decoration: none;
}

.team-link:hover {
  color: var(--color-primary);
}

.reason,
.member-reason {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.tags {
  display: flex;
  flex-wrap: wrap;
  gap: var(--space-2);
  margin-top: var(--space-2);
}

.role {
  padding: 1px 8px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-full);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  line-height: var(--leading-xs);
}

.role--matched {
  border-color: var(--c-primary-300);
  background: var(--color-primary-soft);
  color: var(--color-primary);
}

.meta {
  display: flex;
  flex-wrap: wrap;
  gap: var(--space-4);
  margin-top: var(--space-2);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.num {
  font-family: var(--font-mono);
}

.go {
  flex: none;
  display: inline-flex;
  align-items: center;
  gap: 2px;
  align-self: center;
  color: var(--color-primary);
  font-size: var(--text-sm);
  text-decoration: none;
}

.go:hover {
  text-decoration: underline;
}

.member-list {
  display: flex;
  flex-direction: column;
}

.member-row {
  display: flex;
  align-items: flex-start;
  gap: var(--space-3);
  padding: var(--space-4) var(--space-5);
  border-bottom: 1px solid var(--color-border);
}

.member-row:last-child {
  border-bottom: 0;
}

.avatar {
  flex: none;
  display: grid;
  place-items: center;
  width: 34px;
  height: 34px;
  border-radius: var(--radius-full);
  background: var(--color-primary-soft);
  color: var(--color-primary);
  font-size: var(--text-sm);
  font-weight: var(--weight-strong);
}

.member-body {
  flex: 1;
  min-width: 0;
}

.member-top {
  display: flex;
  align-items: baseline;
  gap: var(--space-3);
  flex-wrap: wrap;
}

.member-name {
  font-size: var(--text-md);
  font-weight: var(--weight-medium);
  color: var(--color-text);
}

.member-meta {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.skills {
  display: flex;
  flex-wrap: wrap;
  gap: var(--space-2);
  margin-top: var(--space-2);
}

.skill {
  padding: 1px 7px;
  background: var(--color-bg-muted);
  border-radius: var(--radius-xs);
  color: var(--color-text);
  font-size: var(--text-xs);
}

.team-empty {
  padding: var(--space-6) var(--space-5);
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  text-align: center;
}

.empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--space-2);
  margin-top: var(--space-4);
  padding: var(--space-10) var(--space-4);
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

@media (max-width: 720px) {
  .comp-head {
    align-items: flex-start;
    flex-direction: column;
  }

  .comp-head__left {
    flex-direction: column;
    gap: var(--space-1);
  }

  .team-row {
    flex-wrap: wrap;
  }
}
</style>
