<script setup>
const props = defineProps({
  href:    { type: String, default: '' },
  variant: {
    type: String,
    default: 'primary',
    validator: v => ['primary', 'secondary', 'ghost', 'dark'].includes(v),
  },
  type: { type: String, default: 'button' },
})
</script>

<template>
  <NuxtLink v-if="props.href" :to="props.href" :class="['base-button', `base-button--${props.variant}`]">
    <slot />
  </NuxtLink>
  <button v-else :type="props.type" :class="['base-button', `base-button--${props.variant}`]">
    <slot />
  </button>
</template>

<style scoped>
.base-button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-height: 36px;
  padding: 0 16px;
  border: 1px solid transparent;
  border-radius: var(--radius-buttons);
  cursor: pointer;
  font-size: 13px;
  font-weight: 500;
  letter-spacing: -0.01em;
  transition: background 0.15s, border-color 0.15s, color 0.15s;
  white-space: nowrap;
}

.base-button--primary {
  background: var(--color-primary);
  border-color: var(--color-primary);
  color: #0A0B16;
  box-shadow: var(--shadow-subtle-3);
}
.base-button--primary:hover {
  background: var(--color-primary-hover);
  border-color: var(--color-primary-hover);
}

.base-button--secondary {
  background: rgba(157, 145, 214, 0.1);
  border-color: rgba(157, 145, 214, 0.32);
  color: var(--color-primary);
  box-shadow: var(--shadow-subtle-2);
}
.base-button--secondary:hover {
  background: rgba(157, 145, 214, 0.18);
  border-color: rgba(157, 145, 214, 0.5);
}

.base-button--ghost {
  background: transparent;
  color: var(--color-carbon-gray);
}
.base-button--ghost:hover {
  background: rgba(100, 90, 170, 0.18);
  color: var(--color-off-black-text);
}

.base-button--dark {
  background: rgba(255,255,255,0.06);
  border-color: rgba(255,255,255,0.1);
  color: var(--color-carbon-gray);
}
.base-button--dark:hover {
  background: rgba(255,255,255,0.1);
}
</style>
