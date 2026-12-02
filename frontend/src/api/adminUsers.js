import request from '@/utils/request'

export const listAdminUsers = (params) => request.get('/admin/users', { params })

export const updateUserStatus = (id, status) =>
  request.put(`/admin/users/${id}/status`, null, { params: { status } })

export const updateUserRole = (id, role) =>
  request.put(`/admin/users/${id}/role`, null, { params: { role } })
