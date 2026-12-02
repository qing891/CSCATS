import request from '@/utils/request'

export const listAdminAnnouncements = (params) => request.get('/admin/announcements', { params })

export const createAnnouncement = (data) => request.post('/admin/announcements', data)

export const updateAnnouncement = (id, data) => request.put(`/admin/announcements/${id}`, data)

export const updateAnnouncementStatus = (id, status) =>
  request.put(`/admin/announcements/${id}/status`, null, { params: { status } })

export const updateAnnouncementTop = (id, isTop) =>
  request.put(`/admin/announcements/${id}/top`, null, { params: { isTop } })

export const deleteAnnouncement = (id) => request.delete(`/admin/announcements/${id}`)
