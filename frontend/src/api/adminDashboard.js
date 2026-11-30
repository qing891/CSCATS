import request from '@/utils/request'

export const getAdminDashboard = () => request.get('/admin/dashboard')
