<template>
  <div class="admin-announcements" :aria-busy="loading">
    <header class="page-head">
      <div>
        <p class="kicker">ADMIN / ANNOUNCEMENTS</p>
        <h1>公告管理</h1>
      </div>
      <el-button type="primary" size="large" @click="openCreate">
        <Plus :size="15" />
        <span class="btn-text">发布公告</span>
      </el-button>
    </header>

    <section class="toolbar">
      <label class="search">
        <Search :size="16" />
        <input
          v-model="query.keyword"
          type="text"
          placeholder="搜索公告标题 / 分类"
          aria-label="搜索公告"
          @keyup.enter="reload"
        />
        <button v-if="query.keyword" type="button" class="clear" aria-label="清空搜索" @click="clearKeyword">
          <X :size="14" />
        </button>
      </label>

      <div class="seg" role="group" aria-label="状态筛选">
        <button
          v-for="item in statusOptions"
          :key="String(item.value)"
          type="button"
          :class="{ 'is-active': query.status === item.value }"
          @click="setStatus(item.value)"
        >
          {{ item.label }}
        </button>
      </div>

      <span class="total">共 {{ total }} 条公告</span>
    </section>

    <section class="table-wrap">
      <div class="row row--head">
        <span>标题</span>
        <span>发布人</span>
        <span>已读</span>
        <span>状态</span>
        <span>更新时间</span>
        <span class="ops-head">操作</span>
      </div>

      <div v-if="loading" class="empty">正在读取公告…</div>

      <div v-else-if="!records.length" class="empty">
        <Megaphone :size="22" />
        <strong>还没有公告</strong>
        <span>点击右上角「发布公告」创建第一条。</span>
      </div>

      <template v-else>
        <div v-for="item in records" :key="item.id" class="row">
          <div class="cell-title">
            <span class="title">
              <span v-if="item.isTop === 1" class="top-tag">置顶</span>
              {{ item.title }}
            </span>
            <span v-if="item.category" class="meta">{{ item.category }}</span>
          </div>
          <span class="muted">{{ item.createdByName || '—' }}</span>
          <span class="mono">{{ item.readCount }}</span>
          <span class="pill" :class="item.status === 1 ? 'pill--on' : 'pill--off'">
            <i></i>{{ item.statusLabel }}
          </span>
          <span class="mono">{{ formatTime(item.updatedAt || item.createdAt) }}</span>
          <div class="ops">
            <button type="button" class="link" @click="openEdit(item)">编辑</button>
            <button type="button" class="link" @click="toggleTop(item)">
              {{ item.isTop === 1 ? '取消置顶' : '置顶' }}
            </button>
            <button type="button" class="link" @click="toggleStatus(item)">
              {{ item.status === 1 ? '撤回' : '发布' }}
            </button>
            <button type="button" class="link link--danger" @click="remove(item)">删除</button>
          </div>
        </div>
      </template>
    </section>

    <div v-if="total > query.size" class="pager">
      <el-pagination
        v-model:current-page="query.page"
        layout="prev, pager, next"
        :page-size="query.size"
        :total="total"
        background
        @current-change="load"
      />
    </div>

    <el-dialog v-model="dialogVisible" :title="editing ? '编辑公告' : '发布公告'" width="620px">
      <el-form label-width="64px">
        <el-form-item label="标题">
          <el-input v-model="form.title" maxlength="100" show-word-limit placeholder="请输入公告标题" />
        </el-form-item>
        <el-form-item label="分类">
          <el-input v-model="form.category" maxlength="32" placeholder="可选，如：系统公告 / 竞赛通知" />
        </el-form-item>
        <el-form-item label="状态">
          <el-radio-group v-model="form.status">
            <el-radio :value="1">立即发布</el-radio>
            <el-radio :value="0">暂存撤回</el-radio>
          </el-radio-group>
          <el-checkbox v-model="isTop" class="top-check">置顶显示</el-checkbox>
        </el-form-item>
        <el-form-item label="正文">
          <el-input
            v-model="form.content"
            type="textarea"
            :rows="8"
            maxlength="5000"
            show-word-limit
            placeholder="请输入公告正文"
          />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="saving" @click="save">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Megaphone, Plus, Search, X } from 'lucide-vue-next'
