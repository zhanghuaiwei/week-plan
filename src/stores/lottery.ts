import { defineStore } from 'pinia'
import { ref } from 'vue'
import type { LotteryResult, Activity, Destination } from '@/types/lottery'

export const useLotteryStore = defineStore('lottery', () => {
  const currentStep = ref<'main' | 'city' | 'outOfCity' | 'result'>('main')
  const currentResult = ref<LotteryResult | null>(null)
  const showResult = ref(false)

  const fridayResult = ref<Activity[]>([])
  const saturdayResults = ref<Activity[]>([])
  const sundayResults = ref<Activity[]>([])
  const selectedDestination = ref<Destination | null>(null)

  const resetCounts = ref<[number, number, number]>([0, 0, 0])
  const outOfCityResetCount = ref(0)

  function setStep(step: typeof currentStep.value) {
    currentStep.value = step
  }

  function setResult(result: LotteryResult) {
    currentResult.value = result
  }

  function setShowResult(show: boolean) {
    showResult.value = show
  }

  function setFridayResult(result: Activity[]) {
    fridayResult.value = result
  }

  function setSaturdayResults(results: Activity[]) {
    saturdayResults.value = results
  }

  function setSundayResults(results: Activity[]) {
    sundayResults.value = results
  }

  function setSelectedDestination(destination: Destination | null) {
    selectedDestination.value = destination
  }

  function incrementResetCount(stepIndex: number) {
    resetCounts.value[stepIndex]++
  }

  function incrementOutOfCityResetCount() {
    outOfCityResetCount.value++
  }

  function reset() {
    currentStep.value = 'main'
    currentResult.value = null
    showResult.value = false
    fridayResult.value = []
    saturdayResults.value = []
    sundayResults.value = []
    selectedDestination.value = null
    resetCounts.value = [0, 0, 0]
    outOfCityResetCount.value = 0
  }

  return {
    currentStep,
    currentResult,
    showResult,
    fridayResult,
    saturdayResults,
    sundayResults,
    selectedDestination,
    resetCounts,
    outOfCityResetCount,
    setStep,
    setResult,
    setShowResult,
    setFridayResult,
    setSaturdayResults,
    setSundayResults,
    setSelectedDestination,
    incrementResetCount,
    incrementOutOfCityResetCount,
    reset
  }
})