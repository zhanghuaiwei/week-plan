<template>
  <div class="city-lottery">
    <h2 class="section-title">🏙️ 市内周末计划</h2>

    <div class="progress-bar">
      <div
        v-for="(step, index) in steps"
        :key="index"
        class="progress-step"
        :class="{
          active: currentStep === index,
          completed: currentStep > index,
        }"
      >
        <div class="step-number">{{ index + 1 }}</div>
        <div class="step-label">{{ step.label }}</div>
      </div>
    </div>

    <div class="lottery-section">
      <h3 class="subsection-title">{{ steps[currentStep].title }}</h3>
      <p class="step-description">{{ steps[currentStep].description }}</p>

      <div v-if="isDrawing" class="drawing-animation">
        <div class="lottery-box">
          <div class="lottery-box-content">
            <div class="shake-animation">
              <span class="lottery-icon">🎲</span>
            </div>
            <p class="drawing-text">抽签中...</p>
          </div>
        </div>
      </div>

      <div v-else-if="currentResults.length > 0" class="results-display">
        <div class="results-header">
          <h4 class="results-title">抽签结果</h4>
          <button
            v-if="currentResetCount < 2"
            class="redraw-btn"
            @click="handleRedraw"
          >
            🔄 重新抽签 ({{ 2 - currentResetCount }}次机会)
          </button>
          <button v-else class="redraw-btn disabled" @click="handleMaxRedraw">
            🔄 重新抽签
          </button>
        </div>
        <div class="results-list">
          <div
            v-for="(item, index) in currentResults"
            :key="item.id"
            class="result-item"
            :style="{ animationDelay: `${index * 0.1}s` }"
          >
            <span class="item-number">{{ index + 1 }}</span>
            <span class="item-icon">{{ item.icon }}</span>
            <span class="item-name">{{ item.name }}</span>
          </div>
        </div>
      </div>

      <div class="action-buttons">
        <button
          v-if="currentStep > 0"
          class="secondary-btn"
          @click="previousStep"
        >
          上一步
        </button>
        <button
          v-if="!isDrawing && currentResults.length === 0"
          class="primary-btn"
          @click="handleDraw"
        >
          🎲 开始抽签
        </button>
        <button
          v-if="
            !isDrawing &&
            currentResults.length >= steps[currentStep].requiredCount
          "
          class="primary-btn"
          @click="handleNextStep"
        >
          {{ currentStep === steps.length - 1 ? "完成" : "下一步" }}
        </button>
        <button
          v-if="
            !isDrawing &&
            currentResults.length > 0 &&
            currentResults.length < steps[currentStep].requiredCount
          "
          class="primary-btn"
          @click="handleDraw"
        >
          🎲 继续抽签
        </button>
      </div>

      <div v-if="!isDrawing && currentResults.length > 0" class="draw-info">
        <p class="info-text">
          已抽取 {{ currentResults.length }} /
          {{ steps[currentStep].requiredCount }} 个
        </p>
      </div>
    </div>

    <button class="reset-btn" @click="$emit('reset')">重新开始</button>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from "vue";
import { drawLottery as drawRandom, drawUnique } from "@/utils/lottery";
import type { Activity, CityResult } from "@/types/lottery";

interface Props {
  fridayOptions: Activity[];
  weekendOptions: Activity[];
}

const props = defineProps<Props>();

const emit = defineEmits<{
  reset: [];
  complete: [result: CityResult];
}>();

const currentStep = ref(0);
const fridayResult = ref<Activity[]>([]);
const saturdayResults = ref<Activity[]>([]);
const sundayResults = ref<Activity[]>([]);
const isDrawing = ref(false);

const resetCounts = ref<[number, number, number]>([0, 0, 0]);

const steps = [
  {
    label: "周五",
    title: "周五晚上活动",
    description: "点击抽签，随机抽取1个周五晚上的活动",
    requiredCount: 1,
  },
  {
    label: "周六",
    title: "周六活动",
    description: "点击抽签，随机抽取4个周六的活动（不能重复）",
    requiredCount: 4,
  },
  {
    label: "周日",
    title: "周日活动",
    description: "点击抽签，随机抽取3个周日的活动（不能与周六重复）",
    requiredCount: 3,
  },
];

const currentResults = computed(() => {
  if (currentStep.value === 0) {
    return fridayResult.value;
  } else if (currentStep.value === 1) {
    return saturdayResults.value;
  } else {
    return sundayResults.value;
  }
});

const currentResetCount = computed(() => {
  return resetCounts.value[currentStep.value];
});

function handleDraw() {
  isDrawing.value = true;

  setTimeout(() => {
    if (currentStep.value === 0) {
      if (fridayResult.value.length === 0) {
        const result = drawRandom(props.fridayOptions);
        fridayResult.value = [result];
      }
    } else if (currentStep.value === 1) {
      const exclude = saturdayResults.value;
      const newResult = drawUnique(props.weekendOptions, 1, exclude);
      if (newResult.length > 0) {
        saturdayResults.value.push(newResult[0]);
      }
    } else {
      const exclude = [...saturdayResults.value, ...sundayResults.value];
      const newResult = drawUnique(props.weekendOptions, 1, exclude);
      if (newResult.length > 0) {
        sundayResults.value.push(newResult[0]);
      }
    }

    isDrawing.value = false;
  }, 1500);
}

function handleRedraw() {
  resetCounts.value[currentStep.value]++;

  if (currentStep.value === 0) {
    fridayResult.value = [];
  } else if (currentStep.value === 1) {
    saturdayResults.value.pop();
  } else {
    sundayResults.value.pop();
  }

  handleDraw();
}

