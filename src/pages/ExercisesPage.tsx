import { useState } from 'react'
import { Link } from 'react-router-dom'
import { ArrowLeft } from 'lucide-react'
import ExerciseCard from '../components/exercises/ExerciseCard'
import Button from '../components/ui/Button'
import Input from '../components/ui/Input'
import Modal from '../components/ui/Modal'
import { useExercises } from '../hooks/useExercises'
import type { Exercise } from '../types/exercise'

function normalize(text: string) {
  return text.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '')
}

export default function ExercisesPage() {
  const { exercises, selectedIds } = useExercises()
  const [query, setQuery] = useState('')
  const [group, setGroup] = useState('Todos')
  const [onlySelected, setOnlySelected] = useState(false)
  const [detail, setDetail] = useState<Exercise | null>(null)

  const groups = ['Todos', ...new Set(exercises.map(item => item.muscleGroup))]
  const search = normalize(query.trim())
  const filtered = exercises.filter(item =>
    (group === 'Todos' || item.muscleGroup === group) &&
    normalize(item.name).includes(search) &&
    (!onlySelected || selectedIds.includes(item.id))
  )

  function resetFilters() {
    setQuery('')
    setGroup('Todos')
    setOnlySelected(false)
  }

  return (
    <main className="min-h-screen bg-zinc-950 text-white">
      <div className="mx-auto max-w-6xl px-5 py-7 sm:px-8 sm:py-10">
        <header className="flex flex-wrap items-center justify-between gap-3 border-b border-zinc-800 pb-5">
          <Link to="/" className="flex items-center gap-2 text-xl font-black italic" aria-label="Volver al inicio">
            <ArrowLeft size={18} aria-hidden="true" />
            <span>FORJA <span className="text-[#c5f36c]">REP</span></span>
          </Link>
          <button
            type="button"
            aria-pressed={onlySelected}
            onClick={() => setOnlySelected(!onlySelected)}
            className="cursor-pointer rounded-full border border-zinc-700 px-4 py-2 text-sm font-semibold hover:border-[#c5f36c] aria-pressed:bg-[#c5f36c] aria-pressed:text-black"
          >
            Seleccionados ({selectedIds.length})
          </button>
        </header>

        <div className="my-7 flex flex-col gap-5 md:flex-row md:items-end md:justify-between">
          <div>
            <h1 className="text-4xl font-black tracking-tight sm:text-5xl">Biblioteca de ejercicios</h1>
            <p className="mt-2 text-zinc-400">Usá el botón + para seleccionar ejercicios y la marca ✓ para quitarlos.</p>
          </div>
          <div className="md:w-72">
            <Input id="exercise-search" type="search" label="Buscar por nombre"
              placeholder="Ej. Press de banca" value={query}
              onChange={event => setQuery(event.target.value)} />
          </div>
        </div>

        <div role="group" aria-label="Grupo muscular" className="flex flex-wrap gap-2">
          {groups.map(name => (
            <button type="button" key={name}
              aria-pressed={group === name}
              onClick={() => setGroup(name)}
              className="cursor-pointer rounded-xl border border-zinc-800 bg-zinc-900 px-4 py-2.5 text-sm font-semibold hover:border-[#c5f36c] aria-pressed:bg-[#c5f36c] aria-pressed:text-black"
            >
              {name}
            </button>
          ))}
        </div>

        <div className="my-5 flex flex-wrap items-center justify-between gap-2 text-sm text-zinc-400">
          <p role="status">{filtered.length} de {exercises.length} ejercicios</p>
          <button type="button" className="cursor-pointer underline underline-offset-4 hover:text-white" onClick={resetFilters}>
            Limpiar filtros
          </button>
        </div>

        {filtered.length === 0 ? (
          <p className="rounded-2xl border border-zinc-800 p-8 text-center">
            {onlySelected && selectedIds.length === 0
              ? 'Todavía no seleccionaste ejercicios. Limpiá los filtros para ver el catálogo.'
              : 'No hay ejercicios con esos filtros. Probá con otro nombre o grupo muscular.'}
          </p>
        ) : (
          <section aria-label="Ejercicios" className="grid gap-4 md:grid-cols-2 lg:grid-cols-3">
            {filtered.map(item => (
              <ExerciseCard key={item.id} exercise={item} onDetails={setDetail} />
            ))}
          </section>
        )}

        <Modal isOpen={detail !== null} onClose={() => setDetail(null)} title={detail?.name ?? 'Ejercicio'}>
          <p className="font-semibold text-[#c5f36c]">{detail?.muscleGroup} · {detail?.equipment ?? 'Sin especificar'}</p>
          <p className="my-5">{detail?.instructions ?? 'Instrucciones pendientes.'}</p>
          <Button onClick={() => setDetail(null)}>Cerrar</Button>
        </Modal>
      </div>
    </main>
  )
}
