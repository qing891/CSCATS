import { createRouter, createWebHistory } from 'vue-router'
import { getMe } from '@/api/auth'
import Placeholder from '@/views/Placeholder.vue'
import AdminDashboard from '@/views/AdminDashboard.vue'
import AdminCompetitions from '@/views/AdminCompetitions.vue'
import RecruitmentCreate from '@/views/RecruitmentCreate.vue'
import RecruitmentSquare from '@/views/RecruitmentSquare.vue'
import RecruitmentDetail from '@/views/RecruitmentDetail.vue'
import Applications from '@/views/Applications.vue'
import MyTeams from '@/views/MyTeams.vue'
import AdminTags from '@/views/AdminTags.vue'
import CompetitionSquare from '@/views/CompetitionSquare.vue'
import CompetitionDetail from '@/views/CompetitionDetail.vue'
import Profile from '@/views/Profile.vue'
import Notifications from '@/views/Notifications.vue'
import Favorites from '@/views/Favorites.vue'
import Matches from '@/views/Matches.vue'
import AdminTeams from '@/views/AdminTeams.vue'
import AdminUsers from '@/views/AdminUsers.vue'
import AdminLogs from '@/views/AdminLogs.vue'
import AdminAnnouncements from '@/views/AdminAnnouncements.vue'
import Announcements from '@/views/Announcements.vue'
import AnnouncementDetail from '@/views/AnnouncementDetail.vue'

const routes = [
  { path: '/', redirect: '/competitions' },

  // 学生端
  { path: '/competitions', component: CompetitionSquare, meta: { layout: 'student', title: '竞赛广场' } },
  { path: '/competitions/:id', component: CompetitionDetail, meta: { layout: 'student', title: '竞赛详情' } },
  { path: '/recruitments', component: RecruitmentSquare, meta: { layout: 'student', title: '组队广场' } },
  { path: '/recruitments/create', component: RecruitmentCreate, meta: { layout: 'student', title: '发布招募' } },
  { path: '/recruitments/:id', component: RecruitmentDetail, meta: { layout: 'student', title: '招募详情' } },
  { path: '/teams', component: MyTeams, meta: { layout: 'student', title: '我的队伍' } },
  { path: '/teams/:id', component: RecruitmentDetail, meta: { layout: 'student', title: '队伍详情' } },
  { path: '/applications', component: Applications, meta: { layout: 'student', title: '我的申请' } },
  { path: '/favorites', component: Favorites, meta: { layout: 'student', title: '我的收藏' } },
  { path: '/matches', component: Matches, meta: { layout: 'student', title: '智能匹配' } },
  { path: '/profile', component: Profile, meta: { layout: 'student', title: '个人档案' } },
  { path: '/notifications', component: Notifications, meta: { layout: 'student', title: '消息中心' } },
  { path: '/announcements', component: Announcements, meta: { layout: 'student', title: '公告' } },
  { path: '/announcements/:id', component: AnnouncementDetail, meta: { layout: 'student', title: '公告详情' } },

  // 管理端
  { path: '/admin', redirect: '/admin/dashboard' },
  { path: '/admin/dashboard', component: AdminDashboard, meta: { layout: 'admin', role: 'ADMIN', title: '仪表盘' } },
  { path: '/admin/competitions', component: AdminCompetitions, meta: { layout: 'admin', role: 'ADMIN', title: '竞赛管理' } },
  { path: '/admin/tags', component: AdminTags, meta: { layout: 'admin', role: 'ADMIN', title: '标签管理' } },
  { path: '/admin/teams', component: AdminTeams, meta: { layout: 'admin', role: 'ADMIN', title: '队伍管理' } },
  { path: '/admin/teams/:id', component: Placeholder, meta: { layout: 'admin', role: 'ADMIN', title: '队伍详情' } },
  { path: '/admin/users', component: AdminUsers, meta: { layout: 'admin', role: 'ADMIN', title: '用户管理' } },
  { path: '/admin/users/:id', component: Placeholder, meta: { layout: 'admin', role: 'ADMIN', title: '用户详情' } },
  { path: '/admin/announcements', component: AdminAnnouncements, meta: { layout: 'admin', role: 'ADMIN', title: '公告管理' } },
  { path: '/admin/logs', component: AdminLogs, meta: { layout: 'admin', role: 'ADMIN', title: '操作日志' } },

  { path: '/403', component: Placeholder, meta: { layout: 'student', title: '无权限访问' } },
  { path: '/:pathMatch(.*)*', component: Placeholder, meta: { layout: 'student', title: '页面不存在' } }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach(async (to) => {
  try {
    const user = await getMe()
    if (!user) {
      window.location.href = '/login.html'
      return false
    }
    if (to.meta.role && to.meta.role !== user.role) {
      return '/403'
    }
    return true
  } catch (e) {
    return false
  }
})

export default router
