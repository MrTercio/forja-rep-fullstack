function App() {
  return (
    <main className="min-h-screen bg-zinc-950 text-white flex flex-col items-center justify-center px-6">

      <h1 className="text-6xl md:text-8xl font-black italic tracking-tight">
        FORJA <span className="text-[#c5f36c]">REP</span>
      </h1>

      <p className="text-zinc-400 text-lg md:text-xl mt-5 text-center">
        Entrena. Supera tus límites. Forja tu progreso.
      </p>

      <div className="flex flex-wrap justify-center gap-4 mt-10">

        <button className="bg-[#c5f36c] hover:bg-[#a8d95c] text-black font-bold px-8 py-3 rounded-lg transition-colors cursor-pointer">
          Comenzar
        </button>

        <button className="border border-zinc-600 hover:border-[#c5f36c] text-white font-semibold px-8 py-3 rounded-lg transition-colors cursor-pointer">
          Iniciar sesión
        </button>

      </div>

    </main>
  )
}

export default App