import {
  createAnnouncement,
  deleteAnnouncement,
  listAdminAnnouncements,
  updateAnnouncement,
  updateAnnouncementStatus,
  updateAnnouncementTop
} from '@/api/adminAnnouncements'

const statusOptions = [
  { label: '全部', value: null },
  { label: '已发布', value: 1 },
  { label: '已撤回', value: 0 }
]

const loading = ref(true)
const records = ref([])
const total = ref(0)

const dialogVisible = ref(false)
const saving = ref(false)
const editing = ref(null)
const isTop = ref(false)

const form = reactive({ title: '', category: '', content: '', status: 1, isTop: 0 })

const query = reactive({
  keyword: '',
  status: null,
  page: 1,
  size: 10
})

const load = async () => {
  loading.value = true
  try {
    const data = await listAdminAnnouncements({ ...query })
    records.value = data.records || []
    total.value = data.total || 0
  } finally {
    loading.value = false
  }
}

const reload = () => {
  query.page = 1
  load()
}

const setStatus = (value) => {
  query.status = value
  reload()
}

const clearKeyword = () => {
  query.keyword = ''
  reload()
}

const openCreate = () => {
  editing.value = null
  Object.assign(form, { title: '', category: '', content: '', status: 1, isTop: 0 })
  isTop.value = false
  dialogVisible.value = true
}

const openEdit = (item) => {
  editing.value = item
  Object.assign(form, {
    title: item.title,
    category: item.category || '',
    content: item.content || '',
    status: item.status,
    isTop: item.isTop
  })
  isTop.value = item.isTop === 1
  dialogVisible.value = true
}

const save = async () => {
  if (!form.title.trim()) {
    ElMessage.warning('请填写公告标题')
    return
  }
  if (!form.content.trim()) {
    ElMessage.warning('请填写公告正文')
    return
  }
  saving.value = true
  try {
    const payload = {
      title: form.title.trim(),
      category: form.category.trim(),
      content: form.content,
      status: form.status,
      isTop: isTop.value ? 1 : 0
    }
    if (editing.value) {
      await updateAnnouncement(editing.value.id, payload)
      ElMessage.success('公告已更新')
    } else {
      await createAnnouncement(payload)
      ElMessage.success('公告已发布')
    }
    dialogVisible.value = false
    await load()
  } finally {
    saving.value = false
  }
}

const toggleTop = async (item) => {
  const next = item.isTop === 1 ? 0 : 1
  await updateAnnouncementTop(item.id, next)
  ElMessage.success(next === 1 ? '已置顶' : '已取消置顶')
  await load()
}

const toggleStatus = async (item) => {
  const next = item.status === 1 ? 0 : 1
  if (next === 0) {
    try {
      await ElMessageBox.confirm(`确认撤回公告「${item.title}」？撤回后学生端将不再展示。`, '撤回公告', {
        type: 'warning'
      })
    } catch (e) {
      return
    }
  }
  await updateAnnouncementStatus(item.id, next)
  ElMessage.success(next === 1 ? '已发布' : '已撤回')
  await load()
}

const remove = async (item) => {
  try {
    await ElMessageBox.confirm(`确认删除公告「${item.title}」？删除后不可恢复。`, '删除公告', {
      type: 'warning'
    })
  } catch (e) {
    return
  }
  await deleteAnnouncement(item.id)
  ElMessage.success('已删除')
  await load()
}

const formatTime = (value) => (value ? String(value).slice(0, 16).replace('T', ' ') : '—')

onMounted(load)
</script>

<style scoped>
.admin-announcements {
  display: flex;
  flex-direction: column;
  gap: var(--space-4);
  color: var(--color-text);
}

.page-head {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: var(--space-6);
  padding-bottom: var(--space-4);
  border-bottom: 1px solid var(--color-text);
}

.kicker {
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
  font-weight: var(--weight-strong);
}

.btn-text {
  margin-left: var(--space-1);
}

.toolbar {
  display: flex;
  align-items: center;
  gap: var(--space-3);
  flex-wrap: wrap;
}

