import request from '@/utils/request'

export const getAdminCompetitions = (params) => request.get('/admin/competitions', { params })

export const getAdminCompetition = (id) => request.get(`/admin/competitions/${id}`)

export const createCompetition = (data) => request.post('/admin/competitions', data)

export const updateCompetition = (id, data) => request.put(`/admin/competitions/${id}`, data)

export const updateCompetitionStatus = (id, status) =>
  request.put(`/admin/competitions/${id}/status`, null, { params: { status } })
