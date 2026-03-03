<template>
  <div :class="['card', `card--${variant}`, { 'card--hoverable': hoverable }]">
    <div v-if="$slots.header" class="card__header">
      <slot name="header" />
    </div>
    <div v-if="$slots.default" class="card__body">
      <slot />
    </div>
    <div v-if="$slots.footer" class="card__footer">
      <slot name="footer" />
    </div>
  </div>
</template>

<script setup lang="ts">
interface Props {
  variant?: "default" | "gradient" | "glass";
  hoverable?: boolean;
}

withDefaults(defineProps<Props>(), {
  variant: "default",
  hoverable: false,
});
</script>

<style scoped>
.card {
  background: white;
  border-radius: var(--radius-xl);
  box-shadow: var(--shadow-lg);
  overflow: hidden;
  transition: all var(--transition-base);
  border: 1px solid var(--color-gray-200);
}

.card--gradient {
  background: var(--gradient-primary);
  color: white;
  border: none;
}

.card--glass {
  background: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(10px);
  -webkit-backdrop-filter: blur(10px);
  border: 1px solid rgba(255, 255, 255, 0.2);
  box-shadow: var(--shadow-md);
}

.card--hoverable:hover {
  transform: translateY(-4px);
  box-shadow: var(--shadow-xl);
  border-color: var(--color-primary-light);
}

.card--hoverable:active {
  transform: translateY(-2px);
}

.card__header {
  padding: var(--spacing-lg);
  border-bottom: 1px solid var(--color-gray-100);
  font-size: var(--font-size-lg);
  font-weight: var(--font-weight-semibold);
  color: var(--color-gray-800);
}

.card--gradient .card__header {
  border-bottom-color: rgba(255, 255, 255, 0.1);
  color: white;
}

.card__body {
  padding: var(--spacing-lg);
  color: var(--color-gray-700);
  font-size: var(--font-size-base);
  line-height: var(--line-height-normal);
}

.card--gradient .card__body {
  color: rgba(255, 255, 255, 0.95);
}

.card__footer {
  padding: var(--spacing-md) var(--spacing-lg);
  border-top: 1px solid var(--color-gray-100);
  background: var(--color-gray-50);
  font-size: var(--font-size-sm);
  color: var(--color-gray-600);
}

.card--gradient .card__footer {
  border-top-color: rgba(255, 255, 255, 0.1);
  background: rgba(255, 255, 255, 0.05);
  color: rgba(255, 255, 255, 0.9);
}

@media (max-width: 768px) {
  .card {
    border-radius: var(--radius-lg);
  }

  .card__header,
  .card__body {
    padding: var(--spacing-md);
  }

  .card__footer {
    padding: var(--spacing-sm) var(--spacing-md);
  }
}

@media (max-width: 480px) {
  .card {
    border-radius: var(--radius-md);
  }

  .card__header {
    padding: var(--spacing-sm) var(--spacing-md);
    font-size: var(--font-size-base);
  }

  .card__body {
    padding: var(--spacing-sm) var(--spacing-md);
    font-size: var(--font-size-sm);
  }

  .card__footer {
    padding: var(--spacing-xs) var(--spacing-md);
    font-size: var(--font-size-xs);
  }
}

@media (prefers-reduced-motion: reduce) {
  .card {
    transition: none;
  }

  .card--hoverable:hover {
    transform: none;
  }

  .card--hoverable:active {
    transform: none;
  }
}
</style>
