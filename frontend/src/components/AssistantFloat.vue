<template>
  <div class="assistant-root">
    <transition name="panel">
      <section v-if="open" class="assistant-panel" role="dialog" aria-label="竞遇 AI 竞赛助手">
        <header class="assistant-header">
          <div class="assistant-header__main">
            <span class="assistant-avatar"><Sparkles :size="18" /></span>
            <div class="assistant-heading">
              <p class="assistant-title">竞遇 AI 助手</p>
              <p class="assistant-sub">{{ statusText }}</p>
            </div>
          </div>
          <div class="assistant-header__actions">
            <button class="icon-btn" title="清空对话" @click="reset">
              <RotateCcw :size="16" />
            </button>
            <button class="icon-btn" title="关闭" @click="open = false">
              <X :size="18" />
            </button>
          </div>
        </header>

        <div ref="listEl" class="assistant-body">
          <div v-for="(msg, index) in messages" :key="index" class="message" :class="msg.role">
            <template v-if="msg.role === 'assistant'">
              <span class="bubble-avatar"><Bot :size="14" /></span>
              <div class="bubble bubble--assistant">
                <div class="md-body" v-html="render(msg.content)"></div>
                <div v-if="msg.sources && msg.sources.length" class="sources">
                  <a
                    v-for="source in msg.sources"
                    :key="source.url"
                    :href="source.url"
                    target="_blank"
                    rel="noopener noreferrer"
                  >{{ source.title }}</a>
                </div>
                <span v-if="msg.mode" class="mode-tag" :class="`mode-tag--${msg.mode.toLowerCase()}`">
                  {{ modeText(msg.mode) }}
                </span>
              </div>
            </template>
            <template v-else>
              <div class="bubble bubble--user">{{ msg.content }}</div>
              <span class="bubble-avatar bubble-avatar--user"><User :size="14" /></span>
            </template>
          </div>

          <div v-if="loading" class="message assistant">
            <span class="bubble-avatar"><Bot :size="14" /></span>
            <div class="bubble bubble--assistant typing">
              <span></span><span></span><span></span>
            </div>
          </div>
        </div>

        <div v-if="suggestions.length && !loading" class="suggestions">
          <button v-for="item in suggestions" :key="item" type="button" @click="send(item)">
            {{ item }}
          </button>
        </div>

        <footer class="assistant-footer">
          <textarea
            ref="inputEl"
            v-model="input"
            class="assistant-input"
            rows="1"
            maxlength="1000"
            placeholder="问我任何竞赛问题，如：数模国赛什么时候报名？"
            @input="autoGrow"
            @keydown="handleKeydown"
          ></textarea>
          <button class="send-btn" :disabled="loading || !input.trim()" title="发送" @click="send()">
            <Send :size="17" />
          </button>
        </footer>
        <p class="assistant-tip">回答由平台知识库与 AI 生成，重要信息请以赛事官网为准。</p>
      </section>
    </transition>

    <button
      class="assistant-fab"
      :class="{ 'assistant-fab--active': open }"
      title="AI 竞赛助手"
      @click="toggle"
    >
      <X v-if="open" :size="22" />
      <Sparkles v-else :size="24" />
    </button>
  </div>
</template>

<script setup>
import { computed, nextTick, onMounted, ref } from 'vue'
import { ElMessage } from 'element-plus'
import { Bot, RotateCcw, Send, Sparkles, User, X } from 'lucide-vue-next'
import MarkdownIt from 'markdown-it'
import { chatWithAssistant, getAssistantStatus } from '@/api/assistant'

const WELCOME = `你好，我是**竞遇 AI 竞赛助手**。

我可以帮你：
- 查询 84 项竞赛的报名与比赛时间、含金量、适合专业
- 推荐适合你背景的竞赛与队内角色
- 解答组队、备赛与参赛流程问题

平台知识库没有覆盖的内容，我会自动联网搜索补充。`

const DEFAULT_SUGGESTIONS = ['有哪些 S 级竞赛推荐？', '数学建模国赛什么时候报名？', '怎么判断一个竞赛的含金量？']

const md = new MarkdownIt({ html: false, linkify: true, breaks: true })
const defaultLinkOpen = md.renderer.rules.link_open
  || ((tokens, idx, options, env, self) => self.renderToken(tokens, idx, options))
md.renderer.rules.link_open = (tokens, idx, options, env, self) => {
  tokens[idx].attrSet('target', '_blank')
  tokens[idx].attrSet('rel', 'noopener noreferrer')
  return defaultLinkOpen(tokens, idx, options, env, self)
}

