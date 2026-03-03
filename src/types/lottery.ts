export interface Activity {
  id: number
  name: string
  icon: string
}

export interface Destination {
  id: number
  name: string
  icon: string
}

export interface CityActivities {
  fridayNight: Activity[]
  weekendDays: Activity[]
}

export interface MainOption {
  id: number
  name: string
  icon: string
}

export interface CityResult {
  type: 'city'
  friday: Activity[]
  saturday: Activity[]
  sunday: Activity[]
}

export interface OutOfCityResult {
  type: 'outOfCity'
  destination: Destination
}

export type LotteryResult = CityResult | OutOfCityResult

export interface LotteryData {
  mainOptions: MainOption[]
  cityActivities: CityActivities
  outOfCityDestinations: Destination[]
}