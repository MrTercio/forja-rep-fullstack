import Button from './components/ui/Button'

function App() {
  return (
    <main className="flex min-h-screen flex-col items-center justify-center bg-zinc-950 px-6 text-white">
      <h1 className="text-center text-6xl font-black italic tracking-tight md:text-8xl">
        FORJA <span className="text-[#c5f36c]">REP</span>
      </h1>

      <p className="mt-5 text-center text-lg text-zinc-400 md:text-xl">
        Entrena. Supera tus límites. Forja tu progreso.
      </p>

      <div className="mt-10 flex flex-wrap justify-center gap-4">
        <Button>Comenzar</Button>
        <Button variant="secondary">Iniciar sesión</Button>
      </div>
    </main>
  )
}

export default App
