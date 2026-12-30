import { useEffect, useRef, useId } from 'react'
import type { ReactNode } from 'react'
import { X } from 'lucide-react'

interface ModalProps {
  isOpen: boolean
  onClose: () => void
  title: string
  children: ReactNode
}

function Modal({
  isOpen,
  onClose,
  title,
  children
}: ModalProps) {

  const dialogRef = useRef<HTMLDialogElement>(null)
  const titleId = useId()

  useEffect(() => {
    const dialog = dialogRef.current

    if (!dialog) return

    if (isOpen) {
      dialog.showModal()
    } else {
      dialog.close()
    }

    return () => {
      dialog.close()
    }
  }, [isOpen])

  return (
    <dialog
      ref={dialogRef}
      aria-labelledby={titleId}
      onCancel={(event) => {
        event.preventDefault()
        onClose()
      }}
      className="m-auto w-11/12 max-w-lg rounded-2xl border border-zinc-800 bg-zinc-900 p-6 text-white backdrop:bg-black/70 backdrop:backdrop-blur-sm"
    >

      <div className="flex items-center justify-between mb-6">

        <h2
          id={titleId}
          className="text-2xl font-bold"
        >
          {title}
        </h2>

        <button
          type="button"
          onClick={onClose}
          aria-label="Cerrar ventana"
          className="text-zinc-400 hover:text-[#c5f36c] transition-colors cursor-pointer"
        >
          <X size={24} />
        </button>

      </div>

      <div className="text-zinc-300">
        {children}
      </div>

    </dialog>
  )
}

export default Modal