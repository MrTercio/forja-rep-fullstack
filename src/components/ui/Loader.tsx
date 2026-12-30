import { LoaderCircle } from 'lucide-react'

interface LoaderProps {
    message?: string
    size?: number
    className?: string
}

function Loader ({
    message = 'Cargando...',
    size = 40,
    className = '',
}: LoaderProps) {
    return (
        <div
        className={`flex flex-col items-center justify-center gap-3 ${className}`}
        role="status"
        >
            <LoaderCircle 
            size={size} 
            className="text-[#c5f36c] motion-safe:animate-spin" 
            aria-hidden="true"
            />
            <span className="text-sm text-zinc-300">
                {message}
            </span>

        </div>
    )
}
export default Loader