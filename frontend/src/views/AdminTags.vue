<template>
  <div class="admin-tags">
    <header class="page-head">
      <div class="page-head__text">
        <p class="kicker">TAG DICTIONARY</p>
        <h1>标签管理</h1>
      </div>
      <el-button type="primary" size="large" @click="openCreate">
        <Plus :size="15" />
        <span class="btn-text">新增标签</span>
      </el-button>
    </header>

    <div class="toolbar">
      <div class="tabs" role="tablist">
        <button
          v-for="tab in typeTabs"
          :key="tab.value"
          type="button"
          role="tab"
          :aria-selected="activeType === tab.value"
          :class="{ 'is-active': activeType === tab.value }"
          @click="switchType(tab.value)"
        >
          {{ tab.label }}
        </button>
      </div>

      <el-input
        v-model="keyword"
        class="search"
        size="large"
        placeholder="搜索标签名称"
        clearable
        @keyup.enter="load"
        @clear="load"
      >
        <template #prefix>
          <Search :size="16" />
        </template>
      </el-input>
    </div>

    <section class="panel">
      <div v-if="loading" class="skeleton" aria-busy="true" />
      <table v-else class="table">
        <thead>
          <tr>
            <th class="col-name">名称</th>
            <th class="col-sort">排序</th>
            <th class="col-usage">引用数</th>
            <th class="col-status">状态</th>
            <th class="col-ops">操作</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="item in tags" :key="item.id">
            <td class="col-name">
              <span class="name">{{ item.name }}</span>
            </td>
            <td class="col-sort">{{ item.sort }}</td>
            <td class="col-usage">
              <span class="usage">{{ item.usageCount }}</span>
            </td>
            <td class="col-status">
              <span class="pill" :class="item.status === 1 ? 'pill--on' : 'pill--off'">
                {{ item.statusLabel }}
              </span>
            </td>
            <td class="col-ops">
              <button type="button" class="link-btn" @click="openEdit(item)">编辑</button>
              <button type="button" class="link-btn" @click="toggleStatus(item)">
                {{ item.status === 1 ? '停用' : '启用' }}
              </button>
              <button type="button" class="link-btn link-btn--danger" @click="remove(item)">删除</button>
            </td>
          </tr>
          <tr v-if="!tags.length">
            <td colspan="5">
              <div class="empty">
                <Tags :size="24" />
                <strong>该分类下还没有标签</strong>
                <span>点击右上角「新增标签」创建。</span>
              </div>
            </td>
          </tr>
        </tbody>
      </table>
    </section>

    <el-dialog v-model="dialogVisible" :title="editing ? '编辑标签' : '新增标签'" width="440px">
      <el-form label-width="72px">
        <el-form-item label="类型">
          <el-select v-model="form.type" class="full" :disabled="Boolean(editing)">
            <el-option v-for="tab in typeTabs" :key="tab.value" :label="tab.label" :value="tab.value" />
          </el-select>
        </el-form-item>
        <el-form-item label="名称">
          <el-input v-model="form.name" maxlength="50" show-word-limit placeholder="请输入标签名称" />
        </el-form-item>
        <el-form-item label="排序">
          <el-input-number v-model="form.sort" :min="0" :max="999" controls-position="right" />
        </el-form-item>
        <el-form-item label="状态">
          <el-switch v-model="form.status" :active-value="1" :inactive-value="0" active-text="启用" inactive-text="停用" />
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
import { Plus, Search, Tags } from 'lucide-vue-next'
import {
  createTag,
  deleteTag,
  listAdminTags,
  updateTag,
  updateTagStatus
} from '@/api/adminTags'

const typeTabs = [
  { label: '学科类别', value: 'CATEGORY' },
  { label: '竞赛级别', value: 'LEVEL' },
  { label: '技能大类', value: 'SKILL' },
  { label: '队伍角色', value: 'ROLE' }
]

const activeType = ref('CATEGORY')
const keyword = ref('')
const loading = ref(false)
const tags = ref([])

const dialogVisible = ref(false)
const saving = ref(false)
const editing = ref(null)
const form = reactive({ type: 'CATEGORY', name: '', sort: 0, status: 1 })

const load = async () => {
  loading.value = true
  try {
    tags.value = (await listAdminTags({
      type: activeType.value,
      keyword: keyword.value.trim() || undefined
    })) || []
  } finally {
    loading.value = false
  }
}

const switchType = (value) => {
  activeType.value = value
  keyword.value = ''
  load()
}

const openCreate = () => {
  editing.value = null
  Object.assign(form, { type: activeType.value, name: '', sort: 0, status: 1 })
  dialogVisible.value = true
}

const openEdit = (item) => {
  editing.value = item
  Object.assign(form, {
    type: item.type,
    name: item.name,
    sort: item.sort == null ? 0 : item.sort,
    status: item.status
  })
  dialogVisible.value = true
}

