import { useState, type ReactNode } from 'react'
import catalog from '../data/exercises.json'
import { ExerciseContext } from './ExerciseContext'

export function ExerciseProvider({ children }: { children: ReactNode }) {
  const [selectedIds, setSelectedIds] = useState<number[]>([])

  function toggleExercise(id: number) {
    setSelectedIds(previous =>
      previous.includes(id)
        ? previous.filter(current => current !== id)
        : [...previous, id]
    )
  }

  return (
    <ExerciseContext.Provider value={{ exercises: catalog, selectedIds, toggleExercise }}>
      {children}
    </ExerciseContext.Provider>
  )
}
