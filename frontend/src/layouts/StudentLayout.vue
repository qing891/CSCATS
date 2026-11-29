<template>
  <div class="student-layout">
    <header class="student-header">
      <div class="student-header__inner">
        <router-link to="/competitions" class="brand">
          <span class="brand__mark">竞</span>
          <span class="brand__name">竞遇</span>
        </router-link>

        <nav class="nav">
          <router-link to="/competitions">竞赛广场</router-link>
          <router-link to="/recruitments">组队广场</router-link>
          <router-link to="/teams">我的队伍</router-link>
          <router-link to="/matches">智能匹配</router-link>
        </nav>

        <div class="actions">
          <router-link to="/notifications" class="icon-button" title="消息中心">
            <Bell :size="18" />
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
  </div>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { Bell, ChevronDown } from 'lucide-vue-next'
import { getMe, logout } from '@/api/auth'

const router = useRouter()
const user = ref({})

const avatarText = computed(() => {
  const name = user.value.realName || user.value.username || '同学'
  return name.slice(0, 1)
})

onMounted(async () => {
  user.value = (await getMe()) || {}
})

const handleCommand = async (command) => {
  if (command === 'logout') {
    await logout()
    window.location.href = '/login.html'
    return
  }
  const map = {
    profile: '/profile',
    applications: '/applications',
    favorites: '/favorites'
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
  gap: var(--space-2);
  text-decoration: none;
  color: var(--color-text);
}

.brand__mark {
  display: grid;
  place-items: center;
  width: 28px;
  height: 28px;
  border-radius: var(--radius-sm);
  background: var(--color-primary);
  color: #fff;
  font-family: var(--font-serif);
  font-weight: var(--weight-strong);
}

.brand__name {
  font-family: var(--font-latin);
  font-weight: var(--weight-strong);
  letter-spacing: 0.08em;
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
  display: grid;
  place-items: center;
  width: 32px;
  height: 32px;
  border-radius: var(--radius-sm);
  color: var(--color-text-secondary);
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
