import request from '@/utils/request'

export const listFavorites = () => request.get('/favorites')

export const addFavorite = (competitionId) => request.post(`/favorites/${competitionId}`)

export const removeFavorite = (competitionId) => request.delete(`/favorites/${competitionId}`)
