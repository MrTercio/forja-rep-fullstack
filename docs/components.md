# Componentes de interfaz de Forja Rep

La [portada](../src/App.tsx) utiliza dos instancias de `Button` para presentar las acciones principales. Los demás componentes se prepararon para los formularios, el catálogo y la gestión de rutinas. Están en [src/components/ui](../src/components/ui), con propiedades tipadas en TypeScript y estilos de Tailwind CSS.

| Componente | Responsabilidad | Ejemplo de uso |
|---|---|---|
| [Button](../src/components/ui/Button.tsx) | Ejecutar una acción | Iniciar sesión |
| [Input](../src/components/ui/Input.tsx) | Recoger un valor y mostrar su etiqueta | Correo electrónico |
| [ErrorMessage](../src/components/ui/ErrorMessage.tsx) | Comunicar un error | Nombre de usuario ocupado |
| [Loader](../src/components/ui/Loader.tsx) | Indicar una espera | Carga de ejercicios |
| [Modal](../src/components/ui/Modal.tsx) | Mostrar contenido en una ventana | Técnica de un ejercicio |
| [ConfirmDialog](../src/components/ui/ConfirmDialog.tsx) | Solicitar una decisión | Confirmar la eliminación de una rutina |

## 1. Button

`ButtonProps` amplía los atributos de un botón HTML. Admite `children` para el contenido, `onClick` para la acción, `disabled` para desactivarlo y `className` para añadir estilos. El tipo predeterminado es `button` para evitar envíos accidentales de formularios.

| Variante | Aspecto | Uso |
|---|---|---|
| `primary` (predeterminada) | Verde lima | Acción principal |
| `secondary` | Fondo transparente y borde gris | Acción alternativa |
| `danger` | Rojo | Acción destructiva |

```tsx
<Button>Comenzar</Button>
<Button variant="secondary">Iniciar sesión</Button>
```

## 2. Input

`InputProps` amplía los atributos de una entrada HTML. Requiere `id` y `label` de tipo `string`. El identificador debe ser único en la página. El tipo predeterminado es `text`. El formulario puede controlar el campo mediante `value` y `onChange`.

Si recibe un texto en la propiedad opcional `error`, cambia el borde a rojo, activa `aria-invalid` y enlaza el campo con un `ErrorMessage` mediante `aria-describedby`. El formulario decide cuándo mostrar el error.

```tsx
<Input id="correo" label="Correo electrónico" type="email" placeholder="usuario@ejemplo.com" />
```

## 3. ErrorMessage

`message` es un texto obligatorio. `id` y `className` son cadenas opcionales. Se aplica `role="alert"` para comunicar el error cuando aparece. Puede utilizarse dentro de un campo o como aviso general.

```tsx
<ErrorMessage message="No se pudo cargar el catálogo." />
```

## 4. Loader

El componente muestra un icono de Lucide y un texto con `role="status"`. El icono respeta la preferencia de movimiento reducido. La página que lo utiliza decide cuándo mostrarlo y ocultarlo.

| Propiedad opcional | Tipo | Valor inicial |
|---|---|---|
| `message` | `string` | `Cargando...` |
| `size` | `number` | `40` píxeles |
| `className` | `string` | Cadena vacía |

```tsx
<Loader message="Cargando ejercicios..." size={45} className="mt-8" />
```

## 5. Modal

La página controla la apertura con un booleano. El componente utiliza `useRef` para acceder a `<dialog>`, `useEffect` para sincronizarlo con `isOpen` y `useId` para asociar el título a la ventana. Tanto la X como Escape invocan `onClose`.

| Propiedad obligatoria | Tipo | Función |
|---|---|---|
| `isOpen` | `boolean` | Indica cuándo abrir el diálogo |
| `onClose` | `() => void` | Permite a la página actualizar el estado de apertura |
| `title` | `string` | Identifica la ventana |
| `children` | `ReactNode` | Contenido que se muestra dentro |

Ejemplo dentro de un componente que declara `const [abierto, setAbierto] = useState(false)`.

```tsx
<Modal isOpen={abierto} onClose={() => setAbierto(false)} title="Press de banca">
  <p>Pecho · Barra y banco plano</p>
  <Button onClick={() => setAbierto(false)}>Cerrar</Button>
</Modal>
```

## 6. ConfirmDialog

Combina un `Modal` y dos botones. En pantallas estrechas los botones se apilan y a partir del punto de ruptura `sm` se alinean en una fila. La página que lo utiliza gestiona el resultado de la decisión y el cierre.

| Propiedad | Tipo | Comportamiento |
|---|---|---|
| `isOpen` | `boolean` | Controla la visibilidad |
| `title` | `string` | Plantea la pregunta |
| `message` | `string` | Explica la consecuencia |
| `confirmText` | `string` opcional | Muestra «Confirmar» si se omite |
| `onCancel` | `() => void` | Se ejecuta al cancelar, pulsar la X o usar Escape |
| `onConfirm` | `() => void` | Se ejecuta al pulsar el botón rojo |

En la prueba, la función `terminar` cerraba la ventana y actualizaba un mensaje local. La demostración no enviaba solicitudes de eliminación.

```tsx
<ConfirmDialog
  isOpen={abierto}
  title="¿Eliminar rutina?"
  message="Esta prueba no borrará ningún dato."
  confirmText="Eliminar"
  onCancel={() => terminar('Acción cancelada')}
  onConfirm={() => terminar('Eliminación simulada')}
/>
```

## 7. Composición y pruebas

```text
Input                   ConfirmDialog
└── ErrorMessage        └── Modal
                            ├── Button (Cancelar)
                            └── Button (Eliminar)
```

Al compartir estos componentes, la decisión de cómo presentar un error o cerrar una ventana se mantiene en un solo lugar. Las páginas aportan el contenido y las acciones. Los ejemplos de esta guía son fragmentos para utilizar dentro de componentes de React.

Ver las [pruebas y capturas](testing.md) y el [diseño de la aplicación](design.md).
