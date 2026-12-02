<template>
  <main class="announcement-page">
    <header class="page-head">
      <div>
        <p class="kicker">ANNOUNCEMENTS</p>
        <h1>公告</h1>
      </div>
      <span class="total">共 {{ total }} 条</span>
    </header>

    <div v-if="loading" class="skeleton" aria-busy="true" />

    <template v-else>
      <section v-if="items.length" class="list">
        <article
          v-for="item in items"
          :key="item.id"
          class="card"
          :class="{ 'is-unread': item.isRead === 0 }"
          role="button"
          tabindex="0"
          @click="open(item)"
          @keydown.enter="open(item)"
        >
          <span class="dot" :class="{ 'is-on': item.isRead === 0 }" aria-hidden="true" />
          <div class="card__body">
            <div class="card__top">
              <span class="tags">
                <span v-if="item.isTop === 1" class="top-tag">置顶</span>
                <span v-if="item.category" class="category">{{ item.category }}</span>
              </span>
              <span class="time">{{ formatTime(item.createdAt) }}</span>
            </div>
            <h2 class="title">{{ item.title }}</h2>
            <p v-if="item.summary" class="summary">{{ item.summary }}</p>
          </div>
          <ChevronRight :size="16" class="arrow" />
        </article>
      </section>

      <section v-else class="empty">
        <Megaphone :size="26" />
        <strong>暂时没有公告</strong>
        <span>平台公告与竞赛通知会在这里发布。</span>
      </section>
    </template>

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
  </main>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ChevronRight, Megaphone } from 'lucide-vue-next'
import { listAnnouncements } from '@/api/announcements'

const router = useRouter()

const loading = ref(true)
const items = ref([])
const total = ref(0)

const query = reactive({ page: 1, size: 10 })

const load = async () => {
  loading.value = true
  try {
    const data = await listAnnouncements({ ...query })
    items.value = data.records || []
    total.value = data.total || 0
  } finally {
    loading.value = false
  }
}

const open = (item) => {
  router.push(`/announcements/${item.id}`)
}

const formatTime = (value) => (value ? String(value).slice(0, 16).replace('T', ' ') : '')

onMounted(load)
</script>

<style scoped>
.announcement-page {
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

.total {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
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
  gap: var(--space-2);
  margin-top: var(--space-5);
}

.card {
  display: flex;
  align-items: flex-start;
  gap: var(--space-3);
  padding: var(--space-4) var(--space-5);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  cursor: pointer;
  transition: border-color var(--dur-fast) var(--ease-out),
    background var(--dur-fast) var(--ease-out);
}

.card:hover {
  border-color: var(--c-primary-300);
}

.card:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 2px;
}

.card.is-unread {
  border-left: 3px solid var(--color-primary);
}

.dot {
  flex: none;
  width: 7px;
  height: 7px;
  margin-top: 7px;
  border-radius: var(--radius-full);
  background: transparent;
}

.dot.is-on {
  background: var(--c-danger);
}

.card__body {
  flex: 1;
  min-width: 0;
}

.card__top {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-3);
}

.tags {
  display: flex;
  align-items: center;
  gap: var(--space-2);
}

.category {
  padding: 0 var(--space-2);
  border: 1px solid var(--c-primary-300);
  border-radius: var(--radius-full);
  color: var(--color-primary);
  font-size: var(--text-xs);
}

.top-tag {
  padding: 0 6px;
  border-radius: var(--radius-xs);
  background: var(--color-primary-soft);
  color: var(--color-primary);
  font-size: 10px;
}

.time {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  white-space: nowrap;
}

.title {
  margin: var(--space-2) 0 0;
  color: var(--color-text);
  font-size: var(--text-md);
  font-weight: var(--weight-medium);
}

.card.is-unread .title {
  font-weight: var(--weight-strong);
}

.summary {
  margin: var(--space-1) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  line-height: 1.7;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.arrow {
  flex: none;
  margin-top: var(--space-4);
  color: var(--color-text-disabled);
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

.pager {
  display: flex;
  justify-content: flex-end;
  margin-top: var(--space-5);
}

@media (max-width: 720px) {
  .page-head {
    align-items: flex-start;
    flex-direction: column;
  }
}
</style>
