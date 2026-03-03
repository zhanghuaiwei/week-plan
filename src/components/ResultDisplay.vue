<template>
  <div class="result-display-overlay" :class="{ show: show }">
    <div class="result-content">
      <div class="result-icon">{{ result.icon }}</div>
      <div class="result-text">{{ result.name }}</div>
      <div class="result-message">你的周末计划是...</div>
    </div>
  </div>
</template>

<script setup>
defineProps({
  result: {
    type: Object,
    required: true,
  },
  show: {
    type: Boolean,
    default: false,
  },
});
</script>

<style scoped>
.result-display-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.8);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  opacity: 0;
  visibility: hidden;
  transition: all 0.5s ease;
}

.result-display-overlay.show {
  opacity: 1;
  visibility: visible;
}

.result-content {
  text-align: center;
  animation: popIn 0.5s ease;
}

@keyframes popIn {
  0% {
    transform: scale(0.5);
    opacity: 0;
  }
  50% {
    transform: scale(1.1);
  }
  100% {
    transform: scale(1);
    opacity: 1;
  }
}

.result-icon {
  font-size: 6rem;
  margin-bottom: 1rem;
  animation: bounce 1s ease infinite;
  filter: drop-shadow(0 0 20px rgba(255, 255, 255, 0.5));
}

@keyframes bounce {
  0%,
  100% {
    transform: translateY(0) rotate(0deg);
  }
  25% {
    transform: translateY(-20px) rotate(-5deg);
  }
  50% {
    transform: translateY(0) rotate(0deg);
  }
  75% {
    transform: translateY(-10px) rotate(5deg);
  }
}

.result-text {
  font-size: 2.5rem;
  font-weight: 700;
  color: white;
  margin-bottom: 0.5rem;
  text-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
  animation: glow 2s ease-in-out infinite;
}

@keyframes glow {
  0%,
  100% {
    text-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
  }
  50% {
    text-shadow: 0 4px 30px rgba(102, 126, 234, 0.8);
  }
}

.result-message {
  font-size: 1.25rem;
  color: rgba(255, 255, 255, 0.8);
  animation: fadeInUp 1s ease 0.5s both;
}

@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@media (max-width: 768px) {
  .result-icon {
    font-size: 4rem;
  }

  .result-text {
    font-size: 2rem;
  }

  .result-message {
    font-size: 1rem;
  }
}
</style>
