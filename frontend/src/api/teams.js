import request from '@/utils/request'

export const listRecruitments = (params) => request.get('/teams', { params })

export const getMyTeams = () => request.get('/teams/my')

export const createTeam = (data) => request.post('/teams', data)

export const getTeam = (id) => request.get(`/teams/${id}`)
