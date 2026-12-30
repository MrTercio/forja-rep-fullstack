interface ErrorMessageProps {
    message: string
    id?: string
    className?: string
}
function ErrorMessage({
    message,
    id,
    className = '',
}: ErrorMessageProps) {
    return (
        <p 
        id={id}
        role="alert"
        className={`text-sm text-red-500 ${className}`}
        >
        {message}
        </p>
    )
}
export default ErrorMessage
