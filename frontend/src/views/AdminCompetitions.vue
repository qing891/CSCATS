<template>
  <div class="admin-comps" :aria-busy="loading">
    <header class="page-head">
      <div>
        <p class="kicker">ADMIN / COMPETITIONS</p>
        <h1>竞赛管理</h1>
      </div>
      <button type="button" class="btn-primary" @click="openCreate">
        <Plus :size="16" />
        新增竞赛
      </button>
    </header>

    <section class="toolbar">
      <label class="search">
        <Search :size="16" />
        <input
          v-model="query.keyword"
          type="text"
          placeholder="搜索竞赛名称 / 简称 / 主办方"
          aria-label="搜索竞赛"
          @keyup.enter="reload"
        />
        <button v-if="query.keyword" type="button" class="clear" aria-label="清空搜索" @click="clearKeyword">
          <X :size="14" />
        </button>
      </label>

      <div class="seg" role="group" aria-label="上架状态筛选">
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

      <label class="check">
        <input v-model="query.missingSignup" type="checkbox" @change="reload" />
        仅看报名时间待补充
      </label>
    </section>

    <section class="table-wrap">
      <div class="row row--head">
        <span>竞赛</span>
        <span>主办方</span>
        <span>报名时间</span>
        <span>状态</span>
        <span class="ops-head">操作</span>
      </div>

      <div v-if="loading" class="empty">正在读取竞赛…</div>

      <div v-else-if="!records.length" class="empty">
        <Trophy :size="22" />
        <strong>没有匹配的竞赛</strong>
        <span>调整筛选条件，或新增一场竞赛。</span>
      </div>

      <template v-else>
        <div v-for="item in records" :key="item.id" class="row">
          <div class="cell-name">
            <span class="name">{{ item.name }}</span>
            <span class="meta">
              <span v-if="item.shortName">{{ item.shortName }}</span>
              <span v-if="item.categoryName">{{ item.categoryName }}</span>
              <span v-if="item.levelName">{{ item.levelName }}</span>
            </span>
          </div>
          <span class="organizer">{{ item.organizer || '—' }}</span>
          <span class="signup" :class="{ 'is-missing': !item.signupEnd }">
            <template v-if="item.signupEnd">
              {{ shortTime(item.signupStart) }} → {{ shortTime(item.signupEnd) }}
            </template>
            <template v-else>报名时间待补充</template>
          </span>
          <span class="pill" :class="item.status === 1 ? 'pill--on' : 'pill--off'">
            <i></i>{{ item.status === 1 ? '上架' : '下架' }}
          </span>
          <div class="ops">
            <button type="button" class="link" @click="openEdit(item)">编辑</button>
            <button type="button" class="link" @click="toggleStatus(item)">
              {{ item.status === 1 ? '下架' : '上架' }}
            </button>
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

    <el-dialog
      v-model="dialogVisible"
      :title="editingId ? '编辑竞赛' : '新增竞赛'"
      width="760px"
      :close-on-click-modal="false"
      @closed="resetForm"
    >
      <el-form label-position="top" class="form-grid" @submit.prevent>
        <el-form-item label="竞赛名称" required class="span-2">
          <el-input v-model="form.name" size="large" maxlength="128" placeholder="如 中国国际大学生创新大赛" />
        </el-form-item>
        <el-form-item label="简称">
          <el-input v-model="form.shortName" size="large" maxlength="64" placeholder="选填" />
        </el-form-item>
        <el-form-item label="主办方">
          <el-input v-model="form.organizer" size="large" maxlength="128" placeholder="选填" />
        </el-form-item>
        <el-form-item label="官网链接" class="span-2">
          <el-input v-model="form.officialUrl" size="large" maxlength="500" placeholder="https://" />
        </el-form-item>
        <el-form-item label="报名开始">
          <el-date-picker
            v-model="form.signupStart"
            type="datetime"
            value-format="YYYY-MM-DD HH:mm:ss"
            placeholder="选择时间"
            class="full"
          />
        </el-form-item>
        <el-form-item label="报名截止">
          <el-date-picker
            v-model="form.signupEnd"
            type="datetime"
            value-format="YYYY-MM-DD HH:mm:ss"
            placeholder="选择时间"
            class="full"
          />
        </el-form-item>
        <el-form-item label="比赛开始">
          <el-date-picker
            v-model="form.contestStart"
            type="datetime"
            value-format="YYYY-MM-DD HH:mm:ss"
            placeholder="选择时间"
            class="full"
          />
        </el-form-item>
        <el-form-item label="比赛结束">
          <el-date-picker
            v-model="form.contestEnd"
            type="datetime"
            value-format="YYYY-MM-DD HH:mm:ss"
            placeholder="选择时间"
            class="full"
          />
        </el-form-item>
        <el-form-item label="学科类别">
          <el-select v-model="form.categoryIds" multiple size="large" placeholder="可多选" class="full">
            <el-option v-for="tag in categories" :key="tag.id" :label="tag.name" :value="tag.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="竞赛级别">
          <el-select v-model="form.levelId" size="large" clearable placeholder="选填" class="full">
            <el-option v-for="tag in levels" :key="tag.id" :label="tag.name" :value="tag.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="备注">
          <el-input v-model="form.remark" size="large" maxlength="255" placeholder="如 入榜年份、高职赛等" />
        </el-form-item>
        <el-form-item label="状态">
          <el-radio-group v-model="form.status">
            <el-radio :value="1">上架</el-radio>
            <el-radio :value="0">下架</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="竞赛简介" class="span-2">
          <el-input v-model="form.description" type="textarea" :rows="4" maxlength="2000" show-word-limit resize="none" placeholder="选填" />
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
import { ElMessage } from 'element-plus'
import { Plus, Search, Trophy, X } from 'lucide-vue-next'
import { getTags } from '@/api/tags'
import {
  createCompetition,
  getAdminCompetitions,
  updateCompetition,
  updateCompetitionStatus
} from '@/api/adminCompetitions'

