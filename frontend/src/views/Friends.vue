<template>
  <main class="friends-page">
    <header class="page-head">
      <div>
        <p class="eyebrow">FRIENDS</p>
        <h1>好友与私聊</h1>
      </div>
      <span class="hint">仅好友之间可以发起私聊</span>
    </header>

    <div v-if="loading" class="skeleton" aria-busy="true" />

    <div v-else class="layout">
      <aside class="panel side">
        <div class="tabs">
          <button
            type="button"
            :class="{ 'is-active': tab === 'friends' }"
            @click="tab = 'friends'"
          >
            好友
            <span class="count">{{ friends.length }}</span>
          </button>
          <button
            type="button"
            :class="{ 'is-active': tab === 'requests' }"
            @click="tab = 'requests'"
          >
            好友申请
            <span v-if="pendingInbox.length" class="count count--warn">{{ pendingInbox.length }}</span>
          </button>
        </div>

        <div v-if="tab === 'friends'" class="friend-list">
          <button
            v-for="friend in friends"
            :key="friend.userId"
            type="button"
            class="friend-item"
            :class="{ 'is-active': friend.userId === activeId }"
            @click="openChat(friend.userId)"
          >
            <span class="avatar">{{ (friend.realName || friend.username || '?').slice(0, 1) }}</span>
            <span class="friend-body">
              <span class="friend-top">
                <strong>{{ friend.realName || friend.username }}</strong>
                <time v-if="friend.lastMessageAt">{{ formatTime(friend.lastMessageAt) }}</time>
              </span>
              <span class="friend-meta">{{ friend.major || '专业待补充' }}<template v-if="friend.grade"> · {{ friend.grade }}</template></span>
              <span class="friend-last">{{ friend.lastMessage || '还没有聊天记录' }}</span>
            </span>
            <span v-if="friend.unreadCount" class="unread">{{ friend.unreadCount > 99 ? '99+' : friend.unreadCount }}</span>
          </button>

          <div v-if="!friends.length" class="side-empty">
            <UserPlus :size="24" />
            <strong>还没有好友</strong>
            <span>在「智能匹配」里找到合适的同学，发送好友申请。</span>
            <el-button type="primary" @click="router.push('/matches')">去智能匹配</el-button>
          </div>
        </div>

        <div v-else class="request-list">
          <section>
            <h3>收到的申请</h3>
            <article v-for="item in pendingInbox" :key="item.id" class="request-item">
              <div class="request-head">
                <strong>{{ item.fromName || '一位同学' }}</strong>
                <span class="muted">{{ formatTime(item.createdAt) }}</span>
              </div>
              <p class="request-meta">{{ item.fromMajor || '专业待补充' }}<template v-if="item.fromGrade"> · {{ item.fromGrade }}</template></p>
              <p v-if="item.message" class="request-msg">{{ item.message }}</p>
              <div class="request-ops">
                <el-button size="small" :loading="handlingId === item.id" @click="reject(item)">拒绝</el-button>
                <el-button type="primary" size="small" :loading="handlingId === item.id" @click="accept(item)">通过</el-button>
              </div>
            </article>
            <p v-if="!pendingInbox.length" class="empty-text">暂无待处理的好友申请。</p>
          </section>

          <section>
            <h3>我发出的</h3>
            <article v-for="item in outbox" :key="item.id" class="request-item">
              <div class="request-head">
                <strong>{{ item.toName || '一位同学' }}</strong>
                <span class="status" :class="'status--' + item.status">{{ item.statusLabel }}</span>
              </div>
              <p v-if="item.message" class="request-msg">{{ item.message }}</p>
              <div v-if="item.status === 0" class="request-ops">
                <el-button size="small" :loading="handlingId === item.id" @click="withdraw(item)">撤回申请</el-button>
              </div>
            </article>
            <p v-if="!outbox.length" class="empty-text">还没有发出过好友申请。</p>
          </section>
        </div>
      </aside>

      <section class="panel chat">
        <template v-if="activeFriend">
          <header class="chat-head">
            <div class="chat-person">
              <span class="avatar">{{ (activeFriend.realName || activeFriend.username || '?').slice(0, 1) }}</span>
              <div>
                <strong>{{ activeFriend.realName || activeFriend.username }}</strong>
                <p class="muted">{{ activeFriend.major || '专业待补充' }}<template v-if="activeFriend.grade"> · {{ activeFriend.grade }}</template></p>
              </div>
            </div>
            <el-button text type="danger" @click="unfriend(activeFriend)">解除好友</el-button>
          </header>

          <div ref="messagesEl" class="messages">
            <div
              v-for="message in messages"
              :key="message.id"
              class="message"
              :class="{ 'message--mine': message.fromMe }"
            >
              <div class="bubble">{{ message.content }}</div>
              <time>{{ formatTime(message.createdAt) }}</time>
            </div>
            <p v-if="!messages.length" class="chat-empty">你们已经是好友了，发一句问候开始聊天吧。</p>
          </div>

          <form class="composer" @submit.prevent="send">
            <el-input
              v-model="text"
              type="textarea"
              :rows="2"
              maxlength="1000"
              resize="none"
              placeholder="输入消息，Enter 发送，Shift + Enter 换行"
              @keydown.enter.exact.prevent="send"
            />
            <el-button type="primary" :loading="sending" :disabled="!text.trim()" @click="send">
              发送
            </el-button>
          </form>
        </template>

        <div v-else class="chat-placeholder">
          <MessageCircle :size="30" />
          <strong>选择一个好友开始聊天</strong>
          <span>在左侧好友列表中选择联系人；陌生人需要先通过好友申请。</span>
        </div>
      </section>
    </div>
  </main>
