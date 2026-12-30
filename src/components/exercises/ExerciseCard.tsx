import { Check, Plus } from 'lucide-react'
import { useExercises } from '../../hooks/useExercises'
import type { Exercise } from '../../types/exercise'

interface ExerciseCardProps {
  exercise: Exercise
  onDetails: (exercise: Exercise) => void
}

export default function ExerciseCard({ exercise, onDetails }: ExerciseCardProps) {
  const { selectedIds, toggleExercise } = useExercises()
  const selected = selectedIds.includes(exercise.id)

  return (
    <article className={`flex items-center gap-3 rounded-2xl border p-5 transition-colors ${
      selected ? 'border-[#c5f36c] bg-[#192111]' : 'border-zinc-800 bg-zinc-900'
    }`}>
      <div className="min-w-0 flex-1">
        <p className="text-sm font-semibold text-[#c5f36c]">{exercise.muscleGroup}</p>
        <h2 className="mt-1 text-lg font-bold leading-tight">{exercise.name}</h2>
        <p className="mt-1 text-sm text-zinc-400">{exercise.equipment ?? 'Sin especificar'}</p>
        <button
          type="button"
          className="mt-3 cursor-pointer text-sm underline underline-offset-4 hover:text-[#c5f36c]"
          aria-label={`Ver instrucciones de ${exercise.name}`}
          onClick={() => onDetails(exercise)}
        >
          Ver instrucciones
        </button>
      </div>
      <button
        type="button"
        aria-label={`Seleccionar ${exercise.name}`}
        aria-pressed={selected}
        onClick={() => toggleExercise(exercise.id)}
        className="grid size-11 shrink-0 cursor-pointer place-items-center rounded-full border border-zinc-600 hover:border-[#c5f36c] aria-pressed:border-[#c5f36c] aria-pressed:bg-[#c5f36c] aria-pressed:text-black"
      >
        {selected ? <Check aria-hidden="true" /> : <Plus aria-hidden="true" />}
      </button>
    </article>
  )
}
