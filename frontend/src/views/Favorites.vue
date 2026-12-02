<template>
  <main class="fav-page">
    <header class="page-head">
      <h1>我的收藏</h1>
      <span v-if="items.length" class="total">共 {{ items.length }} 场竞赛</span>
    </header>

    <div v-if="loading" class="skeleton" aria-busy="true" />

    <template v-else>
      <section v-if="items.length" class="grid">
        <article v-for="item in items" :key="item.competitionId" class="card">
          <div class="card__top">
            <span class="status" :class="statusClass(item.signupStatus)">{{ item.signupStatusLabel }}</span>
            <button class="remove" type="button" @click="remove(item)">
              <HeartOff :size="14" />
              <span>取消收藏</span>
            </button>
          </div>

          <router-link :to="`/competitions/${item.competitionId}`" class="card__link">
            <h2 class="name">{{ item.name }}</h2>
            <p class="org">{{ item.organizer || '主办方待补充' }}</p>
          </router-link>

          <div class="card__foot">
            <span class="label">报名截止</span>
            <span class="value num">{{ formatDateTime(item.signupEnd) }}</span>
          </div>
        </article>
      </section>

      <section v-else class="empty">
        <Heart :size="26" />
        <strong>还没有收藏竞赛</strong>
        <span>在竞赛详情页点击「收藏竞赛」，方便随时回看报名时间。</span>
        <el-button type="primary" @click="router.push('/competitions')">去竞赛广场</el-button>
      </section>
    </template>
  </main>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { Heart, HeartOff } from 'lucide-vue-next'
import { listFavorites, removeFavorite } from '@/api/favorites'

const router = useRouter()

const loading = ref(true)
const items = ref([])

const formatDateTime = (value) => (value ? String(value).slice(0, 16).replace('T', ' ') : '待公布')

const statusClass = (status) => ({
  'status--open': status === 'OPEN',
  'status--soon': status === 'CLOSING_SOON',
  'status--pending': status === 'PENDING' || status === 'NOT_STARTED',
  'status--closed': status === 'CLOSED'
})

const load = async () => {
  loading.value = true
  try {
    items.value = (await listFavorites()) || []
  } finally {
    loading.value = false
  }
}

const remove = async (item) => {
  await removeFavorite(item.competitionId)
  items.value = items.value.filter((row) => row.competitionId !== item.competitionId)
  ElMessage.success('已取消收藏')
}

onMounted(load)
</script>

<style scoped>
.fav-page {
  max-width: var(--container-max);
  margin: 0 auto;
  padding: var(--space-8) var(--space-6) var(--space-12);
}

.page-head {
  display: flex;
  align-items: baseline;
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

.total {
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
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

.grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: var(--space-4);
  margin-top: var(--space-5);
}

.card {
  display: flex;
  flex-direction: column;
  padding: var(--space-5);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  transition: border-color var(--dur-fast) var(--ease-out),
    transform var(--dur-fast) var(--ease-out);
}

.card:hover {
  border-color: var(--c-primary-300);
  transform: translateY(-2px);
}

.card__top {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-2);
}

.status {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  padding: 2px 8px;
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
}

.status::before {
  content: '';
  width: 5px;
  height: 5px;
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

.remove {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  padding: 2px 6px;
  border: 0;
  border-radius: var(--radius-xs);
  background: transparent;
  color: var(--color-text-secondary);
  font-family: inherit;
  font-size: var(--text-xs);
  cursor: pointer;
  transition: color var(--dur-fast) var(--ease-out);
}

.remove:hover {
  color: var(--c-danger);
}

.remove:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 2px;
}

.card__link {
  flex: 1;
  margin-top: var(--space-3);
  text-decoration: none;
}

.name {
  margin: 0;
  color: var(--color-text);
  font-family: var(--font-serif);
  font-size: var(--text-md);
  font-weight: var(--weight-strong);
  line-height: 1.5;
  transition: color var(--dur-fast) var(--ease-out);
}

.card__link:hover .name {
  color: var(--color-primary);
}

.org {
  margin: var(--space-1) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

.card__foot {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-2);
  margin-top: var(--space-4);
  padding-top: var(--space-3);
  border-top: 1px dashed var(--color-border);
  font-size: var(--text-xs);
}

.label {
  color: var(--color-text-secondary);
}

.value {
  color: var(--color-text);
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

@media (max-width: 1100px) {
  .grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 720px) {
  .grid {
    grid-template-columns: minmax(0, 1fr);
  }
}
</style>