.search {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  flex: 0 1 320px;
  min-width: 220px;
  height: 34px;
  padding: 0 var(--space-3);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-sm);
  background: var(--color-bg-surface);
  transition: border-color var(--dur-fast) var(--ease-out),
    box-shadow var(--dur-fast) var(--ease-out);
}

.search:focus-within {
  border-color: var(--color-primary);
  box-shadow: var(--ring-focus);
}

.search > svg {
  flex: 0 0 auto;
  color: var(--color-text-secondary);
}

.search input {
  width: 100%;
  border: 0;
  outline: none;
  background: transparent;
  color: var(--color-text);
  font-family: inherit;
  font-size: var(--text-sm);
}

.clear {
  display: grid;
  place-items: center;
  width: 20px;
  height: 20px;
  border: 0;
  border-radius: var(--radius-full);
  background: var(--color-bg-muted);
  color: var(--color-text-secondary);
  cursor: pointer;
}

.seg {
  display: inline-flex;
  padding: 3px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-full);
  background: var(--color-bg-surface);
}

.seg button {
  padding: 4px var(--space-3);
  border: 0;
  border-radius: var(--radius-full);
  background: transparent;
  color: var(--color-text-secondary);
  font-family: inherit;
  font-size: var(--text-xs);
  cursor: pointer;
  transition: background var(--dur-fast) var(--ease-out),
    color var(--dur-fast) var(--ease-out);
}

.seg button:hover {
  color: var(--color-text);
}

.seg button.is-active {
  background: var(--color-primary-soft);
  color: var(--color-primary);
}

.seg button:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 2px;
}

.total {
  margin-left: auto;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.table-wrap {
  border-top: 1px solid var(--color-border);
}

.row {
  display: grid;
  grid-template-columns: minmax(0, 2fr) 100px 64px 88px 130px 210px;
  align-items: center;
  gap: var(--space-3);
  padding: var(--space-3) var(--space-2);
  border-bottom: 1px solid var(--color-border);
  transition: background var(--dur-fast) var(--ease-out);
}

.row:not(.row--head):hover {
  background: var(--color-bg-surface);
}

.row--head {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  letter-spacing: 0.06em;
  border-bottom-color: var(--color-text);
}

.cell-title {
  display: flex;
  flex-direction: column;
  gap: 2px;
  min-width: 0;
}

.title {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  font-weight: var(--weight-medium);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.top-tag {
  flex: 0 0 auto;
  padding: 0 6px;
  border: 1px solid var(--c-primary-300);
  border-radius: var(--radius-xs);
  color: var(--color-primary);
  font-size: 10px;
  font-weight: 400;
}

.meta {
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.muted {
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.mono {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.pill {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  justify-self: start;
  padding: 2px 8px;
  border: 1px solid;
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  white-space: nowrap;
}

.pill i {
  width: 5px;
  height: 5px;
  border-radius: 50%;
  background: currentColor;
}

.pill--on {
  border-color: var(--c-primary-300);
  color: var(--color-primary);
}

.pill--off {
  border-color: var(--c-danger);
  color: var(--c-danger);
}

.ops {
  display: flex;
  gap: var(--space-3);
  justify-content: flex-end;
  flex-wrap: wrap;
}

.link {
  padding: 0;
  border: 0;
  background: none;
  color: var(--color-primary);
  font-family: inherit;
  font-size: var(--text-xs);
  cursor: pointer;
  white-space: nowrap;
}

.link:hover {
  text-decoration: underline;
}

.link--danger {
  color: var(--c-danger);
}

.empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--space-1);
  padding: var(--space-10) var(--space-4);
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
  text-align: center;
}

.empty strong {
  color: var(--color-text);
  font-weight: var(--weight-medium);
}

.pager {
  display: flex;
  justify-content: flex-end;
}

.top-check {
  margin-left: var(--space-4);
}

@media (max-width: 960px) {
  .row {
    grid-template-columns: minmax(0, 2fr) 88px 130px 210px;
  }

  .row > .muted,
  .row > .mono:nth-child(3) {
    display: none;
  }
}
</style>
