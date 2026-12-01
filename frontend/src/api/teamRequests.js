import request from '@/utils/request'

export const applyTeam = (data) => request.post('/team-requests', data)

export const getMyRequests = () => request.get('/team-requests/mine')

export const getInboxRequests = () => request.get('/team-requests/inbox')

export const handleRequest = (id, data) => request.put(`/team-requests/${id}/handle`, data)

export const withdrawRequest = (id) => request.put(`/team-requests/${id}/withdraw`)
