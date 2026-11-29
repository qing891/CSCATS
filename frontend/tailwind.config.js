/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{vue,js}'],
  corePlugins: {
    // 关闭 preflight，避免重置 Element Plus 的按钮、表格样式
    preflight: false
  },
  theme: {
    extend: {
      colors: {
        primary: 'var(--color-primary)',
        'primary-hover': 'var(--color-primary-hover)',
        'bg-page': 'var(--color-bg-page)',
        'bg-surface': 'var(--color-bg-surface)',
        'text-main': 'var(--color-text)',
        'text-sub': 'var(--color-text-secondary)',
        border: 'var(--color-border)'
      },
      borderRadius: {
        card: 'var(--radius-md)'
      }
    }
  },
  plugins: []
}
