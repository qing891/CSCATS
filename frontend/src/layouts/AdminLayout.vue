<template>
  <div class="admin-layout">
    <aside class="admin-sidebar">
      <div class="admin-brand">
        <span class="admin-brand__mark">竞</span>
        <span>竞遇 管理端</span>
      </div>
      <el-menu :default-active="route.path" router class="admin-menu">
        <el-menu-item index="/admin/dashboard">仪表盘</el-menu-item>
        <el-menu-item index="/admin/competitions">竞赛管理</el-menu-item>
        <el-menu-item index="/admin/tags">标签字典</el-menu-item>
        <el-menu-item index="/admin/teams">招募监控</el-menu-item>
        <el-menu-item index="/admin/users">用户管理</el-menu-item>
        <el-menu-item index="/admin/announcements">公告管理</el-menu-item>
        <el-menu-item index="/admin/logs">操作日志</el-menu-item>
      </el-menu>
    </aside>

    <div class="admin-body">
      <header class="admin-header">
        <span class="admin-header__title">{{ route.meta.title }}</span>
        <div class="admin-header__right">
          <router-link to="/notifications" class="admin-header__link">消息</router-link>
          <el-dropdown trigger="click" @command="handleCommand">
            <span class="admin-user">
              {{ user.realName || user.username || '管理员' }}
              <ChevronDown :size="14" />
            </span>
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
import { onMounted, ref } from 'vue'
import { useRoute } from 'vue-router'
import { ChevronDown } from 'lucide-vue-next'
import { getMe, logout } from '@/api/auth'

const route = useRoute()
const user = ref({})

onMounted(async () => {
  user.value = (await getMe()) || {}
})

const handleCommand = async (command) => {
  if (command === 'logout') {
    await logout()
    window.location.href = '/login.html'
  }
}
</script>

<style scoped>
.admin-layout {
  display: flex;
  min-height: 100vh;
  background: var(--color-bg-page);
}

.admin-sidebar {
  width: var(--sidebar-w);
  flex: 0 0 var(--sidebar-w);
  background: var(--c-neutral-900);
  color: #fff;
}

.admin-brand {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  height: var(--header-h);
  padding: 0 var(--space-5);
  font-size: var(--text-base);
  font-weight: var(--weight-medium);
  letter-spacing: 0.02em;
}

.admin-brand__mark {
  display: grid;
  place-items: center;
  width: 26px;
  height: 26px;
  border-radius: var(--radius-sm);
  background: var(--color-primary);
  font-family: var(--font-serif);
}

.admin-menu {
  border-right: none;
  background: transparent;
  --el-menu-bg-color: transparent;
  --el-menu-text-color: rgba(255, 255, 255, 0.72);
  --el-menu-hover-bg-color: rgba(255, 255, 255, 0.06);
  --el-menu-active-color: #fff;
}

.admin-menu :deep(.el-menu-item.is-active) {
  background: rgba(255, 255, 255, 0.08);
  border-left: 2px solid var(--c-primary-400);
}

.admin-body {
  flex: 1;
  min-width: 0;
  display: flex;
  flex-direction: column;
}

.admin-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: var(--header-h);
  padding: 0 var(--space-6);
  background: var(--color-bg-surface);
  border-bottom: 1px solid var(--color-border);
}

.admin-header__title {
  font-family: var(--font-serif);
  font-size: var(--text-lg);
}

.admin-header__right {
  display: flex;
  align-items: center;
  gap: var(--space-5);
}

.admin-header__link {
  color: var(--color-text-secondary);
  text-decoration: none;
  font-size: var(--text-base);
}

.admin-user {
  display: flex;
  align-items: center;
  gap: var(--space-1);
  cursor: pointer;
  outline: none;
}

.admin-main {
  flex: 1;
  padding: var(--space-6);
}

.admin-main :deep(.page-card) {
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
}
</style>
