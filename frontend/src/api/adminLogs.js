import request from '@/utils/request'

export const listAdminLogs = (params) => request.get('/admin/logs', { params })
