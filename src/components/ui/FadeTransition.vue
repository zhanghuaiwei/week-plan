<template>
  <Transition
    :name="transitionName"
    :mode="mode"
    :appear="appear"
    @before-enter="handleBeforeEnter"
    @enter="handleEnter"
    @after-enter="handleAfterEnter"
    @before-leave="handleBeforeLeave"
    @leave="handleLeave"
    @after-leave="handleAfterLeave"
  >
    <slot />
  </Transition>
</template>

<script setup lang="ts">
import { computed } from "vue";

interface Props {
  name?:
    | "fade"
    | "slide-up"
    | "slide-down"
    | "slide-left"
    | "slide-right"
    | "scale";
  mode?: "in-out" | "out-in" | "default";
  appear?: boolean;
  duration?: number;
}

const props = withDefaults(defineProps<Props>(), {
  name: "fade",
  mode: "default",
  appear: true,
  duration: 300,
});

const emit = defineEmits<{
  beforeEnter: [];
  enter: [];
  afterEnter: [];
  beforeLeave: [];
  leave: [];
  afterLeave: [];
}>();

const transitionName = computed(() => `transition-${props.name}`);

function handleBeforeEnter() {
  emit("beforeEnter");
}

function handleEnter() {
  emit("enter");
}

function handleAfterEnter() {
  emit("afterEnter");
}

function handleBeforeLeave() {
  emit("beforeLeave");
}

function handleLeave() {
  emit("leave");
}

function handleAfterLeave() {
  emit("afterLeave");
}
</script>

<style scoped>
.transition-fade-enter-active,
.transition-fade-leave-active {
  transition: opacity var(--transition-base);
}

.transition-fade-enter-from,
.transition-fade-leave-to {
  opacity: 0;
}

.transition-slide-up-enter-active,
.transition-slide-up-leave-active {
  transition: all var(--transition-slow) ease-out;
}

.transition-slide-up-enter-from {
  opacity: 0;
  transform: translateY(30px);
}

.transition-slide-up-leave-to {
  opacity: 0;
  transform: translateY(-30px);
}

.transition-slide-down-enter-active,
.transition-slide-down-leave-active {
  transition: all var(--transition-slow) ease-out;
}

.transition-slide-down-enter-from {
  opacity: 0;
  transform: translateY(-30px);
}

.transition-slide-down-leave-to {
  opacity: 0;
  transform: translateY(30px);
}

.transition-slide-left-enter-active,
.transition-slide-left-leave-active {
  transition: all var(--transition-slow) ease-out;
}

.transition-slide-left-enter-from {
  opacity: 0;
  transform: translateX(30px);
}

.transition-slide-left-leave-to {
  opacity: 0;
  transform: translateX(-30px);
}

.transition-slide-right-enter-active,
.transition-slide-right-leave-active {
  transition: all var(--transition-slow) ease-out;
}

.transition-slide-right-enter-from {
  opacity: 0;
  transform: translateX(-30px);
}

.transition-slide-right-leave-to {
  opacity: 0;
  transform: translateX(30px);
}

.transition-scale-enter-active,
.transition-scale-leave-active {
  transition: all var(--transition-slow) ease-out;
}

.transition-scale-enter-from,
.transition-scale-leave-to {
  opacity: 0;
  transform: scale(0.9);
}

@media (prefers-reduced-motion: reduce) {
  .transition-fade-enter-active,
  .transition-fade-leave-active,
  .transition-slide-up-enter-active,
  .transition-slide-up-leave-active,
  .transition-slide-down-enter-active,
  .transition-slide-down-leave-active,
  .transition-slide-left-enter-active,
  .transition-slide-left-leave-active,
  .transition-slide-right-enter-active,
  .transition-slide-right-leave-active,
  .transition-scale-enter-active,
  .transition-scale-leave-active {
    transition-duration: 0.01ms;
  }
}
</style>
