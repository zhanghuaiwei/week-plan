import type { LotteryData } from '@/types/lottery'
import { mainOptions } from './mainOptions'
import { fridayActivities, weekendActivities } from './activities'
import { destinations } from './destinations'

export const lotteryData: LotteryData = {
  mainOptions,
  cityActivities: {
    fridayNight: fridayActivities,
    weekendDays: weekendActivities
  },
  outOfCityDestinations: destinations
}