const open = ref(false)
const loading = ref(false)
const input = ref('')
const messages = ref([{ role: 'assistant', content: WELCOME, greet: true }])
const suggestions = ref([...DEFAULT_SUGGESTIONS])
const status = ref({ aiEnabled: false, webEnabled: false, knowledgeItemCount: 0 })
const listEl = ref(null)
const inputEl = ref(null)

const statusText = computed(() => {
  const parts = []
  if (status.value.knowledgeItemCount > 0) {
    parts.push(`知识库 ${status.value.knowledgeItemCount} 项`)
  }
  if (status.value.webEnabled) {
    parts.push('联网已开启')
  }
  if (!status.value.aiEnabled) {
    parts.push('知识库模式')
  }
  return parts.join(' · ') || '竞赛知识问答'
})

const render = (text) => md.render(text || '')

const modeText = (mode) => {
  const map = { LOCAL: '平台知识库', AI: '知识库 · AI', WEB: '联网搜索' }
  return map[mode] || 'AI 回答'
}

const scrollToBottom = async () => {
  await nextTick()
  if (listEl.value) {
    listEl.value.scrollTop = listEl.value.scrollHeight
  }
}

const toggle = () => {
  open.value = !open.value
  if (open.value) {
    scrollToBottom()
  }
}

const reset = () => {
  messages.value = [{ role: 'assistant', content: WELCOME, greet: true }]
  suggestions.value = [...DEFAULT_SUGGESTIONS]
  input.value = ''
  nextTick(() => {
    resetInputHeight()
    scrollToBottom()
  })
}

const send = async (preset) => {
  const text = (typeof preset === 'string' ? preset : input.value).trim()
  if (!text || loading.value) {
    return
  }
  if (text.length > 1000) {
    ElMessage.warning('问题不能超过 1000 个字符')
    return
  }

  const history = messages.value
    .filter((item) => !item.greet && !item.error)
    .slice(-6)
    .map((item) => ({ role: item.role, content: item.content }))

  messages.value.push({ role: 'user', content: text })
  suggestions.value = []
  input.value = ''
  resetInputHeight()
  loading.value = true
  scrollToBottom()

  try {
    const data = await chatWithAssistant({ message: text, history })
    messages.value.push({
      role: 'assistant',
      content: data.reply || '暂时没有获取到回答，请换个问法再试试。',
      mode: data.mode,
      sources: data.sources || []
    })
    if (data.suggestions && data.suggestions.length) {
      suggestions.value = data.suggestions.slice(0, 3)
    }
  } catch (e) {
    messages.value.push({
      role: 'assistant',
      error: true,
      content: '抱歉，助手暂时无法回答，请稍后再试。'
    })
  } finally {
    loading.value = false
    scrollToBottom()
  }
}

const handleKeydown = (event) => {
  if (event.key === 'Enter' && !event.shiftKey && !event.isComposing) {
    event.preventDefault()
    send()
  }
}

const autoGrow = () => {
  const el = inputEl.value
  if (!el) {
    return
  }
  el.style.height = 'auto'
  el.style.height = `${Math.min(el.scrollHeight, 96)}px`
}

const resetInputHeight = () => {
  if (inputEl.value) {
    inputEl.value.style.height = 'auto'
  }
}

onMounted(async () => {
  try {
    status.value = (await getAssistantStatus()) || status.value
  } catch (e) {
    // 状态获取失败不影响知识库问答
  }
})
</script>

<style scoped>
.assistant-root {
  position: fixed;
  right: 24px;
  bottom: 24px;
  z-index: 1500;
}

.assistant-fab {
  display: grid;
  place-items: center;
  width: 56px;
  height: 56px;
  border: none;
  border-radius: 50%;
  background: var(--color-primary);
  color: #fff;
  cursor: pointer;
  box-shadow: 0 10px 24px rgba(31, 107, 88, 0.28);
  transition: transform var(--dur-fast) var(--ease-out), background var(--dur-fast) var(--ease-out),
    box-shadow var(--dur-fast) var(--ease-out);
}

.assistant-fab:hover {
  transform: translateY(-2px);
  background: var(--color-primary-hover);
  box-shadow: 0 14px 30px rgba(31, 107, 88, 0.34);
}

