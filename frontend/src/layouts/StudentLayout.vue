<template>
  <div class="student-layout">
    <header class="student-header">
      <div class="student-header__inner">
        <router-link to="/competitions" class="brand" aria-label="竞遇">
          <img class="brand__logo" src="/brand/logo.png" alt="竞遇" />
        </router-link>

        <nav class="nav">
          <router-link to="/competitions">竞赛广场</router-link>
          <router-link to="/recruitments">组队广场</router-link>
          <router-link to="/teams">我的队伍</router-link>
          <router-link to="/matches">智能匹配</router-link>
          <router-link to="/announcements">公告</router-link>
        </nav>

        <div class="actions">
          <router-link to="/friends" class="icon-button" title="好友私聊">
            <MessageCircle :size="18" />
            <span v-if="friendUnread > 0" class="notif-badge">{{ friendUnread > 99 ? '99+' : friendUnread }}</span>
          </router-link>
          <router-link to="/notifications" class="icon-button" title="消息中心">
            <Bell :size="18" />
            <span v-if="unreadCount > 0" class="notif-badge">{{ unreadCount > 99 ? '99+' : unreadCount }}</span>
          </router-link>
          <el-dropdown trigger="click" @command="handleCommand">
            <span class="user">
              <span class="user__avatar">{{ avatarText }}</span>
              <span class="user__name">{{ user.realName || user.username || '同学' }}</span>
              <ChevronDown :size="14" />
            </span>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="profile">个人档案</el-dropdown-item>
                <el-dropdown-item command="applications">我的申请</el-dropdown-item>
                <el-dropdown-item command="favorites">我的收藏</el-dropdown-item>
                <el-dropdown-item command="friends">我的好友</el-dropdown-item>
                <el-dropdown-item divided command="logout">退出登录</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </div>
    </header>

    <main class="student-main">
      <slot />
    </main>

    <AssistantFloat />
  </div>
</template>

<script setup>
import { computed, onBeforeUnmount, onMounted, ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { Bell, ChevronDown, MessageCircle } from 'lucide-vue-next'
import { getMe, logout } from '@/api/auth'
import { getUnreadCount } from '@/api/notifications'
import { getFriendUnread } from '@/api/friends'
import AssistantFloat from '@/components/AssistantFloat.vue'

const route = useRoute()
const router = useRouter()
const user = ref({})
const unreadCount = ref(0)
const friendUnread = ref(0)
let unreadTimer = null

const avatarText = computed(() => {
  const name = user.value.realName || user.value.username || '同学'
  return name.slice(0, 1)
})

const loadFriendUnread = async () => {
  try {
    const data = await getFriendUnread()
    friendUnread.value = data ? data.total || 0 : 0
  } catch (e) {
    friendUnread.value = 0
  }
}

const loadUnread = async () => {
  try {
    unreadCount.value = (await getUnreadCount()) || 0
  } catch (e) {
    unreadCount.value = 0
  }
  await loadFriendUnread()
}

onMounted(async () => {
  user.value = (await getMe()) || {}
  await loadUnread()
  unreadTimer = setInterval(() => {
    if (!document.hidden) {
      loadUnread()
    }
  }, 20000)
  window.addEventListener('friend-unread-refresh', loadFriendUnread)
})

onBeforeUnmount(() => {
  clearInterval(unreadTimer)
  window.removeEventListener('friend-unread-refresh', loadFriendUnread)
})

watch(() => route.path, loadUnread)

const handleCommand = async (command) => {
  if (command === 'logout') {
    await logout()
    window.location.href = '/login.html'
    return
  }
  const map = {
    profile: '/profile',
    applications: '/applications',
    favorites: '/favorites',
    friends: '/friends'
  }
  router.push(map[command])
}
</script>

<style scoped>
.student-layout {
  min-height: 100vh;
  background: var(--color-bg-page);
}

.student-header {
  position: sticky;
  top: 0;
  z-index: 20;
  height: var(--header-h);
  background: rgba(255, 255, 255, 0.92);
  border-bottom: 1px solid var(--color-border);
  backdrop-filter: blur(8px);
}

.student-header__inner {
  display: flex;
  align-items: center;
  gap: var(--space-8);
  max-width: var(--container-max);
  height: 100%;
  margin: 0 auto;
  padding: 0 var(--space-6);
}

.brand {
  display: flex;
  align-items: center;
  text-decoration: none;
  border-radius: var(--radius-xs);
}

.brand__logo {
  display: block;
  height: 32px;
  width: auto;
}

.brand:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 3px;
}

.nav {
  display: flex;
  gap: var(--space-6);
  flex: 1;
}

.nav a {
  padding: 6px 2px;
  color: var(--color-text-secondary);
  text-decoration: none;
  font-size: var(--text-base);
  border-bottom: 2px solid transparent;
  transition: color var(--dur-fast) var(--ease-out),
    border-color var(--dur-fast) var(--ease-out);
}

.nav a:hover {
  color: var(--color-text);
}

.nav a.router-link-active {
  color: var(--color-primary);
  border-bottom-color: var(--color-primary);
}

.actions {
  display: flex;
  align-items: center;
  gap: var(--space-4);
}

.icon-button {
  position: relative;
  display: grid;
  place-items: center;
  width: 32px;
  height: 32px;
  border-radius: var(--radius-sm);
  color: var(--color-text-secondary);
}

.notif-badge {
  position: absolute;
  top: -3px;
  right: -5px;
  min-width: 16px;
  height: 16px;
  padding: 0 4px;
  border: 2px solid var(--color-bg-surface);
  border-radius: var(--radius-full);
  background: var(--c-danger);
  color: #fff;
  font-family: var(--font-mono);
  font-size: 10px;
  line-height: 12px;
  text-align: center;
}

.icon-button:hover {
  background: var(--color-bg-muted);
  color: var(--color-text);
}

.user {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  cursor: pointer;
  color: var(--color-text);
  outline: none;
}

.user__avatar {
  display: grid;
  place-items: center;
  width: 28px;
  height: 28px;
  border-radius: var(--radius-full);
  background: var(--color-primary-soft);
  color: var(--color-primary);
  font-size: var(--text-sm);
  font-weight: var(--weight-strong);
}

.user__name {
  font-size: var(--text-base);
}

.student-main {
  min-height: calc(100vh - var(--header-h));
}
</style>
