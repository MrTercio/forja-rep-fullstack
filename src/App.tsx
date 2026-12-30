import { BrowserRouter, Route, Routes } from 'react-router-dom'
import { ExerciseProvider } from './context/ExerciseProvider'
import HomePage from './pages/HomePage'
import ExercisesPage from './pages/ExercisesPage'

export default function App() {
  return (
    <BrowserRouter>
      <ExerciseProvider>
        <Routes>
          <Route path="/" element={<HomePage />} />
          <Route path="/ejercicios" element={<ExercisesPage />} />
        </Routes>
      </ExerciseProvider>
    </BrowserRouter>
  )
}