.assistant-fab--active {
  background: var(--color-bg-surface);
  color: var(--color-text);
  border: 1px solid var(--color-border);
  box-shadow: var(--shadow-md);
}

.assistant-panel {
  position: absolute;
  right: 0;
  bottom: 72px;
  display: flex;
  flex-direction: column;
  width: 390px;
  height: min(620px, calc(100vh - 140px));
  overflow: hidden;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-lg);
  background: var(--color-bg-surface);
  box-shadow: var(--shadow-md);
}

.assistant-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-3);
  padding: 14px 16px;
  background: var(--color-primary-soft);
  border-bottom: 1px solid var(--c-primary-200);
}

.assistant-header__main {
  display: flex;
  align-items: center;
  gap: 10px;
  min-width: 0;
}

.assistant-avatar {
  display: grid;
  place-items: center;
  width: 34px;
  height: 34px;
  border-radius: var(--radius-md);
  background: var(--color-primary);
  color: #fff;
  flex-shrink: 0;
}

.assistant-heading {
  min-width: 0;
}

.assistant-title {
  margin: 0;
  font-size: var(--text-base);
  font-weight: var(--weight-strong);
  color: var(--color-text);
}

.assistant-sub {
  margin: 2px 0 0;
  overflow: hidden;
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  text-overflow: ellipsis;
  white-space: nowrap;
}

.assistant-header__actions {
  display: flex;
  align-items: center;
  gap: 2px;
}

.icon-btn {
  display: grid;
  place-items: center;
  width: 30px;
  height: 30px;
  border: none;
  border-radius: 8px;
  background: transparent;
  color: var(--color-text-secondary);
  cursor: pointer;
}

.icon-btn:hover {
  background: rgba(255, 255, 255, 0.75);
  color: var(--color-primary-active);
}

.assistant-body {
  flex: 1;
  overflow-y: auto;
  padding: 16px 14px 8px;
  background: var(--color-bg-page);
}

.message {
  display: flex;
  align-items: flex-start;
  gap: 8px;
  margin-bottom: 14px;
}

.message.user {
  justify-content: flex-end;
}

.bubble-avatar {
  display: grid;
  place-items: center;
  width: 26px;
  height: 26px;
  margin-top: 2px;
  border-radius: var(--radius-sm);
  background: var(--color-primary);
  color: #fff;
  flex-shrink: 0;
}

.bubble-avatar--user {
  background: var(--color-bg-muted);
  color: var(--color-text-secondary);
}

.bubble {
  max-width: 82%;
  padding: 10px 12px;
  border-radius: var(--radius-md);
  font-size: var(--text-sm);
  line-height: 1.65;
  word-break: break-word;
}

.bubble--assistant {
  position: relative;
  border: 1px solid var(--color-border);
  border-top-left-radius: var(--radius-xs);
  background: var(--color-bg-surface);
  color: var(--color-text);
}

.bubble--user {
  border-top-right-radius: var(--radius-xs);
  background: var(--color-primary);
  color: #fff;
  white-space: pre-wrap;
}

.sources {
  display: flex;
  flex-direction: column;
  gap: 3px;
  margin-top: 8px;
  padding-top: 8px;
  border-top: 1px dashed var(--color-border);
}

