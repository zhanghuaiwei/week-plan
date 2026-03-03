import type { Activity, Destination } from '@/types/lottery'

export function drawLottery<T extends Activity | Destination>(options: T[]): T {
  const randomIndex = Math.floor(Math.random() * options.length)
  return options[randomIndex]
}

export function drawUnique<T extends Activity | Destination>(
  options: T[],
  count: number,
  exclude: (T | Activity)[] = []
): T[] {
  const availableOptions = options.filter(
    (option) => !exclude.some((excluded) => excluded.id === option.id)
  )

  if (availableOptions.length < count) {
    return []
  }

  const shuffled = [...availableOptions].sort(() => Math.random() - 0.5)
  return shuffled.slice(0, count)
}