import Button from './Button'
import Modal from './Modal'

interface ConfirmDialogProps {
    isOpen: boolean
    title : string
    message: string
    confirmText?: string
    onCancel: () => void
    onConfirm: () => void
}
export default function ConfirmDialog({
    isOpen,
    title,
    message,
    confirmText = 'Confirmar',
    onCancel,
    onConfirm,
}: ConfirmDialogProps) {
    return (
        <Modal
            isOpen={isOpen}
            onClose={onCancel}
            title={title}
        >
            <p className="mt-3">{message}</p>
                  <div className="mt-6 flex flex-col gap-3 sm:flex-row sm:justify-end">

        <Button
          variant="secondary"
          onClick={onCancel}
        >
          Cancelar
        </Button>

        <Button
          variant="danger"
          onClick={onConfirm}
        >
          {confirmText}
        </Button>

      </div>

    </Modal>
  )
}