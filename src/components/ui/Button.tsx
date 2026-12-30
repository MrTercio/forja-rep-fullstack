import type { ButtonHTMLAttributes } from "react";
interface ButtonProps extends ButtonHTMLAttributes<HTMLButtonElement> {
    variant?: "primary" | "secondary" | "danger" }

function Button({
  children,
  variant = 'primary',
  type = 'button',
  className = '',
  ...props
}: ButtonProps) {
      const baseStyles =
    'inline-flex items-center justify-center gap-2 px-8 py-3 rounded-lg font-semibold transition-colors cursor-pointer disabled:opacity-50 disabled:cursor-not-allowed focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-[#c5f36c]'
      const variants = {
    primary:
      'bg-[#c5f36c] hover:bg-[#a8d95c] text-black',

    secondary:
      'border border-zinc-600 hover:border-[#c5f36c] text-white',

    danger:
      'bg-red-600 hover:bg-red-700 text-white',
  }
    return (
    <button
      type={type}
      className={`${baseStyles} ${variants[variant]} ${className}`}
      {...props}
    >
      {children}
    </button>
  )
}
export default Button