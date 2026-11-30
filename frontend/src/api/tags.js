import request from '@/utils/request'

export const getTags = (type) => request.get('/tags', { params: type ? { type } : {} })
