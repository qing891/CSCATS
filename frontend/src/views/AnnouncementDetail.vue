<template>
  <main class="announcement-detail">
    <router-link to="/announcements" class="back">
      <ArrowLeft :size="15" />
      返回公告列表
    </router-link>

    <div v-if="loading" class="skeleton" aria-busy="true" />

    <section v-else-if="!item" class="empty">
      <Megaphone :size="26" />
      <strong>公告不存在或已撤回</strong>
      <span>该公告可能已被管理员撤回。</span>
    </section>

    <article v-else class="sheet">
      <div class="meta">
        <span v-if="item.isTop === 1" class="top-tag">置顶</span>
        <span v-if="item.category" class="category">{{ item.category }}</span>
        <span class="time">发布于 {{ formatTime(item.createdAt) }}</span>
      </div>
      <h1>{{ item.title }}</h1>
      <div class="divider" aria-hidden="true"></div>
      <div class="content">{{ item.content }}</div>
      <p v-if="item.updatedAt && item.updatedAt !== item.createdAt" class="updated">
        最近更新：{{ formatTime(item.updatedAt) }}
      </p>
    </article>
  </main>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { useRoute } from 'vue-router'
import { ArrowLeft, Megaphone } from 'lucide-vue-next'
import { getAnnouncement } from '@/api/announcements'

const route = useRoute()

const loading = ref(true)
const item = ref(null)

const formatTime = (value) => (value ? String(value).slice(0, 16).replace('T', ' ') : '')

onMounted(async () => {
  try {
    item.value = await getAnnouncement(route.params.id)
  } catch (e) {
    item.value = null
  } finally {
    loading.value = false
  }
})
</script>

<style scoped>
.announcement-detail {
  max-width: 820px;
  margin: 0 auto;
  padding: var(--space-8) var(--space-6) var(--space-12);
}

.back {
  display: inline-flex;
  align-items: center;
  gap: var(--space-1);
  margin-bottom: var(--space-5);
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  text-decoration: none;
  transition: color var(--dur-fast) var(--ease-out);
}

.back:hover {
  color: var(--color-primary);
}

.skeleton {
  height: 320px;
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

.sheet {
  padding: var(--space-8) var(--space-10);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
}

.meta {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  flex-wrap: wrap;
}

.top-tag {
  padding: 0 6px;
  border-radius: var(--radius-xs);
  background: var(--color-primary-soft);
  color: var(--color-primary);
  font-size: var(--text-xs);
}

.category {
  padding: 0 var(--space-2);
  border: 1px solid var(--c-primary-300);
  border-radius: var(--radius-full);
  color: var(--color-primary);
  font-size: var(--text-xs);
}

.time {
  margin-left: auto;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.sheet h1 {
  margin: var(--space-4) 0 0;
  font-family: var(--font-serif);
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
  font-weight: var(--weight-strong);
  color: var(--color-text);
}

.divider {
  height: 1px;
  margin: var(--space-5) 0;
  background: var(--color-border);
}

.content {
  color: var(--color-text);
  font-size: var(--text-base);
  line-height: 1.9;
  white-space: pre-wrap;
  word-break: break-word;
}

.updated {
  margin: var(--space-6) 0 0;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--space-2);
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

@media (max-width: 720px) {
  .sheet {
    padding: var(--space-6) var(--space-5);
  }

  .time {
    margin-left: 0;
  }
}
</style>
