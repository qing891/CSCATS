<template>
  <div class="dashboard">
    <section class="stats">
      <article v-for="item in stats" :key="item.label" class="stat-card page-card">
        <p class="stat-card__label">{{ item.label }}</p>
        <p class="stat-card__value num">{{ item.value }}</p>
        <p class="stat-card__hint">{{ item.hint }}</p>
      </article>
    </section>

    <section class="panels">
      <article class="panel page-card">
        <h2>竞赛类别分布</h2>
        <p class="panel__hint">批次 5 接入 ECharts。</p>
      </article>
      <article class="panel page-card">
        <h2>建队趋势</h2>
        <p class="panel__hint">批次 5 接入 ECharts。</p>
      </article>
    </section>
  </div>
</template>

<script setup>
const stats = [
  { label: '用户数', value: '—', hint: '待接入统计接口' },
  { label: '竞赛数', value: '—', hint: '待接入统计接口' },
  { label: '队伍数', value: '—', hint: '待接入统计接口' },
  { label: '申请数', value: '—', hint: '待接入统计接口' }
]
</script>

<style scoped>
.dashboard {
  display: flex;
  flex-direction: column;
  gap: var(--space-6);
}

.stats {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: var(--space-4);
}

.stat-card {
  padding: var(--space-5);
}

.stat-card__label {
  margin: 0;
  font-size: var(--text-sm);
  color: var(--color-text-secondary);
}

.stat-card__value {
  margin: var(--space-2) 0 0;
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
  font-weight: var(--weight-strong);
}

.stat-card__hint {
  margin: var(--space-2) 0 0;
  font-size: var(--text-xs);
  color: var(--color-text-disabled);
}

.panels {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: var(--space-4);
}

.panel {
  min-height: 240px;
  padding: var(--space-5);
}

.panel h2 {
  font-size: var(--text-lg);
  line-height: var(--leading-lg);
}

.panel__hint {
  color: var(--color-text-secondary);
  font-size: var(--text-sm);
}
</style>
