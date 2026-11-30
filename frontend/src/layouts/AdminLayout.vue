<template>
  <div class="admin-layout">
    <aside class="admin-sidebar">
      <router-link to="/admin/dashboard" class="admin-brand">
        <span class="admin-brand__logo">
          <img src="/brand/logo.png" alt="竞遇" />
        </span>
        <span class="admin-brand__sub">ADMIN CONSOLE</span>
      </router-link>

      <p class="admin-nav__label">运营</p>
      <nav class="admin-nav">
        <router-link
          v-for="item in navItems"
          :key="item.to"
          :to="item.to"
          class="admin-nav__item"
          :class="{ 'is-active': isActive(item.to) }"
        >
          <component :is="item.icon" :size="16" />
          <span>{{ item.label }}</span>
        </router-link>
      </nav>

      <el-dropdown trigger="click" class="admin-user-drop" @command="handleCommand">
        <button class="admin-user-card" type="button">
          <span class="admin-user-card__avatar">{{ avatarText }}</span>
          <span class="admin-user-card__meta">
            <strong>{{ displayName }}</strong>
            <small>ADMIN</small>
          </span>
          <ChevronRight :size="16" class="admin-user-card__arrow" />
        </button>
        <template #dropdown>
          <el-dropdown-menu>
            <el-dropdown-item command="logout">退出登录</el-dropdown-item>
          </el-dropdown-menu>
        </template>
      </el-dropdown>
    </aside>

    <div class="admin-body">
      <header class="admin-header">
        <div class="admin-crumb">
          管理端 <span>/</span> <b>{{ route.meta.title || '仪表盘' }}</b>
        </div>

        <div class="admin-tools">
          <label class="admin-search">
            <Search :size="15" />
            <input
              ref="searchRef"
              v-model="searchKeyword"
              type="text"
              inputmode="search"
              placeholder="搜索竞赛、队伍、用户"
              aria-label="搜索竞赛、队伍、用户"
              @keyup.enter="goSearch"
            />
            <kbd>/</kbd>
          </label>

          <button class="admin-icon-btn" type="button" title="通知" @click="showNotifications">
            <Bell :size="17" />
          </button>

          <el-dropdown trigger="click" @command="handleCommand">
            <button class="admin-account" type="button">
              <span class="admin-account__avatar">{{ avatarText }}</span>
              <span>{{ displayName }}</span>
              <ChevronDown :size="14" />
            </button>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="logout">退出登录</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </header>

      <main class="admin-main">
        <slot />
      </main>
    </div>
  </div>
</template>