.sources a {
  overflow: hidden;
  color: var(--color-primary);
  font-size: var(--text-xs);
  text-decoration: none;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.sources a:hover {
  color: var(--color-primary-hover);
  text-decoration: underline;
}

.mode-tag {
  display: inline-block;
  margin-top: 8px;
  padding: 1px 7px;
  border-radius: var(--radius-full);
  background: var(--color-primary-soft);
  color: var(--color-primary);
  font-size: 11px;
  line-height: 18px;
}

.mode-tag--web {
  background: var(--c-success-soft);
  color: var(--c-success);
}

.mode-tag--local {
  background: var(--color-bg-muted);
  color: var(--color-text-secondary);
}

.typing {
  display: flex;
  align-items: center;
  gap: 4px;
  padding: 14px 16px;
}

.typing span {
  width: 6px;
  height: 6px;
  border-radius: 50%;
  background: var(--c-primary-300);
  animation: typing 1.1s infinite ease-in-out;
}

.typing span:nth-child(2) {
  animation-delay: 0.15s;
}

.typing span:nth-child(3) {
  animation-delay: 0.3s;
}

@keyframes typing {
  0%, 60%, 100% { transform: translateY(0); opacity: 0.45; }
  30% { transform: translateY(-4px); opacity: 1; }
}

.suggestions {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  padding: 8px 14px;
  background: var(--color-bg-page);
}

.suggestions button {
  padding: 5px 10px;
  border: 1px solid var(--c-primary-200);
  border-radius: var(--radius-full);
  background: var(--color-bg-surface);
  color: var(--color-primary);
  font-size: var(--text-xs);
  cursor: pointer;
  transition: background var(--dur-fast) var(--ease-out);
}

.suggestions button:hover {
  background: var(--color-primary-soft);
}

.assistant-footer {
  display: flex;
  align-items: flex-end;
  gap: 8px;
  padding: 10px 14px 6px;
  border-top: 1px solid var(--color-border);
  background: var(--color-bg-surface);
}

.assistant-input {
  flex: 1;
  max-height: 96px;
  padding: 9px 11px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  outline: none;
  background: var(--color-bg-page);
  color: var(--color-text);
  font-family: inherit;
  font-size: var(--text-sm);
  line-height: 1.5;
  resize: none;
  transition: border-color var(--dur-fast) var(--ease-out), box-shadow var(--dur-fast) var(--ease-out);
}

.assistant-input:focus {
  border-color: var(--c-primary-300);
  background: var(--color-bg-surface);
  box-shadow: var(--ring-focus);
}

.send-btn {
  display: grid;
  place-items: center;
  width: 38px;
  height: 38px;
  border: none;
  border-radius: var(--radius-md);
  background: var(--color-primary);
  color: #fff;
  cursor: pointer;
  flex-shrink: 0;
  transition: background var(--dur-fast) var(--ease-out);
}

.send-btn:hover:not(:disabled) {
  background: var(--color-primary-hover);
}

.send-btn:disabled {
  cursor: not-allowed;
  opacity: 0.45;
}

.assistant-tip {
  margin: 0;
  padding: 0 14px 10px;
  color: var(--color-text-disabled);
  font-size: 11px;
  line-height: 1.5;
}

.md-body :deep(p) {
  margin: 0 0 8px;
}

.md-body :deep(p:last-child) {
  margin-bottom: 0;
}

.md-body :deep(h1),
.md-body :deep(h2),
.md-body :deep(h3),
.md-body :deep(h4) {
  margin: 10px 0 6px;
  font-size: var(--text-sm);
  font-weight: var(--weight-strong);
}

.md-body :deep(ul),
.md-body :deep(ol) {
  margin: 4px 0 8px;
  padding-left: 18px;
}

.md-body :deep(li) {
  margin: 2px 0;
}

.md-body :deep(a) {
  color: var(--color-primary);
  text-decoration: underline;
}

.md-body :deep(code) {
  padding: 1px 5px;
  border-radius: var(--radius-xs);
  background: var(--color-bg-muted);
  color: var(--c-primary-700);
  font-family: var(--font-mono);
  font-size: 12px;
}

.md-body :deep(pre) {
  overflow-x: auto;
  margin: 8px 0;
  padding: 10px;
  border-radius: var(--radius-sm);
  background: var(--c-neutral-800);
  color: var(--c-neutral-50);
}

.md-body :deep(pre code) {
  padding: 0;
  background: transparent;
  color: inherit;
}

.md-body :deep(blockquote) {
  margin: 8px 0;
  padding: 6px 10px;
  border-left: 3px solid var(--c-primary-300);
  border-radius: 0 var(--radius-sm) var(--radius-sm) 0;
  background: var(--c-primary-50);
  color: var(--color-text-secondary);
}

.md-body :deep(table) {
  width: 100%;
  margin: 8px 0;
  border-collapse: collapse;
  font-size: 12px;
}

.md-body :deep(th),
.md-body :deep(td) {
  padding: 5px 7px;
  border: 1px solid var(--color-border);
  text-align: left;
}

.md-body :deep(th) {
  background: var(--color-bg-muted);
  font-weight: var(--weight-strong);
}

.panel-enter-active,
.panel-leave-active {
  transition: opacity 0.18s ease, transform 0.18s ease;
  transform-origin: bottom right;
}

.panel-enter-from,
.panel-leave-to {
  opacity: 0;
  transform: translateY(8px) scale(0.97);
}

@media (max-width: 640px) {
  .assistant-root {
    right: 16px;
    bottom: 16px;
  }

  .assistant-panel {
    right: 0;
    bottom: 70px;
    width: calc(100vw - 32px);
    height: min(70vh, calc(100vh - 110px));
  }
}
</style>
