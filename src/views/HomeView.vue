<template>
  <div class="home-view">
    <header class="home-view__header">
      <h1 class="home-view__title">🎯 周末计划抽签</h1>
      <p class="home-view__subtitle">让命运决定你的周末安排</p>
    </header>

    <main class="home-view__content">
      <FadeTransition name="slide-up" mode="out-in">
        <LotteryWheel
          v-if="store.currentStep === 'main'"
          :options="lotteryData.mainOptions"
          @draw="handleMainDraw"
        />
      </FadeTransition>

      <FadeTransition name="slide-up" mode="out-in">
        <CityLottery
          v-if="store.currentStep === 'city'"
          :friday-options="lotteryData.cityActivities.fridayNight"
          :weekend-options="lotteryData.cityActivities.weekendDays"
          @complete="handleCityComplete"
        />
      </FadeTransition>

      <FadeTransition name="slide-up" mode="out-in">
        <OutOfCityLottery
          v-if="store.currentStep === 'outOfCity'"
          :destinations="lotteryData.outOfCityDestinations"
          @complete="handleOutOfCityComplete"
        />
      </FadeTransition>

      <FadeTransition name="slide-up" mode="out-in">
        <FinalResult
          v-if="store.currentStep === 'result'"
          :result="store.currentResult"
          @restart="handleRestart"
        />
      </FadeTransition>
    </main>
  </div>
</template>

<script setup lang="ts">
import { lotteryData } from '@/data'
import { useLotteryStore } from '@/stores/lottery'
import LotteryWheel from '@/components/LotteryWheel.vue'
import CityLottery from '@/components/CityLottery.vue'
import OutOfCityLottery from '@/components/OutOfCityLottery.vue'
import FinalResult from '@/components/FinalResult.vue'
import FadeTransition from '@/components/ui/FadeTransition.vue'

const store = useLotteryStore()

function handleMainDraw(result: typeof lotteryData.mainOptions[0]) {
  store.setResult(result)
  store.setShowResult(true)

  setTimeout(() => {
    store.setShowResult(false)
    if (result.id === 1) {
      store.setStep('city')
    } else {
      store.setStep('outOfCity')
    }
  }, 2000)
}

function handleCityComplete(result: any) {
  store.setResult(result)
  store.setStep('result')
}

function handleOutOfCityComplete(result: any) {
  store.setResult(result)
  store.setStep('result')
}

function handleRestart() {
  store.reset()
  store.setStep('main')
}
</script>

<style scoped>
.home-view {
  min-height: 100vh;
  background: var(--gradient-primary);
  padding: var(--spacing-xl) var(--spacing-md);
  position: relative;
  overflow: hidden;
}

.home-view::before {
  content: '';
  position: absolute;
  top: -50%;
  left: -50%;
  width: 200%;
  height: 200%;
  background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 50%);
  animation: rotate 30s linear infinite;
  pointer-events: none;
}

@keyframes rotate {
  from {
    transform: rotate(0deg);
  }
  to {
    transform: rotate(360deg);
  }
}

.home-view__header {
  text-align: center;
  margin-bottom: var(--spacing-2xl);
  position: relative;
  z-index: 1;
}

.home-view__title {
  font-size: var(--font-size-5xl);
  font-weight: var(--font-weight-extrabold);
  color: white;
  margin-bottom: var(--spacing-sm);
  text-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
  letter-spacing: -0.02em;
  line-height: var(--line-height-tight);
  background: linear-gradient(135deg, #ffffff 0%, rgba(255, 255, 255, 0.9) 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  animation: slideDown 0.6s ease-out;
}

.home-view__subtitle {
  font-size: var(--font-size-xl);
  color: rgba(255, 255, 255, 0.95);
  font-weight: var(--font-weight-medium);
  line-height: var(--line-height-relaxed);
  animation: slideDown 0.6s ease-out 0.1s both;
}

.home-view__content {
  max-width: 1200px;
  margin: 0 auto;
  position: relative;
  z-index: 1;
}

@media (max-width: 1024px) {
  .home-view {
    padding: var(--spacing-lg) var(--spacing-md);
  }
  
  .home-view__header {
    margin-bottom: var(--spacing-xl);
  }
  
  .home-view__title {
    font-size: 2.5rem;
  }
  
  .home-view__subtitle {
    font-size: var(--font-size-lg);
  }
}

@media (max-width: 768px) {
  .home-view {
    padding: var(--spacing-md) var(--spacing-sm);
  }
  
  .home-view__header {
    margin-bottom: var(--spacing-lg);
  }
  
  .home-view__title {
    font-size: 2rem;
  }
  
  .home-view__subtitle {
    font-size: var(--font-size-base);
  }
}

@media (max-width: 480px) {
  .home-view {
    padding: var(--spacing-sm);
  }
  
  .home-view__header {
    margin-bottom: var(--spacing-md);
  }
  
  .home-view__title {
    font-size: 1.75rem;
  }
  
  .home-view__subtitle {
    font-size: var(--font-size-sm);
  }
}

@media (max-width: 320px) {
  .home-view__title {
    font-size: 1.5rem;
  }
  
  .home-view__subtitle {
    font-size: 0.875rem;
  }
}

@media (prefers-reduced-motion: reduce) {
  .home-view::before {
    animation: none;
  }
  
  .home-view__title,
  .home-view__subtitle {
    animation: none;
  }
}
</style>