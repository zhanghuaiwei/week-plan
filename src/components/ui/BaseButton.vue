<template>
  <button
    :class="[
      'base-button',
      `base-button--${variant}`,
      `base-button--${size}`,
      { 'base-button--disabled': disabled, 'base-button--loading': loading },
    ]"
    :disabled="disabled || loading"
    @click="handleClick"
  >
    <span v-if="loading" class="base-button__loader"></span>
    <span v-if="icon && !loading" class="base-button__icon">{{ icon }}</span>
    <span class="base-button__content">
      <slot />
    </span>
  </button>
</template>

<script setup lang="ts">
interface Props {
  variant?: "primary" | "secondary" | "danger" | "success";
  size?: "small" | "medium" | "large";
  disabled?: boolean;
  loading?: boolean;
  icon?: string;
}

withDefaults(defineProps<Props>(), {
  variant: "primary",
  size: "medium",
  disabled: false,
  loading: false,
  icon: "",
});

const emit = defineEmits<{
  click: [];
}>();

function handleClick() {
  emit("click");
}
</script>

<style scoped>
.base-button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: var(--spacing-sm);
  padding: 0.875rem 2rem;
  font-size: var(--font-size-base);
  font-weight: var(--font-weight-semibold);
  border: none;
  border-radius: var(--radius-lg);
  cursor: pointer;
  transition: all var(--transition-base);
  position: relative;
  overflow: hidden;
  font-family: var(--font-family-sans);
  line-height: var(--line-height-tight);
}

.base-button::before {
  content: "";
  position: absolute;
  top: 50%;
  left: 50%;
  width: 0;
  height: 0;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.3);
  transform: translate(-50%, -50%);
  transition:
    width var(--transition-slow),
    height var(--transition-slow);
}

.base-button:active::before {
  width: 300px;
  height: 300px;
}

.base-button--primary {
  color: white;
  background: var(--gradient-primary);
  box-shadow: var(--shadow-colored);
}

.base-button--primary:hover:not(.base-button--disabled):not(
    .base-button--loading
  ) {
  transform: translateY(-2px);
  box-shadow: var(--shadow-colored-lg);
}

.base-button--primary:active:not(.base-button--disabled):not(
    .base-button--loading
  ) {
  transform: translateY(0);
}

.base-button--secondary {
  color: var(--color-primary);
  background: white;
  border: 2px solid var(--color-primary);
  box-shadow: var(--shadow-sm);
}

.base-button--secondary:hover:not(.base-button--disabled):not(
    .base-button--loading
  ) {
  background: var(--color-primary);
  color: white;
  transform: translateY(-2px);
  box-shadow: var(--shadow-md);
}

.base-button--secondary:active:not(.base-button--disabled):not(
    .base-button--loading
  ) {
  transform: translateY(0);
}

.base-button--danger {
  color: white;
  background: var(--gradient-danger);
  box-shadow: 0 4px 15px rgba(239, 68, 68, 0.4);
}

.base-button--danger:hover:not(.base-button--disabled):not(
    .base-button--loading
  ) {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(239, 68, 68, 0.6);
}

.base-button--danger:active:not(.base-button--disabled):not(
    .base-button--loading
  ) {
  transform: translateY(0);
}

.base-button--success {
  color: white;
  background: var(--gradient-success);
  box-shadow: 0 4px 15px rgba(16, 185, 129, 0.4);
}

.base-button--success:hover:not(.base-button--disabled):not(
    .base-button--loading
  ) {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(16, 185, 129, 0.6);
}

.base-button--success:active:not(.base-button--disabled):not(
    .base-button--loading
  ) {
  transform: translateY(0);
}

.base-button--small {
  padding: 0.5rem 1rem;
  font-size: var(--font-size-sm);
  font-weight: var(--font-weight-medium);
  border-radius: var(--radius-md);
  gap: var(--spacing-xs);
}

.base-button--small .base-button__icon {
  font-size: var(--font-size-sm);
}

.base-button--large {
  padding: 1.5rem 3rem;
  font-size: var(--font-size-xl);
  font-weight: var(--font-weight-bold);
  border-radius: var(--radius-xl);
  gap: var(--spacing-md);
}

.base-button--large .base-button__icon {
  font-size: var(--font-size-xl);
}

.base-button--disabled {
  opacity: 0.5;
  cursor: not-allowed;
  pointer-events: none;
}

.base-button--loading {
  cursor: not-allowed;
  pointer-events: none;
}

.base-button__loader {
  width: 1rem;
  height: 1rem;
  border: 2px solid rgba(255, 255, 255, 0.3);
  border-top-color: white;
  border-radius: 50%;
  animation: spin 0.6s linear infinite;
}

@keyframes spin {
  to {
    transform: rotate(360deg);
  }
}

.base-button__icon {
  font-size: var(--font-size-lg);
  flex-shrink: 0;
}

.base-button__content {
  flex: 1;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

@media (max-width: 768px) {
  .base-button {
    width: 100%;
    padding: 1rem 1.5rem;
  }

  .base-button--small {
    padding: 0.625rem 1rem;
  }

  .base-button--large {
    padding: 1.25rem 2rem;
  }
}

@media (max-width: 480px) {
  .base-button {
    padding: 0.875rem 1.25rem;
    font-size: var(--font-size-sm);
  }

  .base-button--small {
    padding: 0.5rem 0.75rem;
    font-size: var(--font-size-xs);
  }

  .base-button--large {
    padding: 1rem 1.5rem;
    font-size: var(--font-size-base);
  }
}

@media (prefers-reduced-motion: reduce) {
  .base-button::before {
    transition: none;
  }

  .base-button__loader {
    animation-duration: 0.01ms;
  }
}
</style>