function handleMaxRedraw() {
  alert("再一再二不再三");
}

function handleNextStep() {
  if (currentStep.value < steps.length - 1) {
    currentStep.value++;
  } else {
    const finalResult: CityResult = {
      type: "city",
      friday: fridayResult.value,
      saturday: saturdayResults.value,
      sunday: sundayResults.value,
    };
    emit("complete", finalResult);
  }
}

function previousStep() {
  if (currentStep.value > 0) {
    currentStep.value--;
  }
}
</script>

<style scoped>
.city-lottery {
  display: flex;
  flex-direction: column;
  gap: 2rem;
  max-width: 900px;
  margin: 0 auto;
}

.section-title {
  font-size: 1.75rem;
  font-weight: 700;
  text-align: center;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  margin-bottom: 1rem;
}

.progress-bar {
  display: flex;
  justify-content: center;
  gap: 2rem;
  margin-bottom: 2rem;
}

.progress-step {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.5rem;
  opacity: 0.4;
  transition: all 0.3s ease;
}

.progress-step.active {
  opacity: 1;
}

.progress-step.completed {
  opacity: 0.7;
}

.step-number {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 700;
  font-size: 1.125rem;
  background: #e0e0e0;
  color: #666;
  transition: all 0.3s ease;
}

.progress-step.active .step-number {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
}

.progress-step.completed .step-number {
  background: #4caf50;
  color: white;
}

.step-label {
  font-size: 0.875rem;
  font-weight: 600;
  color: #666;
}

.lottery-section {
  background: white;
  border-radius: 16px;
  padding: 2rem;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  min-height: 300px;
  display: flex;
  flex-direction: column;
}

.subsection-title {
  font-size: 1.5rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 0.5rem;
}

.step-description {
  font-size: 1rem;
  color: #666;
  margin-bottom: 2rem;
}

.drawing-animation {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
}

.lottery-box {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border-radius: 20px;
  padding: 3rem;
  box-shadow: 0 10px 40px rgba(102, 126, 234, 0.4);
}

.lottery-box-content {
  text-align: center;
}

.shake-animation {
  display: inline-block;
  animation: shake 0.5s ease-in-out infinite;
}

@keyframes shake {
  0%,
  100% {
    transform: rotate(0deg);
  }
  25% {
    transform: rotate(-15deg);
  }
  75% {
    transform: rotate(15deg);
  }
}

.lottery-icon {
  font-size: 4rem;
  display: block;
}

.drawing-text {
  font-size: 1.25rem;
  font-weight: 600;
  color: white;
  margin-top: 1rem;
}

.results-display {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
}

.results-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  width: 100%;
  max-width: 400px;
  margin-bottom: 1.5rem;
}

.results-title {
  font-size: 1.25rem;
  font-weight: 600;
  color: #333;
}

.redraw-btn {
  padding: 0.5rem 1rem;
  font-size: 0.875rem;
  font-weight: 600;
  color: white;
  background: linear-gradient(135deg, #ff6b6b 0%, #ee5a5a 100%);
  border: none;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(255, 107, 107, 0.3);
}

.redraw-btn:hover:not(.disabled) {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(255, 107, 107, 0.5);
}

.redraw-btn.disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.results-list {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  width: 100%;
  max-width: 400px;
}

.result-item {
  display: flex;
  align-items: center;
  gap: 1rem;
  padding: 1rem;
  background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
  animation: slideIn 0.5s ease forwards;
  opacity: 0;
  transform: translateX(-20px);
}

@keyframes slideIn {
  to {
    opacity: 1;
    transform: translateX(0);
  }
}

.item-number {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1rem;
  font-weight: 700;
  flex-shrink: 0;
}

.item-icon {
  font-size: 2rem;
}

.item-name {
  flex: 1;
  font-size: 1.125rem;
  font-weight: 600;
  color: #333;
}

.action-buttons {
  display: flex;
  justify-content: center;
  gap: 1rem;
  margin-top: 1.5rem;
  flex-wrap: wrap;
}

.primary-btn,
.secondary-btn {
  padding: 0.875rem 2rem;
  font-size: 1rem;
  font-weight: 600;
  border: none;
  border-radius: 10px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.primary-btn {
  color: white;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
}

.primary-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
}

.secondary-btn {
  color: #667eea;
  background: white;
  border: 2px solid #667eea;
}

.secondary-btn:hover {
  background: #667eea;
  color: white;
}

.draw-info {
  text-align: center;
  margin-top: 1rem;
}

.info-text {
  font-size: 1rem;
  color: #666;
  font-weight: 500;
}

.reset-btn {
  padding: 1rem 2rem;
  font-size: 1rem;
  font-weight: 600;
  color: #667eea;
  background: white;
  border: 2px solid #667eea;
  border-radius: 10px;
  cursor: pointer;
  transition: all 0.3s ease;
  align-self: center;
}

.reset-btn:hover {
  background: #667eea;
  color: white;
}

@media (max-width: 768px) {
  .city-lottery {
    padding: 0 1rem;
  }

  .progress-bar {
    gap: 1rem;
  }

  .step-number {
    width: 32px;
    height: 32px;
    font-size: 0.875rem;
  }

  .step-label {
    font-size: 0.75rem;
  }

  .lottery-box {
    padding: 2rem;
  }

  .lottery-icon {
    font-size: 3rem;
  }

  .drawing-text {
    font-size: 1rem;
  }

  .results-header {
    flex-direction: column;
    gap: 1rem;
  }

  .action-buttons {
    flex-direction: column;
  }

  .primary-btn,
  .secondary-btn {
    width: 100%;
  }
}
</style>
