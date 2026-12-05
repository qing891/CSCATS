import request from '@/utils/request'

export const getFriends = () => request.get('/friends')

export const getFriendRequestsInbox = () => request.get('/friends/requests/inbox')

export const getFriendRequestsOutbox = () => request.get('/friends/requests/outbox')

export const sendFriendRequest = (data) => request.post('/friends/requests', data)

export const handleFriendRequest = (id, data) => request.put(`/friends/requests/${id}/handle`, data)

export const withdrawFriendRequest = (id) => request.put(`/friends/requests/${id}/withdraw`)

export const getFriendRelations = (userIds) =>
  request.get('/friends/relations', { params: { userIds: (userIds || []).join(',') } })

export const getFriendUnread = () => request.get('/friends/unread-summary')

export const removeFriend = (friendId) => request.delete(`/friends/${friendId}`)

export const getMessages = (friendId, params) => request.get(`/friends/${friendId}/messages`, { params })

export const sendMessage = (friendId, data) => request.post(`/friends/${friendId}/messages`, data)

export const markMessagesRead = (friendId) => request.put(`/friends/${friendId}/messages/read`)
