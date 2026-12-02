<template>
  <main class="notif-page">
    <header class="page-head">
      <h1>消息中心</h1>
      <div class="head-ops">
        <div class="tabs" role="tablist">
          <button
            type="button"
            role="tab"
            :aria-selected="tab === 'all'"
            :class="{ 'is-active': tab === 'all' }"
            @click="tab = 'all'"
          >
            全部
          </button>
          <button
            type="button"
            role="tab"
            :aria-selected="tab === 'unread'"
            :class="{ 'is-active': tab === 'unread' }"
            @click="tab = 'unread'"
          >
            未读
            <span v-if="unreadCount" class="count">{{ unreadCount }}</span>
          </button>
        </div>
        <el-button :disabled="!unreadCount" @click="readAll">全部已读</el-button>
      </div>
    </header>

    <div v-if="loading" class="skeleton" aria-busy="true" />

    <template v-else>
      <section v-if="visible.length" class="list">
        <article
          v-for="item in visible"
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
              <span class="type">{{ item.typeLabel }}</span>
              <span class="time">{{ formatTime(item.createdAt) }}</span>
            </div>
            <h2 class="title">{{ item.title }}</h2>
            <p v-if="item.content" class="content">{{ item.content }}</p>
          </div>
          <ChevronRight :size="16" class="arrow" />
        </article>
      </section>

      <section v-else class="empty">
        <BellOff :size="26" />
        <strong>{{ tab === 'unread' ? '没有未读消息' : '暂时没有消息' }}</strong>
        <span>{{
          tab === 'unread' ? '有新动态时会在这里提醒你。' : '申请、审批结果与提醒会出现在这里。'
        }}</span>
      </section>
    </template>
  </main>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { BellOff, ChevronRight } from 'lucide-vue-next'
import {
  listNotifications,
  markAllNotificationsRead,
  markNotificationRead
} from '@/api/notifications'

const router = useRouter()

const loading = ref(true)
const tab = ref('all')
const items = ref([])

const unreadCount = computed(() => items.value.filter((item) => item.isRead === 0).length)
const visible = computed(() =>
  tab.value === 'unread' ? items.value.filter((item) => item.isRead === 0) : items.value
)

const formatTime = (value) => (value ? String(value).slice(0, 16).replace('T', ' ') : '')

const load = async () => {
  loading.value = true
  try {
    items.value = (await listNotifications()) || []
  } finally {
    loading.value = false
  }
}

const open = async (item) => {
  if (item.isRead === 0) {
    try {
      await markNotificationRead(item.id)
      item.isRead = 1
    } catch (e) {
      // 标记失败不阻断跳转
    }
  }
  if (item.link) {
    router.push(item.link)
  }
}

const readAll = async () => {
  await markAllNotificationsRead()
  items.value = items.value.map((item) => ({ ...item, isRead: 1 }))
  ElMessage.success('已全部标记为已读')
}

onMounted(load)
</script>

<style scoped>
.notif-page {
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

.type {
  padding: 0 var(--space-2);
  border: 1px solid var(--c-primary-300);
  border-radius: var(--radius-full);
  color: var(--color-primary);
  font-size: var(--text-xs);
}

.time {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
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

.content {
  margin: var(--space-1) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  line-height: 1.7;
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

@media (max-width: 720px) {
  .page-head {
    align-items: flex-start;
    flex-direction: column;
  }
}
</style>
