import type { InputHTMLAttributes } from 'react'
import ErrorMessage from './ErrorMessage'
interface InputProps extends InputHTMLAttributes<HTMLInputElement> {
    id : string
    label : string
    error?: string
}
function Input ({
    id,
    label,
    error,
    type = 'text',
    className = '',
    ...props
}: InputProps) {  
      const baseStyles =
    'w-full rounded-lg border bg-zinc-900 px-4 py-3 text-white placeholder:text-zinc-500 outline-none transition-colors disabled:opacity-50 disabled:cursor-not-allowed'

   const inputStyles = error
    ? 'border-red-500 focus:ring-2 focus:ring-red-500'
    : 'border-zinc-700 focus:border-[#c5f36c] focus:ring-2 focus:ring-[#c5f36c]'
 return (
    <div className="flex flex-col gap-2 w-full">

      <label
        htmlFor={id}
        className="text-sm font-medium text-zinc-200"
      >
        {label}
      </label>

      <input
        id={id}
        type={type}
        className={`${baseStyles} ${inputStyles} ${className}`}
        aria-invalid={Boolean(error)}
        aria-describedby={error ? `${id}-error` : undefined}
        {...props}
      />

      {error && (
       <ErrorMessage
       id={`${id}-error`}
       message={error}
        />
      )}

    </div>
  )
}

export default Input