</template>

<script setup>
import { computed, nextTick, onBeforeUnmount, onMounted, ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { MessageCircle, UserPlus } from 'lucide-vue-next'
import {
  getFriends,
  getMessages,
  getFriendRequestsInbox,
  getFriendRequestsOutbox,
  handleFriendRequest,
  markMessagesRead,
  removeFriend,
  sendMessage,
  withdrawFriendRequest
} from '@/api/friends'

const route = useRoute()
const router = useRouter()

const loading = ref(true)
const tab = ref(route.query.tab === 'requests' ? 'requests' : 'friends')
const friends = ref([])
const inbox = ref([])
const outbox = ref([])
const activeId = ref(null)
const messages = ref([])
const text = ref('')
const sending = ref(false)
const handlingId = ref(null)
const messagesEl = ref(null)

const pendingInbox = computed(() => inbox.value.filter((item) => item.status === 0))
const activeFriend = computed(() => friends.value.find((item) => item.userId === activeId.value) || null)

const formatTime = (value) => (value ? String(value).slice(0, 16).replace('T', ' ') : '')

const scrollToBottom = async () => {
  await nextTick()
  if (messagesEl.value) {
    messagesEl.value.scrollTop = messagesEl.value.scrollHeight
  }
}

const refreshFriends = async () => {
  friends.value = (await getFriends()) || []
}

const refreshRequests = async () => {
  const [inboxData, outboxData] = await Promise.all([
    getFriendRequestsInbox(),
    getFriendRequestsOutbox()
  ])
  inbox.value = inboxData || []
  outbox.value = outboxData || []
}

const markReadNow = async (friendId) => {
  try {
    await markMessagesRead(friendId)
    const friend = friends.value.find((item) => item.userId === friendId)
    if (friend) {
      friend.unreadCount = 0
    }
    window.dispatchEvent(new Event('friend-unread-refresh'))
  } catch (e) {
    // 标记失败不阻断聊天
  }
}

const loadHistory = async (friendId) => {
  messages.value = (await getMessages(friendId, { size: 50 })) || []
  await scrollToBottom()
}

const openChat = async (friendId) => {
  if (!friendId || friendId === activeId.value) {
    tab.value = 'friends'
    return
  }
  activeId.value = friendId
  tab.value = 'friends'
  messages.value = []
  await loadHistory(friendId)
  await markReadNow(friendId)
  scheduleChatPoll()
}

const send = async () => {
  const content = text.value.trim()
  if (!content || !activeId.value || sending.value) {
    return
  }
  sending.value = true
  try {
    const message = await sendMessage(activeId.value, { content })
    if (!messages.value.some((item) => item.id === message.id)) {
      messages.value.push(message)
    }
    text.value = ''
    await refreshFriends()
    await scrollToBottom()
  } finally {
    sending.value = false
  }
}

const accept = async (item) => {
  handlingId.value = item.id
  try {
    await handleFriendRequest(item.id, { approve: true })
    ElMessage.success('已通过好友申请')
    await Promise.all([refreshFriends(), refreshRequests()])
    window.dispatchEvent(new Event('friend-unread-refresh'))
  } finally {
    handlingId.value = null
  }
}

const reject = async (item) => {
  handlingId.value = item.id
  try {
    await handleFriendRequest(item.id, { approve: false })
    ElMessage.success('已拒绝好友申请')
    await refreshRequests()
    window.dispatchEvent(new Event('friend-unread-refresh'))
  } finally {
    handlingId.value = null
  }
}

const withdraw = async (item) => {
  handlingId.value = item.id
  try {
    await withdrawFriendRequest(item.id)
    ElMessage.success('申请已撤回')
    await refreshRequests()
    window.dispatchEvent(new Event('friend-unread-refresh'))
  } finally {
    handlingId.value = null
  }
}

const unfriend = async (friend) => {
  try {
    await ElMessageBox.confirm(`确定解除与「${friend.realName || friend.username}」的好友关系吗？`, '解除好友', {
      confirmButtonText: '解除',
      cancelButtonText: '取消',
      type: 'warning'
    })
  } catch (e) {
    return
  }
  await removeFriend(friend.userId)
  ElMessage.success('已解除好友关系')
  activeId.value = null
  messages.value = []
  await refreshFriends()
  window.dispatchEvent(new Event('friend-unread-refresh'))
}

let listTimer = null
let chatTimer = null
let listBusy = false
let chatBusy = false

const scheduleListPoll = () => {
  clearTimeout(listTimer)
  listTimer = setTimeout(async () => {
    if (!document.hidden && !listBusy) {
      listBusy = true
      try {
        await Promise.all([refreshFriends(), refreshRequests()])
      } catch (e) {
        // 轮询失败保持现状
      } finally {
        listBusy = false
      }
    }
    scheduleListPoll()
  }, 15000)
}

const pollChat = async () => {
  if (!activeId.value || chatBusy || document.hidden) {
    return
  }
  chatBusy = true
  try {
    const lastId = messages.value.length ? messages.value[messages.value.length - 1].id : 0
    const incoming = (await getMessages(activeId.value, { afterId: lastId, size: 50 })) || []
    let hasNew = false
    incoming.forEach((message) => {
      if (!messages.value.some((item) => item.id === message.id)) {
        messages.value.push(message)
        hasNew = true
      }
    })
    if (hasNew) {
      await scrollToBottom()
      if (incoming.some((message) => !message.fromMe)) {
        await markReadNow(activeId.value)
      }
    }
  } catch (e) {
    // 轮询失败不提示
  } finally {
    chatBusy = false
  }
}

const scheduleChatPoll = () => {
  clearTimeout(chatTimer)
  chatTimer = setTimeout(async () => {
    await pollChat()
    if (activeId.value) {
      scheduleChatPoll()
    }
  }, 3000)
}

onMounted(async () => {
  try {
    await Promise.all([refreshFriends(), refreshRequests()])
  } finally {
    loading.value = false
  }
  const chatId = route.query.chat ? Number(route.query.chat) : null
  if (chatId) {
    const exists = friends.value.some((item) => item.userId === chatId)
    if (exists) {
      await openChat(chatId)
    }
  }
  scheduleListPoll()
})

watch(
  () => route.query.chat,
  async (value) => {
    const chatId = value ? Number(value) : null
    if (chatId && friends.value.some((item) => item.userId === chatId)) {
      await openChat(chatId)
    }
  }
)

watch(
  () => route.query.tab,
  (value) => {
    tab.value = value === 'requests' ? 'requests' : 'friends'
  }
)

onBeforeUnmount(() => {
  clearTimeout(listTimer)
  clearTimeout(chatTimer)
})
</script>

<style scoped>
.friends-page {
  max-width: var(--container-max);
  margin: 0 auto;
  padding: var(--space-8) var(--space-6) var(--space-12);
}

.page-head {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: var(--space-4);
  padding-bottom: var(--space-5);
  border-bottom: 1px solid var(--color-border);
}

.eyebrow {
  margin: 0;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: 0.08em;
}

.page-head h1 {
  margin: var(--space-1) 0 0;
  font-family: var(--font-serif);
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
}

.hint {
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}

.layout {
  display: grid;
  grid-template-columns: 320px minmax(0, 1fr);
  gap: var(--space-4);
  margin-top: var(--space-6);
  align-items: stretch;
}

.panel {
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
}

.side {
  display: flex;
  flex-direction: column;
  min-height: 560px;
  overflow: hidden;
}

.tabs {
  display: flex;
  border-bottom: 1px solid var(--color-border);
}

.tabs button {
  flex: 1;
  padding: var(--space-4) var(--space-2);
  border: none;
  background: none;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  cursor: pointer;
  border-bottom: 2px solid transparent;
}

.tabs button.is-active {
  color: var(--color-primary);
  border-bottom-color: var(--color-primary);
  font-weight: var(--weight-medium);
}

.count {
  display: inline-block;
  margin-left: 4px;
  padding: 0 6px;
  border-radius: var(--radius-full);
  background: var(--color-bg-muted);
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: 11px;
}

.count--warn {
  background: var(--color-warning-soft);
  color: var(--color-warning);
}

.friend-list,
.request-list {
  flex: 1;
  overflow-y: auto;
}

.friend-item {
  position: relative;
  display: flex;
  align-items: flex-start;
  gap: var(--space-3);
  width: 100%;
  padding: var(--space-3) var(--space-4);
  border: none;
  border-bottom: 1px solid var(--color-border);
  background: none;
  text-align: left;
  cursor: pointer;
}

.friend-item:hover {
  background: var(--color-bg-page);
}

.friend-item.is-active {
  background: var(--color-primary-soft);
}

.avatar {
  display: grid;
  place-items: center;
  width: 36px;
  height: 36px;
  flex: 0 0 auto;
  border-radius: var(--radius-full);
  background: var(--color-primary-soft);
  color: var(--color-primary);
  font-weight: var(--weight-strong);
}

.friend-body {
  min-width: 0;
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.friend-top {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  gap: var(--space-2);
}

.friend-top strong {
  font-size: var(--text-sm);
}

.friend-top time {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: 10px;
}

.friend-meta {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.friend-last {
  overflow: hidden;
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  text-overflow: ellipsis;
  white-space: nowrap;
}

.unread {
  min-width: 18px;
  padding: 1px 5px;
  border-radius: var(--radius-full);
  background: var(--c-danger);
  color: #fff;
  font-family: var(--font-mono);
  font-size: 10px;
  text-align: center;
}

.side-empty,
.chat-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: var(--space-2);
  padding: var(--space-8) var(--space-4);
  color: var(--color-text-secondary);
  text-align: center;
}

.side-empty strong,
.chat-placeholder strong {
  color: var(--color-text);
}

.side-empty span,
.chat-placeholder span {
  font-size: var(--text-sm);
  line-height: 1.6;
}

.request-list {
  padding: var(--space-4);
}

.request-list section + section {
  margin-top: var(--space-6);
}

.request-list h3 {
  margin: 0 0 var(--space-3);
  font-size: var(--text-sm);
  color: var(--color-text-secondary);
}

.request-item {
  padding: var(--space-3);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
  margin-bottom: var(--space-2);
}

.request-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-2);
}

