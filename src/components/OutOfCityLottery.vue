<template>
  <div class="out-of-city-lottery">
    <h2 class="section-title">🌄 市外周末计划</h2>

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

    <div v-else-if="selectedDestination" class="result-section">
      <div class="result-header">
        <h3 class="result-title">你的周末目的地是：</h3>
        <button v-if="resetCount < 2" class="redraw-btn" @click="handleRedraw">
          🔄 重新抽签 ({{ 2 - resetCount }}次机会)
        </button>
        <button v-else class="redraw-btn disabled" @click="handleMaxRedraw">
          🔄 重新抽签
        </button>
      </div>
      <div class="result-display">
        <span class="result-icon">{{ selectedDestination.icon }}</span>
        <span class="result-text">{{ selectedDestination.name }}</span>
      </div>
      <button class="complete-btn" @click="handleComplete">✅ 完成计划</button>
    </div>

    <div v-else class="draw-section">
      <p class="draw-description">点击下方按钮，随机抽取一个周末目的地</p>
      <button class="draw-btn" @click="drawDestination">
        🎲 随机抽取目的地
      </button>
    </div>

    <button class="reset-btn" @click="$emit('reset')">重新开始</button>
  </div>
</template>

<script setup lang="ts">
import { ref } from "vue";
import { drawLottery } from "@/utils/lottery";
import type { Destination, OutOfCityResult } from "@/types/lottery";

interface Props {
  destinations: Destination[];
}

const props = defineProps<Props>();

const emit = defineEmits<{
  reset: [];
  complete: [result: OutOfCityResult];
}>();

const selectedDestination = ref<Destination | null>(null);
const isDrawing = ref(false);
const resetCount = ref(0);

function drawDestination() {
  isDrawing.value = true;

  setTimeout(() => {
    selectedDestination.value = drawLottery(props.destinations);
    isDrawing.value = false;
  }, 1500);
}

function handleRedraw() {
  resetCount.value++;
  selectedDestination.value = null;
  drawDestination();
}

function handleMaxRedraw() {
  alert("再一再二不再三");
}

function handleComplete() {
  if (selectedDestination.value) {
    const finalResult: OutOfCityResult = {
      type: "outOfCity",
      destination: selectedDestination.value,
    };
    emit("complete", finalResult);
  }
}
</script>

<style scoped>
.out-of-city-lottery {
  display: flex;
  flex-direction: column;
  gap: 2rem;
  max-width: 600px;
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

.drawing-animation {
  background: white;
  border-radius: 16px;
  padding: 3rem;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  text-align: center;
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

.result-section {
  background: white;
  border-radius: 16px;
  padding: 3rem;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  text-align: center;
  animation: fadeIn 0.5s ease;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.result-header {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 1rem;
  margin-bottom: 2rem;
  flex-wrap: wrap;
}

.result-title {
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

.result-display {
  display: inline-flex;
  align-items: center;
  gap: 1.5rem;
  padding: 2rem 3rem;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border-radius: 16px;
  box-shadow: 0 4px 20px rgba(102, 126, 234, 0.4);
  margin-bottom: 2rem;
}

.result-icon {
  font-size: 4rem;
}

.result-text {
  font-size: 2rem;
  font-weight: 700;
  color: white;
}

.complete-btn {
  width: 100%;
  padding: 1.5rem;
  font-size: 1.25rem;
  font-weight: 600;
  color: white;
  background: linear-gradient(135deg, #4caf50 0%, #45a049 100%);
  border: none;
  border-radius: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 4px 15px rgba(76, 175, 80, 0.4);
}

.complete-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(76, 175, 80, 0.6);
}

.draw-section {
  background: white;
  border-radius: 16px;
  padding: 3rem;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  text-align: center;
}

.draw-description {
  font-size: 1.125rem;
  color: #666;
  margin-bottom: 2rem;
  line-height: 1.6;
}

.draw-btn {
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

.draw-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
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
  .out-of-city-lottery {
    padding: 0 1rem;
  }

  .drawing-animation,
  .result-section,
  .draw-section {
    padding: 2rem;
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

  .result-header {
    flex-direction: column;
    gap: 1rem;
  }

  .result-display {
    padding: 1.5rem 2rem;
    flex-direction: column;
    gap: 1rem;
  }

  .result-icon {
    font-size: 3rem;
  }

  .result-text {
    font-size: 1.5rem;
  }

  .draw-description {
    font-size: 1rem;
  }

  .draw-btn {
    padding: 1.25rem;
    font-size: 1.125rem;
  }
}
</style>
