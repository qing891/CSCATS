import request from '@/utils/request'

export const getAssistantStatus = () => request.get('/assistant/status')

export const chatWithAssistant = (data) =>
  request.post('/assistant/chat', data, { timeout: 60000 })
