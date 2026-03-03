<template>
  <div class="final-result">
    <h2 class="section-title">🎉 你的周末计划</h2>

    <div class="result-card">
      <div class="result-type">
        <span class="type-icon">{{ resultTypeIcon }}</span>
        <span class="type-text">{{ resultTypeText }}</span>
      </div>

      <div v-if="result.type === 'city'" class="city-result">
        <div class="day-section">
          <h3 class="day-title">🌙 周五晚上</h3>
          <div class="activities-list">
            <div
              v-for="(activity, index) in result.friday"
              :key="activity.id"
              class="activity-item"
            >
              <span class="activity-icon">{{ activity.icon }}</span>
              <span class="activity-name">{{ activity.name }}</span>
            </div>
          </div>
        </div>

        <div class="day-section">
          <h3 class="day-title">☀️ 周六</h3>
          <div class="activities-list">
            <div
              v-for="(activity, index) in result.saturday"
              :key="activity.id"
              class="activity-item"
            >
              <span class="activity-number">{{ index + 1 }}</span>
              <span class="activity-icon">{{ activity.icon }}</span>
              <span class="activity-name">{{ activity.name }}</span>
            </div>
          </div>
        </div>

        <div class="day-section">
          <h3 class="day-title">🌅 周日</h3>
          <div class="activities-list">
            <div
              v-for="(activity, index) in result.sunday"
              :key="activity.id"
              class="activity-item"
            >
              <span class="activity-number">{{ index + 1 }}</span>
              <span class="activity-icon">{{ activity.icon }}</span>
              <span class="activity-name">{{ activity.name }}</span>
            </div>
          </div>
        </div>
      </div>

      <div v-else class="out-of-city-result">
        <div class="destination-section">
          <h3 class="destination-title">🌄 目的地</h3>
          <div class="destination-display">
            <span class="destination-icon">{{ result.destination.icon }}</span>
            <span class="destination-name">{{ result.destination.name }}</span>
          </div>
        </div>
      </div>
    </div>

    <div class="encouragement-section">
      <h3 class="encouragement-title">💫 祝你周末愉快！</h3>
      <p class="encouragement-text">{{ encouragementMessage }}</p>
    </div>

    <div v-if="result.type === 'outOfCity'" class="tips-section">
      <h3 class="tips-title">📝 旅行小贴士</h3>
      <ul class="tips-list">
        <li v-for="(tip, index) in outOfCityTips" :key="index" class="tip-item">
          {{ tip }}
        </li>
      </ul>
    </div>

    <button class="restart-btn" @click="$emit('restart')">🔄 重新开始</button>
  </div>
</template>

<script setup lang="ts">
import { computed } from "vue";
import type { LotteryResult } from "@/types/lottery";
import { encouragements, outOfCityTips } from "@/data/texts";

interface Props {
  result: LotteryResult;
}

const props = defineProps<Props>();

const emit = defineEmits<{
  restart: [];
}>();

const resultTypeIcon = computed(() => {
  return props.result.type === "city" ? "🏙️" : "🌄";
});

const resultTypeText = computed(() => {
  return props.result.type === "city" ? "市内周末计划" : "市外周末计划";
});

const encouragementMessage = computed(() => {
  const messages = encouragements;
  const randomIndex = Math.floor(Math.random() * messages.length);
  return messages[randomIndex];
});
</script>

<style scoped>
.final-result {
  display: flex;
  flex-direction: column;
  gap: 2rem;
  max-width: 800px;
  margin: 0 auto;
  padding: 0 1rem;
}

.section-title {
  font-size: 2rem;
  font-weight: 700;
  text-align: center;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  margin-bottom: 1rem;
}

.result-card {
  background: white;
  border-radius: 20px;
  padding: 2rem;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  animation: slideUp 0.5s ease;
}

