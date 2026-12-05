import { createRouter, createWebHistory } from 'vue-router'
import { getMe } from '@/api/auth'
import Placeholder from '@/views/Placeholder.vue'

// 路由级懒加载：各页面独立分包，ECharts 等重依赖随页面按需加载
const AdminDashboard = () => import('@/views/AdminDashboard.vue')
const AdminCompetitions = () => import('@/views/AdminCompetitions.vue')
const RecruitmentCreate = () => import('@/views/RecruitmentCreate.vue')
const RecruitmentSquare = () => import('@/views/RecruitmentSquare.vue')
const RecruitmentDetail = () => import('@/views/RecruitmentDetail.vue')
const Applications = () => import('@/views/Applications.vue')
const MyTeams = () => import('@/views/MyTeams.vue')
const AdminTags = () => import('@/views/AdminTags.vue')
const CompetitionSquare = () => import('@/views/CompetitionSquare.vue')
const CompetitionDetail = () => import('@/views/CompetitionDetail.vue')
const Profile = () => import('@/views/Profile.vue')
const Notifications = () => import('@/views/Notifications.vue')
const Friends = () => import('@/views/Friends.vue')
const Favorites = () => import('@/views/Favorites.vue')
const Matches = () => import('@/views/Matches.vue')
const AdminTeams = () => import('@/views/AdminTeams.vue')
const AdminUsers = () => import('@/views/AdminUsers.vue')
const AdminLogs = () => import('@/views/AdminLogs.vue')
const AdminAnnouncements = () => import('@/views/AdminAnnouncements.vue')
const Announcements = () => import('@/views/Announcements.vue')
const AnnouncementDetail = () => import('@/views/AnnouncementDetail.vue')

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
  { path: '/friends', component: Friends, meta: { layout: 'student', title: '好友与私聊' } },
  { path: '/announcements', component: Announcements, meta: { layout: 'student', title: '公告' } },
  { path: '/announcements/:id', component: AnnouncementDetail, meta: { layout: 'student', title: '公告详情' } },

  // 管理端
  { path: '/admin', redirect: '/admin/dashboard' },
  { path: '/admin/dashboard', component: AdminDashboard, meta: { layout: 'admin', role: 'ADMIN', title: '仪表盘' } },
  { path: '/admin/competitions', component: AdminCompetitions, meta: { layout: 'admin', role: 'ADMIN', title: '竞赛管理' } },
  { path: '/admin/tags', component: AdminTags, meta: { layout: 'admin', role: 'ADMIN', title: '标签管理' } },
  { path: '/admin/teams', component: AdminTeams, meta: { layout: 'admin', role: 'ADMIN', title: '队伍管理' } },
  { path: '/admin/users', component: AdminUsers, meta: { layout: 'admin', role: 'ADMIN', title: '用户管理' } },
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