const save = async () => {
  if (!form.name.trim()) {
    ElMessage.warning('请填写标签名称')
    return
  }
  saving.value = true
  try {
    if (editing.value) {
      await updateTag(editing.value.id, { ...form, name: form.name.trim() })
      ElMessage.success('标签已更新')
    } else {
      await createTag({ ...form, name: form.name.trim() })
      ElMessage.success('标签已创建')
    }
    dialogVisible.value = false
    await load()
  } finally {
    saving.value = false
  }
}

const toggleStatus = async (item) => {
  const next = item.status === 1 ? 0 : 1
  await updateTagStatus(item.id, next)
  ElMessage.success(next === 1 ? '已启用' : '已停用')
  await load()
}

const remove = async (item) => {
  try {
    await ElMessageBox.confirm(`确认删除标签「${item.name}」？删除后不可恢复。`, '删除标签', {
      type: 'warning'
    })
  } catch (e) {
    return
  }
  await deleteTag(item.id)
  ElMessage.success('已删除')
  await load()
}

onMounted(load)
</script>

<style scoped>
.admin-tags {
  max-width: var(--container-max);
  margin: 0 auto;
  padding: var(--space-8) var(--space-6) var(--space-12);
}

.page-head {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: var(--space-6);
  padding-bottom: var(--space-5);
  border-bottom: 1px solid var(--color-border);
}

.kicker {
  margin: 0;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
  letter-spacing: 0.16em;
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
  justify-content: space-between;
  gap: var(--space-4);
  margin-top: var(--space-5);
  flex-wrap: wrap;
}

.tabs {
  display: inline-flex;
  padding: 3px;
  border: 1px solid var(--color-border);
  border-radius: var(--radius-full);
  background: var(--color-bg-surface);
}

.tabs button {
  padding: 5px var(--space-4);
  border: 0;
  border-radius: var(--radius-full);
  background: transparent;
  color: var(--color-text-secondary);
  font-family: inherit;
  font-size: var(--text-sm);
  cursor: pointer;
  transition: color var(--dur-fast) var(--ease-out),
    background var(--dur-fast) var(--ease-out);
}

.tabs button.is-active {
  background: var(--color-primary-soft);
  color: var(--color-primary);
}

.tabs button:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 2px;
}

.search {
  width: 260px;
}

.panel {
  margin-top: var(--space-4);
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-md);
  overflow: hidden;
}

.skeleton {
  height: 260px;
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

.table {
  width: 100%;
  border-collapse: collapse;
  font-size: var(--text-sm);
}

.table th {
  padding: var(--space-3) var(--space-4);
  border-bottom: 1px solid var(--color-border);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  font-weight: var(--weight-medium);
  text-align: left;
  letter-spacing: 0.04em;
}

.table td {
  padding: var(--space-3) var(--space-4);
  border-bottom: 1px solid var(--color-border);
  vertical-align: middle;
}

.table tbody tr:last-child td {
  border-bottom: 0;
}

.table tbody tr {
  transition: background var(--dur-fast) var(--ease-out);
}

.table tbody tr:hover {
  background: var(--color-bg-muted);
}

.col-sort,
.col-usage {
  width: 90px;
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.col-status {
  width: 100px;
}

.col-ops {
  width: 180px;
  text-align: right;
}

.name {
  font-weight: var(--weight-medium);
}

.pill {
  display: inline-block;
  padding: 1px var(--space-2);
  border: 1px solid;
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
}

.pill--on {
  border-color: var(--c-success);
  color: var(--c-success);
}

.pill--off {
  border-color: var(--color-border-strong);
  color: var(--color-text-secondary);
}

.link-btn {
  padding: 2px var(--space-2);
  border: 0;
  border-radius: var(--radius-sm);
  background: transparent;
  color: var(--color-text-secondary);
  font-family: inherit;
  font-size: var(--text-sm);
  cursor: pointer;
  transition: color var(--dur-fast) var(--ease-out),
    background var(--dur-fast) var(--ease-out);
}

.link-btn:hover {
  background: var(--color-bg-muted);
  color: var(--color-text);
}

.link-btn--danger:hover {
  color: var(--c-danger);
}

.empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--space-1);
  padding: var(--space-10) var(--space-4);
  color: var(--color-text-secondary);
  text-align: center;
}

.empty > svg {
  color: var(--color-text-disabled);
}

.empty strong {
  color: var(--color-text);
  font-size: var(--text-sm);
  font-weight: var(--weight-medium);
}

.empty span {
  font-size: var(--text-xs);
}

.full {
  width: 100%;
}

@media (max-width: 720px) {
  .page-head {
    align-items: flex-start;
    flex-direction: column;
  }

  .search {
    width: 100%;
  }
}
</style>
