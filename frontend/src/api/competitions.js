import request from '@/utils/request'

export const listCompetitions = (params) => request.get('/competitions', { params })

export const getCompetition = (id) => request.get(`/competitions/${id}`)
