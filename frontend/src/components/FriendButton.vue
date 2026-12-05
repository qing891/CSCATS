<template>
  <el-button
    v-if="relation !== 'SELF'"
    size="small"
    :type="relation === 'FRIEND' ? 'primary' : 'default'"
    :disabled="relation === 'PENDING_OUT' || busy"
    :loading="busy"
    @click.stop="handle"
  >
    {{ label }}
  </el-button>
</template>

<script setup>
import { computed, ref, watch } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { sendFriendRequest } from '@/api/friends'

const props = defineProps({
  userId: { type: Number, required: true },
  relation: { type: String, default: 'NONE' }
})

const emit = defineEmits(['sent'])
const router = useRouter()

const localRelation = ref(props.relation)
const busy = ref(false)

watch(
  () => props.relation,
  (value) => {
    localRelation.value = value
  }
)

const label = computed(() => {
  switch (localRelation.value) {
    case 'PENDING_OUT':
      return '已申请'
    case 'PENDING_IN':
      return '去处理'
    case 'FRIEND':
      return '发消息'
    default:
      return '加好友'
  }
})

const handle = async () => {
  if (localRelation.value === 'PENDING_IN') {
    router.push('/friends?tab=requests')
    return
  }
  if (localRelation.value === 'FRIEND') {
    router.push(`/friends?chat=${props.userId}`)
    return
  }
  if (localRelation.value !== 'NONE' || busy.value) {
    return
  }
  busy.value = true
  try {
    await sendFriendRequest({ toUserId: props.userId })
    localRelation.value = 'PENDING_OUT'
    emit('sent', props.userId)
    ElMessage.success('好友申请已发送')
  } finally {
    busy.value = false
  }
}
</script>
