<template>
  <main class="placeholder">
    <div class="placeholder__card">
      <p class="placeholder__eyebrow">竞遇 · JINGYU</p>
      <h1>{{ route.meta.title || '页面' }}</h1>
      <p class="placeholder__text">该页面将在后续批次实现。</p>
    </div>
  </main>
</template>

<script setup>
import { useRoute } from 'vue-router'

const route = useRoute()
</script>

<style scoped>
.placeholder {
  padding: 48px 24px;
}

.placeholder__card {
  max-width: var(--content-max);
  margin: 0 auto;
  padding: 48px;
  background: var(--color-bg-surface);
  border: 1px solid var(--color-border);
  border-radius: var(--radius-lg);
}

.placeholder__eyebrow {
  margin: 0 0 8px;
  font-size: var(--text-xs);
  letter-spacing: 0.16em;
  color: var(--color-text-secondary);
}

.placeholder h1 {
  font-size: var(--text-2xl);
  line-height: var(--leading-2xl);
}

.placeholder__text {
  margin: 12px 0 0;
  color: var(--color-text-secondary);
}
</style>
