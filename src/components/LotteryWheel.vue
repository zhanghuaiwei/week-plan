<template>
  <div class="lottery-wheel">
    <div class="wheel-container">
      <div
        class="wheel"
        :class="{ spinning: isSpinning }"
        :style="{ transform: isSpinning ? `rotate(${rotation}deg)` : 'none' }"
      >
        <div
          v-for="(option, index) in options"
          :key="option.id"
          class="wheel-item"
          :style="{ transform: `rotate(${index * (360 / options.length)}deg)` }"
        >
          <div class="wheel-item-content">
            <span class="icon">{{ option.icon }}</span>
            <span class="name">{{ option.name }}</span>
          </div>
        </div>
      </div>
      <div class="wheel-pointer"></div>
    </div>

    <div v-if="selectedOption" class="result-section">
      <div class="result-display">
        <span class="result-icon">{{ selectedOption.icon }}</span>
        <span class="result-text">{{ selectedOption.name }}</span>
      </div>
      <div class="result-actions">
        <button v-if="resetCount < 2" class="redraw-btn" @click="handleRedraw">
          🔄 重新抽签 ({{ 2 - resetCount }}次机会)
        </button>
        <button v-else class="redraw-btn disabled" @click="handleMaxRedraw">
          🔄 重新抽签
        </button>
        <button class="confirm-btn" @click="confirmSelection">确认选择</button>
      </div>
    </div>

    <button
      v-else
      class="draw-button"
      :disabled="isSpinning"
      @click="startDraw"
    >
      {{ isSpinning ? "抽签中..." : "开始抽签" }}
    </button>
  </div>
</template>

<script setup lang="ts">
import { ref } from "vue";
import { drawLottery } from "@/utils/lottery";
import type { MainOption } from "@/types/lottery";

interface Props {
  options: MainOption[];
}

const props = defineProps<Props>();

const emit = defineEmits<{
  draw: [option: MainOption];
}>();

const isSpinning = ref(false);
const rotation = ref(0);
const selectedOption = ref<MainOption | null>(null);
const resetCount = ref(0);

function startDraw() {
  isSpinning.value = true;
  const result = drawLottery(props.options);
  const resultIndex = props.options.findIndex((opt) => opt.id === result.id);
  const segmentAngle = 360 / props.options.length;
  const targetAngle = 360 - resultIndex * segmentAngle - segmentAngle / 2;
  const spins = 5;
  const totalRotation = spins * 360 + targetAngle;

  rotation.value = totalRotation;

  setTimeout(() => {
    isSpinning.value = false;
    selectedOption.value = result;
  }, 3000);
}

function handleRedraw() {
  resetCount.value++;
  selectedOption.value = null;
  startDraw();
}

function handleMaxRedraw() {
  alert("再一再二不再三");
}

function confirmSelection() {
  if (selectedOption.value) {
    emit("draw", selectedOption.value);
  }
}
</script>

<style scoped>
.lottery-wheel {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 2rem;
}

.wheel-container {
  position: relative;
  width: 300px;
  height: 300px;
}

.wheel {
  width: 100%;
  height: 100%;
  border-radius: 50%;
  position: relative;
  transition: transform 3s cubic-bezier(0.17, 0.67, 0.12, 0.99);
  background: conic-gradient(
    from 0deg,
    #667eea 0deg 180deg,
    #764ba2 180deg 360deg
  );
  box-shadow:
    0 10px 40px rgba(102, 126, 234, 0.4),
    inset 0 0 20px rgba(255, 255, 255, 0.1);
}

.wheel::before {
  content: "";
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 60px;
  height: 60px;
  background: white;
  border-radius: 50%;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
  z-index: 5;
}

.wheel::after {
  content: "🎯";
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  font-size: 1.5rem;
  z-index: 6;
}

.wheel-item {
  position: absolute;
  width: 50%;
  height: 50%;
  top: 0;
  right: 0;
  transform-origin: bottom left;
  display: flex;
  align-items: center;
  justify-content: center;
}

.wheel-item:nth-child(odd) .wheel-item-content {
  background: rgba(255, 255, 255, 0.2);
}

.wheel-item:nth-child(even) .wheel-item-content {
  background: rgba(255, 255, 255, 0.1);
}

.wheel-item-content {
  width: 100%;
  height: 100%;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 1rem;
  border-radius: 0 50% 0 0;
  clip-path: polygon(0 0, 100% 0, 100% 100%);
}

.icon {
  font-size: 2rem;
  margin-bottom: 0.25rem;
}

.name {
  font-size: 0.875rem;
  font-weight: 600;
  color: white;
  text-align: center;
  white-space: nowrap;
}

.wheel-pointer {
  position: absolute;
  top: -10px;
  left: 50%;
  transform: translateX(-50%);
  width: 0;
  height: 0;
  border-left: 15px solid transparent;
  border-right: 15px solid transparent;
  border-top: 30px solid #ff6b6b;
  z-index: 10;
  filter: drop-shadow(0 2px 4px rgba(0, 0, 0, 0.3));
}

.result-section {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.5rem;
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

.result-display {
  display: flex;
  align-items: center;
  gap: 1rem;
  padding: 1.5rem 2.5rem;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border-radius: 16px;
  box-shadow: 0 4px 20px rgba(102, 126, 234, 0.4);
}

.result-icon {
  font-size: 3rem;
}

.result-text {
  font-size: 1.5rem;
  font-weight: 700;
  color: white;
}

.result-actions {
  display: flex;
  gap: 1rem;
  flex-wrap: wrap;
  justify-content: center;
}

.redraw-btn,
.confirm-btn {
  padding: 0.875rem 1.75rem;
  font-size: 1rem;
  font-weight: 600;
  border: none;
  border-radius: 10px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.redraw-btn {
  color: white;
  background: linear-gradient(135deg, #ff6b6b 0%, #ee5a5a 100%);
  box-shadow: 0 4px 15px rgba(255, 107, 107, 0.4);
}

.redraw-btn:hover:not(.disabled) {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(255, 107, 107, 0.6);
}

.redraw-btn.disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.confirm-btn {
  color: white;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
}

.confirm-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
}

.draw-button {
  padding: 1rem 3rem;
  font-size: 1.125rem;
  font-weight: 600;
  color: white;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border: none;
  border-radius: 50px;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
}

.draw-button:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
}

.draw-button:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

@media (max-width: 768px) {
  .wheel-container {
    width: 250px;
    height: 250px;
  }

  .icon {
    font-size: 1.5rem;
  }

  .name {
    font-size: 0.75rem;
  }

  .result-display {
    padding: 1.25rem 2rem;
    flex-direction: column;
    gap: 0.5rem;
  }

  .result-icon {
    font-size: 2.5rem;
  }

  .result-text {
    font-size: 1.25rem;
  }

  .result-actions {
    flex-direction: column;
    width: 100%;
  }

  .redraw-btn,
  .confirm-btn {
    width: 100%;
  }

  .draw-button {
    padding: 0.875rem 2rem;
    font-size: 1rem;
  }
}
</style>