.request-head strong {
  font-size: var(--text-sm);
}

.request-meta,
.request-msg {
  margin: var(--space-1) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  line-height: 1.6;
}

.request-msg {
  color: var(--color-text);
}

.request-ops {
  display: flex;
  justify-content: flex-end;
  gap: var(--space-2);
  margin-top: var(--space-3);
}

.status {
  font-size: var(--text-xs);
  color: var(--color-text-secondary);
}

.status--1 {
  color: var(--color-primary);
}

.status--2 {
  color: var(--color-text-disabled);
}

.status--3 {
  color: var(--color-text-disabled);
}

.empty-text {
  margin: var(--space-2) 0 0;
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.muted {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.chat {
  display: flex;
  flex-direction: column;
  min-height: 560px;
  overflow: hidden;
}

.chat-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-4);
  padding: var(--space-4) var(--space-5);
  border-bottom: 1px solid var(--color-border);
}

.chat-person {
  display: flex;
  align-items: center;
  gap: var(--space-3);
}

.chat-person p {
  margin: 2px 0 0;
}

.messages {
  flex: 1;
  min-height: 0;
  overflow-y: auto;
  padding: var(--space-5);
  background: var(--color-bg-page);
}

.message {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  gap: 4px;
  margin-bottom: var(--space-3);
}

