import request from '@/utils/request'

export const listAdminTeams = (params) => request.get('/admin/teams', { params })

export const getAdminTeam = (id) => request.get(`/admin/teams/${id}`)

export const dissolveTeam = (id) => request.put(`/admin/teams/${id}/dissolve`)
