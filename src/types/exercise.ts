// Campos que utiliza la biblioteca. Los identificadores de la muestra son locales.
export interface Exercise {
  readonly id: number
  name: string
  muscleGroup: string
  equipment: string | null
  instructions: string | null
}
