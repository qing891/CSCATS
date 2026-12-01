import request from '@/utils/request'

export const listAdminTags = (params) => request.get('/admin/tags', { params })

export const createTag = (data) => request.post('/admin/tags', data)

export const updateTag = (id, data) => request.put(`/admin/tags/${id}`, data)

export const updateTagStatus = (id, status) => request.put(`/admin/tags/${id}/status?status=${status}`)

export const deleteTag = (id) => request.delete(`/admin/tags/${id}`)
