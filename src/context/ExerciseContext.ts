import { createContext } from 'react'
import type { Exercise } from '../types/exercise'

interface ExerciseState {
  exercises: readonly Exercise[]
  selectedIds: number[]
  toggleExercise: (id: number) => void
}

export const ExerciseContext = createContext<ExerciseState | null>(null)
