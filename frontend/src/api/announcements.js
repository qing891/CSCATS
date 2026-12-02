import request from '@/utils/request'

export const listAnnouncements = (params) => request.get('/announcements', { params })

export const getAnnouncement = (id) => request.get(`/announcements/${id}`)