@keyframes slideUp {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.result-type {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 1rem;
  padding: 1.5rem;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border-radius: 12px;
  margin-bottom: 2rem;
}

.type-icon {
  font-size: 2.5rem;
}

.type-text {
  font-size: 1.5rem;
  font-weight: 700;
  color: white;
}

.city-result {
  display: flex;
  flex-direction: column;
  gap: 2rem;
}

.day-section {
  background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
  border-radius: 12px;
  padding: 1.5rem;
}

.day-title {
  font-size: 1.25rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 1rem;
}

.activities-list {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.activity-item {
  display: flex;
  align-items: center;
  gap: 1rem;
  padding: 0.75rem 1rem;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
  transition: transform 0.2s ease;
}

.activity-item:hover {
  transform: translateX(5px);
}

.activity-number {
  width: 28px;
  height: 28px;
  border-radius: 50%;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 0.875rem;
  font-weight: 700;
  flex-shrink: 0;
}

.activity-icon {
  font-size: 1.5rem;
}

.activity-name {
  flex: 1;
  font-size: 1rem;
  font-weight: 600;
  color: #333;
}

.out-of-city-result {
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.destination-section {
  background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
  border-radius: 12px;
  padding: 2rem;
  text-align: center;
}

.destination-title {
  font-size: 1.25rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 1.5rem;
}

.destination-display {
  display: inline-flex;
  align-items: center;
  gap: 1.5rem;
  padding: 2rem 3rem;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border-radius: 12px;
  box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
}

.destination-icon {
  font-size: 3rem;
}

.destination-name {
  font-size: 1.75rem;
  font-weight: 700;
  color: white;
}

.encouragement-section {
  background: linear-gradient(135deg, #ffeaa7 0%, #fdcb6e 100%);
  border-radius: 16px;
  padding: 2rem;
  text-align: center;
  animation: fadeIn 0.5s ease 0.3s both;
}

@keyframes fadeIn {
  from {
    opacity: 0;
  }
  to {
    opacity: 1;
  }
}

.encouragement-title {
  font-size: 1.5rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 1rem;
}

.encouragement-text {
  font-size: 1.125rem;
  color: #555;
  line-height: 1.6;
}

.tips-section {
  background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);
  border-radius: 16px;
  padding: 2rem;
  animation: fadeIn 0.5s ease 0.5s both;
}

.tips-title {
  font-size: 1.25rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 1rem;
}

.tips-list {
  list-style: none;
  padding: 0;
}

.tip-item {
  padding: 0.75rem 0;
  padding-left: 2rem;
  position: relative;
  font-size: 1rem;
  color: #555;
  line-height: 1.6;
}

.tip-item::before {
  content: "✓";
  position: absolute;
  left: 0;
  color: #667eea;
  font-weight: 700;
}

.restart-btn {
  width: 100%;
  padding: 1.5rem;
  font-size: 1.25rem;
  font-weight: 600;
  color: white;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border: none;
  border-radius: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
}

.restart-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
}

@media (max-width: 768px) {
  .final-result {
    padding: 0 0.5rem;
  }

  .section-title {
    font-size: 1.5rem;
  }

  .result-card {
    padding: 1.5rem;
  }

  .result-type {
    padding: 1rem;
  }

  .type-icon {
    font-size: 2rem;
  }

  .type-text {
    font-size: 1.25rem;
  }

  .day-section {
    padding: 1rem;
  }

  .day-title {
    font-size: 1.125rem;
  }

  .destination-display {
    padding: 1.5rem 2rem;
    flex-direction: column;
    gap: 1rem;
  }

  .destination-icon {
    font-size: 2.5rem;
  }

  .destination-name {
    font-size: 1.5rem;
  }

  .encouragement-section,
  .tips-section {
    padding: 1.5rem;
  }

  .encouragement-title,
  .tips-title {
    font-size: 1.125rem;
  }

  .encouragement-text,
  .tip-item {
    font-size: 0.875rem;
  }

  .restart-btn {
    padding: 1.25rem;
    font-size: 1.125rem;
  }
}
</style>