.message--mine {
  align-items: flex-end;
}

.bubble {
  max-width: 72%;
  padding: 10px 14px;
  border-radius: var(--radius-md);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  font-size: var(--text-sm);
  line-height: 1.7;
  white-space: pre-wrap;
  word-break: break-word;
}

.message--mine .bubble {
  background: var(--color-primary);
  border-color: var(--color-primary);
  color: #fff;
}

.message time {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: 10px;
}

.chat-empty {
  margin: var(--space-8) auto;
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  text-align: center;
}

.composer {
  display: flex;
  align-items: flex-end;
  gap: var(--space-3);
  padding: var(--space-4) var(--space-5);
  border-top: 1px solid var(--color-border);
  background: var(--color-bg-surface);
}

.composer :deep(.el-textarea) {
  flex: 1;
}

.skeleton {
  margin-top: var(--space-6);
  height: 560px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  background: linear-gradient(
    90deg,
    var(--color-bg-muted) 25%,
    var(--color-bg-page) 37%,
    var(--color-bg-muted) 63%
  );
  background-size: 400% 100%;
  animation: shimmer 1.4s ease infinite;
}

@keyframes shimmer {
  0% {
    background-position: 100% 50%;
  }
  100% {
    background-position: 0 50%;
  }
}

@media (max-width: 900px) {
  .layout {
    grid-template-columns: minmax(0, 1fr);
  }

  .side {
    min-height: 320px;
  }

  .chat {
    min-height: 520px;
  }
}
</style>