<script setup>
import { computed, onBeforeUnmount, onMounted, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import {
  Bell,
  ChevronDown,
  ChevronRight,
  LayoutDashboard,
  Megaphone,
  ScrollText,
  Search,
  Tags,
  Trophy,
  User,
  Users
} from 'lucide-vue-next'
import { ElMessage } from 'element-plus'
import { getMe, logout } from '@/api/auth'

const route = useRoute()
const router = useRouter()
const user = ref({})
const searchKeyword = ref('')
const searchRef = ref(null)

const navItems = [
  { to: '/admin/dashboard', label: '仪表盘', icon: LayoutDashboard },
  { to: '/admin/competitions', label: '竞赛管理', icon: Trophy },
  { to: '/admin/tags', label: '标签字典', icon: Tags },
  { to: '/admin/teams', label: '招募监控', icon: Users },
  { to: '/admin/users', label: '用户管理', icon: User },
  { to: '/admin/announcements', label: '公告管理', icon: Megaphone },
  { to: '/admin/logs', label: '操作日志', icon: ScrollText }
]

const displayName = computed(() => user.value.realName || user.value.username || '管理员')
const avatarText = computed(() => displayName.value.slice(0, 1))

const isActive = (path) => route.path === path || route.path.startsWith(`${path}/`)

const goSearch = () => {
  const keyword = searchKeyword.value.trim()
  router.push({
    path: '/admin/competitions',
    query: keyword ? { keyword } : {}
  })
}

const showNotifications = () => {
  ElMessage.info('暂无新的系统通知')
}

const handleCommand = async (command) => {
  if (command === 'logout') {
    await logout()
    window.location.href = '/login.html'
  }
}

const isEditing = (target) => {
  if (!(target instanceof HTMLElement)) {
    return false
  }
  return ['INPUT', 'TEXTAREA', 'SELECT'].includes(target.tagName) || target.isContentEditable
}

const handleShortcut = (event) => {
  if (event.key === '/' && !isEditing(event.target)) {
    event.preventDefault()
    searchRef.value?.focus()
  }
}

onMounted(async () => {
  user.value = (await getMe()) || {}
  window.addEventListener('keydown', handleShortcut)
})

onBeforeUnmount(() => {
  window.removeEventListener('keydown', handleShortcut)
})
</script>

<style scoped>
.admin-layout {
  display: flex;
  min-height: 100vh;
  background: var(--c-neutral-100);
}

.admin-sidebar {
  position: sticky;
  top: 0;
  display: flex;
  flex-direction: column;
  width: var(--sidebar-w);
  height: 100vh;
  flex: 0 0 var(--sidebar-w);
  padding: var(--space-4);
  background: var(--c-primary-700);
  color: var(--c-neutral-0);
}

.admin-brand {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  gap: var(--space-2);
  padding: var(--space-2) var(--space-2) var(--space-4);
  border-bottom: 1px solid rgba(255, 255, 255, 0.16);
  text-decoration: none;
}

.admin-brand__logo {
  display: inline-flex;
  align-items: center;
  padding: var(--space-2) var(--space-3);
  border-radius: var(--radius-md);
  background: var(--c-neutral-0);
}

.admin-brand__logo img {
  display: block;
  width: auto;
  height: 30px;
}

.admin-brand__sub {
  color: rgba(255, 255, 255, 0.62);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: 0.12em;
}

.admin-nav__label {
  margin: var(--space-4) var(--space-2) var(--space-2);
  color: rgba(255, 255, 255, 0.5);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: 0.12em;
}

.admin-nav {
  display: flex;
  flex-direction: column;
  gap: var(--space-1);
}

.admin-nav__item {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  padding: var(--space-2);
  border-left: 2px solid transparent;
  border-radius: 0 var(--radius-sm) var(--radius-sm) 0;
  color: rgba(255, 255, 255, 0.72);
  text-decoration: none;
  font-size: var(--text-base);
  transition: background var(--dur-fast) var(--ease-out), color var(--dur-fast) var(--ease-out);
}

.admin-nav__item:hover {
  background: rgba(255, 255, 255, 0.1);
  color: var(--c-neutral-0);
}

.admin-nav__item.is-active {
  background: rgba(255, 255, 255, 0.14);
  border-left-color: var(--c-neutral-0);
  color: var(--c-neutral-0);
  font-weight: var(--weight-medium);
}

.admin-nav__item:focus-visible {
  outline: 2px solid var(--c-neutral-0);
  outline-offset: 2px;
}

.admin-user-drop {
  margin-top: auto;
  padding-top: var(--space-3);
  border-top: 1px solid rgba(255, 255, 255, 0.18);
}

.admin-user-card {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  width: 100%;
  padding: 0 var(--space-2);
  border: 0;
  background: transparent;
  color: var(--c-neutral-0);
  font-family: inherit;
  text-align: left;
  cursor: pointer;
}

.admin-user-card:focus-visible {
  outline: 2px solid var(--c-neutral-0);
  outline-offset: 2px;
  border-radius: var(--radius-sm);
}

.admin-user-card__avatar,
.admin-account__avatar {
  display: grid;
  place-items: center;
  flex: 0 0 auto;
  border-radius: var(--radius-full);
  background: var(--c-neutral-0);
  color: var(--color-primary);
  font-weight: var(--weight-strong);
}

.admin-user-card__avatar {
  width: 28px;
  height: 28px;
  font-size: var(--text-xs);
}

.admin-user-card__meta {
  display: flex;
  flex-direction: column;
  min-width: 0;
}

.admin-user-card__meta strong {
  overflow: hidden;
  font-size: var(--text-xs);
  font-weight: var(--weight-regular);
  text-overflow: ellipsis;
  white-space: nowrap;
}

.admin-user-card__meta small {
  color: rgba(255, 255, 255, 0.56);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: 0.08em;
}

.admin-user-card__arrow {
  margin-left: auto;
  opacity: 0.72;
}

.admin-body {
  display: flex;
  flex: 1;
  flex-direction: column;
  min-width: 0;
}

.admin-header {
  position: sticky;
  top: 0;
  z-index: 10;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-4);
  height: 52px;
  padding: 0 var(--space-6);
  background: var(--c-neutral-100);
  border-bottom: 1px solid var(--color-border);
}

.admin-crumb {
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

.admin-crumb span {
  margin: 0 var(--space-1);
}

.admin-crumb b {
  color: var(--color-text);
  font-weight: var(--weight-medium);
}

.admin-tools {
  display: flex;
  align-items: center;
  gap: var(--space-2);
}

.admin-search {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  width: 220px;
  height: 32px;
  padding: 0 var(--space-2);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
  background: var(--color-bg-surface);
  color: var(--color-text-disabled);
  transition: border-color var(--dur-fast) var(--ease-out), box-shadow var(--dur-fast) var(--ease-out);
}

.admin-search:focus-within {
  border-color: var(--color-primary);
  box-shadow: var(--ring-focus);
  color: var(--color-text);
}

.admin-search input {
  flex: 1;
  min-width: 0;
  border: 0;
  outline: 0;
  background: transparent;
  color: var(--color-text);
  font: inherit;
  font-size: var(--text-sm);
}

.admin-search input::placeholder {
  color: var(--color-text-disabled);
}

.admin-search kbd {
  padding: 0 var(--space-1);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-xs);
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  line-height: 16px;
}

.admin-icon-btn {
  display: grid;
  place-items: center;
  width: 32px;
  height: 32px;
  border: 1px solid transparent;
  border-radius: var(--radius-sm);
  background: transparent;
  color: var(--color-text-secondary);
  cursor: pointer;
}

.admin-icon-btn:hover {
  border-color: var(--color-border);
  color: var(--color-text);
}

.admin-icon-btn:focus-visible,
.admin-account:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 2px;
}

.admin-account {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  height: 32px;
  padding: 0 var(--space-2);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
  background: var(--color-bg-surface);
  color: var(--color-text);
  font-family: inherit;
  font-size: var(--text-xs);
  cursor: pointer;
}

.admin-account__avatar {
  width: 20px;
  height: 20px;
  background: var(--color-primary-soft);
  font-size: var(--text-xs);
}

.admin-account svg {
  color: var(--color-text-secondary);
}

.admin-main {
  flex: 1;
  padding: var(--space-6);
  background: var(--c-neutral-100);
}

.admin-main :deep(.page-card) {
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
}

@media (max-width: 1100px) {
  .admin-search {
    width: 170px;
  }

  .admin-crumb {
    font-size: var(--text-xs);
  }
}
</style>