const loading = ref(false)
const records = ref([])
const total = ref(0)
const categories = ref([])
const levels = ref([])
const saving = ref(false)
const dialogVisible = ref(false)
const editingId = ref(null)

const query = reactive({
  keyword: '',
  status: null,
  missingSignup: false,
  page: 1,
  size: 10
})

const statusOptions = [
  { label: '全部', value: null },
  { label: '上架', value: 1 },
  { label: '下架', value: 0 }
]

const blankForm = () => ({
  name: '',
  shortName: '',
  organizer: '',
  officialUrl: '',
  officialVerified: false,
  signupStart: null,
  signupEnd: null,
  contestStart: null,
  contestEnd: null,
  description: '',
  remark: '',
  status: 1,
  categoryIds: [],
  levelId: null
})

const form = reactive(blankForm())

const formatNumber = (value) => Number(value || 0).toLocaleString('zh-CN')

const shortTime = (value) => (value ? String(value).slice(0, 16) : '—')

const load = async () => {
  loading.value = true
  try {
    const result = await getAdminCompetitions({
      keyword: query.keyword.trim() || undefined,
      status: query.status,
      missingSignup: query.missingSignup ? true : undefined,
      page: query.page,
      size: query.size
    })
    records.value = (result && result.records) || []
    total.value = (result && result.total) || 0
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

const resetForm = () => {
  editingId.value = null
  Object.assign(form, blankForm())
}

const openCreate = () => {
  resetForm()
  dialogVisible.value = true
}

const openEdit = (row) => {
  editingId.value = row.id
  Object.assign(form, blankForm(), {
    name: row.name || '',
    shortName: row.shortName || '',
    organizer: row.organizer || '',
    officialUrl: row.officialUrl || '',
    officialVerified: row.officialVerified === 1,
    signupStart: row.signupStart || null,
    signupEnd: row.signupEnd || null,
    contestStart: row.contestStart || null,
    contestEnd: row.contestEnd || null,
    description: row.description || '',
    remark: row.remark || '',
    status: row.status === 0 ? 0 : 1,
    categoryIds: row.categoryIds || [],
    levelId: row.levelId || null
  })
  dialogVisible.value = true
}

const save = async () => {
  if (!form.name.trim()) {
    ElMessage.warning('请填写竞赛名称')
    return
  }
  const payload = {
    name: form.name.trim(),
    shortName: form.shortName,
    organizer: form.organizer,
    officialUrl: form.officialUrl,
    officialVerified: form.officialVerified,
    signupStart: form.signupStart || null,
    signupEnd: form.signupEnd || null,
    contestStart: form.contestStart || null,
    contestEnd: form.contestEnd || null,
    description: form.description,
    remark: form.remark,
    status: form.status,
    categoryIds: form.categoryIds,
    levelId: form.levelId || null
  }
  saving.value = true
  try {
    if (editingId.value) {
      await updateCompetition(editingId.value, payload)
      ElMessage.success('竞赛已更新')
    } else {
      await createCompetition(payload)
      ElMessage.success('竞赛已创建')
    }
    dialogVisible.value = false
    await load()
  } finally {
    saving.value = false
  }
}

const toggleStatus = async (row) => {
  const next = row.status === 1 ? 0 : 1
  await updateCompetitionStatus(row.id, next)
  ElMessage.success(next === 1 ? '已上架' : '已下架')
  await load()
}

onMounted(async () => {
  const [categoryTags, levelTags] = await Promise.all([getTags('CATEGORY'), getTags('LEVEL')])
  categories.value = categoryTags || []
  levels.value = levelTags || []
  load()
})
</script>

<style scoped>
.admin-comps {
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

.btn-primary {
  display: inline-flex;
  align-items: center;
  gap: var(--space-1);
  height: 36px;
  padding: 0 var(--space-4);
  border: 0;
  border-radius: var(--radius-sm);
  background: var(--c-primary-700);
  color: #fff;
  font-family: inherit;
  font-size: var(--text-sm);
  cursor: pointer;
  transition: background var(--dur-fast) var(--ease-out);
}

.btn-primary:hover {
  background: var(--c-primary-600);
}

.btn-primary:focus-visible {
  outline: none;
  box-shadow: var(--ring-focus);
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

.search input::placeholder {
  color: var(--color-text-disabled);
}

.clear {
  display: grid;
  place-items: center;
  border: 0;
  background: transparent;
  color: var(--color-text-secondary);
  cursor: pointer;
}

.seg {
  display: inline-flex;
  padding: 2px;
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
  transition: color var(--dur-fast) var(--ease-out),
    background var(--dur-fast) var(--ease-out);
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
  outline-offset: 1px;
}

.check {
  display: inline-flex;
  align-items: center;
  gap: var(--space-1);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
  cursor: pointer;
}

.check input {
  accent-color: var(--c-primary-600);
}

.table-wrap {
  border-top: 1px solid var(--color-border);
}

.row {
  display: grid;
  grid-template-columns: minmax(0, 1.8fr) minmax(0, 1fr) 190px 72px 108px;
  align-items: center;
  gap: var(--space-3);
  padding: var(--space-3) 0;
  border-bottom: 1px solid var(--color-border);
  font-size: var(--text-xs);
}

.row:not(.row--head):hover {
  background: rgba(31, 107, 88, 0.04);
}

.row--head {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
  font-size: var(--text-xs);
}

.ops-head {
  text-align: right;
}

.cell-name {
  display: flex;
  flex-direction: column;
  gap: 2px;
  min-width: 0;
}

.name {
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  font-size: var(--text-sm);
  font-weight: var(--weight-medium);
}

.meta {
  display: flex;
  flex-wrap: wrap;
  gap: var(--space-2);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
}

.organizer {
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  color: var(--color-text-secondary);
}

.signup {
  color: var(--color-text-secondary);
  font-family: var(--font-mono);
}

.signup.is-missing {
  color: var(--c-warning);
  font-family: var(--font-sans);
}

.pill {
  display: inline-flex;
  align-items: center;
  gap: var(--space-1);
  justify-self: start;
  padding: 1px var(--space-2);
  border: 1px solid;
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  font-weight: var(--weight-medium);
}

.pill i {
  width: 5px;
  height: 5px;
  border-radius: var(--radius-full);
  background: currentColor;
}

.pill--on {
  border-color: var(--c-success);
  color: var(--c-success);
}

.pill--off {
  border-color: var(--color-border-strong);
  color: var(--color-text-secondary);
}

.ops {
  display: flex;
  justify-content: flex-end;
  gap: var(--space-2);
}

.link {
  padding: 2px 4px;
  border: 0;
  border-radius: var(--radius-xs);
  background: transparent;
  color: var(--color-primary);
  font-family: inherit;
  font-size: var(--text-xs);
  cursor: pointer;
}

.link:hover {
  text-decoration: underline;
}

.link:focus-visible {
  outline: 2px solid var(--color-primary);
  outline-offset: 2px;
}

.empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--space-2);
  padding: var(--space-10) var(--space-4);
  color: var(--color-text-secondary);
  font-size: var(--text-xs);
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

.pager {
  display: flex;
  justify-content: flex-end;
  padding-top: var(--space-1);
}

.form-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  column-gap: var(--space-4);
}

.form-grid .span-2 {
  grid-column: 1 / -1;
}

.form-grid .full {
  width: 100%;
}

@media (max-width: 980px) {
  .row {
    grid-template-columns: minmax(0, 1fr) 72px 96px;
  }

  .row > :nth-child(2),
  .row > :nth-child(3) {
    display: none;
  }
}
</style>
