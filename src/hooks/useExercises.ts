import { useContext } from 'react'
import { ExerciseContext } from '../context/ExerciseContext'

export function useExercises() {
  const context = useContext(ExerciseContext)
  if (!context) throw new Error('useExercises requiere ExerciseProvider')
  return context
}
