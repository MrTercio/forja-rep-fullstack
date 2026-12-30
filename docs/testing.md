# Pruebas de Forja Rep

**Alcance de las pruebas.** Las capturas muestran la aplicación y sus componentes durante el desarrollo. Algunas pantallas se habilitaron temporalmente para comprobar un comportamiento concreto. El mensaje de nombre de usuario ocupado y la confirmación de eliminación son ejemplos simulados.

La lectura de los 80 ejercicios de Supabase se comprobó con una cuenta de prueba ya creada. El registro y el inicio de sesión desde la interfaz pública siguen pendientes.

Las [tres capturas de la biblioteca](#5-biblioteca-de-ejercicios) corresponden a la demostración local en Chrome. Para obtenerlas se usaron ventanas con dimensiones de escritorio y de móvil. La biblioteca muestra una copia de los ejercicios de la migración, sin consultar la API en tiempo real.

[Catálogo](#1-pruebas-del-catálogo) · [Componentes](#2-pruebas-de-interfaz) · [Pantallas y consola](#3-pantallas-y-consola) · [Errores corregidos](#4-errores-corregidos) · [Biblioteca](#5-biblioteca-de-ejercicios) · [Pendientes](#6-pruebas-pendientes)

## 1. Pruebas del catálogo

| Caso | Acción y resultado esperado | Resultado observado |
|---|---|---|
| BD-01 · Conexión con Auth | Consultar la configuración de autenticación con la clave publicable del proyecto. Se espera HTTP 200. | HTTP 200. La autenticación de un usuario se comprobó después en BD-04. |
| BD-02 · Política de lectura | Consultar `pg_policies` para `public.exercises`. Se espera una política de lectura para el rol autenticado. | Se encontró una política `SELECT` para `authenticated` con condición `true`. |
| BD-03 · Importación | Agrupar los registros por grupo muscular tras aplicar las migraciones. Se esperan ocho grupos con diez ejercicios cada uno. | Ocho grupos de diez, 80 ejercicios en total. |
| BD-04 · Consulta desde TypeScript | Iniciar sesión con un usuario de prueba y leer `name` y `muscle_group` mediante el cliente de Supabase. Se esperan los mismos totales que en SQL. | La pantalla de comprobación mostró 80 ejercicios y ocho grupos de diez. |

### Cómo repetir el recuento en el editor SQL de Supabase

```sql
SELECT muscle_group, COUNT(*) AS cantidad
FROM public.exercises
GROUP BY muscle_group
ORDER BY muscle_group;
```

El catálogo inicial contiene abdomen, bíceps, espalda, glúteos, hombros, pecho, piernas y tríceps. Si se amplía, habrá que actualizar el recuento esperado.

### Consulta que utilizó la prueba autenticada

```ts
const { data, error, count } = await supabase
  .from('exercises')
  .select('name, muscle_group', { count: 'exact' })
  .order('name')
```

La consulta se ejecutó después del inicio de sesión. El resultado demuestra la lectura por un usuario autenticado a través de la API de datos de Supabase. La prueba de acceso sin sesión y las pruebas de escritura siguen pendientes. El servidor Express se comprobará por separado.

![Resultado de la consulta autenticada con el recuento de los ocho grupos](images/prueba-catalogo.png)

## 2. Pruebas de interfaz

Las pruebas manuales se realizaron con componentes montados temporalmente en la portada y en la ruta local `/prueba-confirmacion`. Las capturas conservan el estado de esas pantallas durante el desarrollo. Tras retirar las demostraciones, se pueden reproducir los casos con los ejemplos de [components.md](components.md).

| Caso | Acción | Resultado esperado | Resultado observado |
|---|---|---|---|
| UI-01 · Button | Mostrar las variantes principal, secundaria y de peligro. Pulsar «Ver ejercicio». | Distinguir las acciones y abrir la ficha. | Se mostraron las tres variantes en las pruebas y se abrió la ficha de Press de banca. |
| UI-02 · Input | Escribir un correo y revisar el tipo del campo de contraseña. | El correo admite texto y el campo de contraseña utiliza `type="password"`. | Se completó el correo y se confirmó el tipo del campo. |
| UI-03 · ErrorMessage | Pasar un mensaje fijo al campo de usuario. | Mostrar el borde rojo y asociar el mensaje al campo. | Se vio el aviso y `aria-describedby` coincidió con el identificador de la alerta. |
| UI-04 · Loader | Mostrar el indicador con un mensaje de carga. | Ver el icono verde y el texto debajo de los botones. | Ambos elementos aparecieron. La duración de la carga se simuló. |
| UI-05 · Modal | Pulsar «Ver ejercicio» y después «Cerrar». | Mostrar la ficha y regresar al formulario. | Se mostró Press de banca con su equipo e instrucciones y se cerró la ventana. |
| UI-06 · ConfirmDialog | Abrir la confirmación y probar por separado «Cancelar», la X y Escape. | Cerrar el diálogo y mostrar «Acción cancelada». | Los tres métodos cerraron el diálogo y mostraron el mensaje previsto. |
| UI-07 · ConfirmDialog | Volver a abrir y pulsar «Eliminar». | Cerrar y mostrar «Eliminación simulada». | Se mostró el resultado previsto. La acción solo cambió el estado local de React. |

El mensaje «El nombre de usuario ya está registrado» era un texto fijo para comprobar los estilos. La disponibilidad del nombre deberá validarse al implementar el registro.

### Capturas de las pruebas manuales

| Campos y error de ejemplo | Indicador de carga |
|---|---|
| ![Campos de prueba y alerta bajo el nombre de usuario](images/prueba-campos.png) | ![Indicador de carga temporal debajo de los botones](images/prueba-carga.png) |

![Ficha de Press de banca abierta sobre el formulario de prueba](images/prueba-modal.png)

## 3. Pantallas y consola

Las pruebas manuales se complementaron con una comprobación automatizada en una copia local mediante Playwright y Chrome 159. Se utilizaron dos tamaños de ventana en el navegador. La prueba de confirmación se hizo con la ruta temporal habilitada y la de portada con la compilación limpia.

| Medida en píxeles | Confirmación | Portada limpia |
|---|---|---|
| 390 × 844 | Diálogo dentro de la pantalla, botones apilados y cuatro formas de cierre comprobadas. | Dos botones visibles, sin campos de prueba ni desplazamiento horizontal. |
| 1440 × 900 | Diálogo centrado, botones en fila y cuatro formas de cierre comprobadas. | Dos botones visibles, sin campos de prueba ni desplazamiento horizontal. |

En ambos tamaños se revisaron las excepciones de página y los mensajes de consola de nivel de error o advertencia. No se registraron incidencias durante los recorridos automatizados. Esta revisión cubre las pantallas anteriores en Chrome y queda pendiente la comprobación en dispositivos físicos.

### Confirmación de una acción simulada

| Escritorio | Vista móvil |
|---|---|
| <img src="images/confirmacion-escritorio.png" alt="Diálogo con botones en fila" width="640"> | <img src="images/confirmacion-movil.png" alt="Diálogo con botones apilados" width="210"> |

### Portada tras retirar las demostraciones

| Escritorio | Vista móvil |
|---|---|
| <img src="images/portada-escritorio.png" alt="Portada de Forja Rep en escritorio" width="640"> | <img src="images/portada-movil.png" alt="Portada de Forja Rep en pantalla estrecha" width="210"> |

### Cómo verificar la portada en local

1. Ejecutar `npm.cmd run build` para comprobar TypeScript y generar la compilación de producción.
2. Ejecutar `npm.cmd run lint` y revisar los avisos.
3. Ejecutar `npm.cmd run dev` y abrir la dirección que muestra Vite.
4. Comprobar que aparecen el título, el lema, «Comenzar» e «Iniciar sesión». La portada debe quedar libre de errores simulados, ventanas y formularios de prueba.
5. Abrir las herramientas de desarrollo, probar ambos anchos y revisar la consola.

La compilación de la copia limpia terminó correctamente y Oxlint no detectó incidencias en `src` ni en la configuración de Vite.

## 4. Errores corregidos

| Incidencia | Corrección | Verificación |
|---|---|---|
| React no reconocía la declaración de `Button` y la propiedad de estilos. | Se corrigieron las mayúsculas de `function` y `className`. | Compilación correcta y botones visibles. |
| El operador ternario de `Input` quedó incompleto al duplicar `inputStyles`. | Se dejó una única declaración con las dos ramas del operador. | TypeScript aceptó el archivo y se mostró el estado de error. |
| `App` usaba `useState` sin importarlo. | Se añadió la importación desde React. | La ficha de ejercicio se abrió al pulsar el botón. |
| Una segunda llamada a `useState` quedó fuera de `App`. | Se eliminó la declaración externa y se mantuvo el estado dentro del componente. | Desapareció el error de hooks y se abrió la página de confirmación. |

## 5. Biblioteca de ejercicios

Las siguientes pruebas se ejecutaron con Playwright sobre la compilación local en Chrome 159, con ventanas de 1440 × 900 y 390 × 844. La fuente de datos fue la colección de muestra compartida mediante React Context. Esta prueba es independiente de la consulta autenticada a Supabase descrita en BD-04.

| Caso | Pasos para reproducir | Resultado comprobado en ambos tamaños |
|---|---|---|
| UI-08 · Navegación | Abrir la portada y pulsar Comenzar. | Se mostraron las 80 tarjetas. |
| UI-09 · Grupos | Elegir cada uno de los ocho grupos por separado. | Se mostraron diez ejercicios por grupo. |
| UI-10 · Búsqueda | Filtrar por Glúteos y escribir GLUTEOS. Probar después una búsqueda sin coincidencias. | La búsqueda ignoró mayúsculas y tildes. El segundo intento mostró el aviso de lista vacía. |
| UI-11 · Ficha | Abrir las instrucciones de Press de banca y pulsar Escape. | El diálogo mostró el nombre y la técnica del ejercicio. Escape cerró la ficha. |
| UI-12 · Estado compartido | Seleccionar Press de banca, cambiar de grupo, limpiar filtros, consultar seleccionados, volver al inicio y entrar de nuevo. | Se conservó una selección. Al quitar el ejercicio, el contador bajó a cero. También se comprobó que al recargar la página se pierde la selección. Limpiar filtros restauró los 80 resultados. |
| UI-13 · Presentación | Revisar el ancho de página, la distribución de tarjetas y los mensajes de consola. | Una columna en móvil y tres en escritorio. Sin desbordamiento horizontal ni errores o advertencias de consola durante el recorrido. |

![Biblioteca de ejercicios en escritorio](images/biblioteca-escritorio.png)

| Biblioteca en móvil | Instrucciones de un ejercicio |
|---|---|
| <img src="images/biblioteca-movil.png" alt="Vista móvil de las tarjetas de pecho" width="270"> | <img src="images/ficha-movil.png" alt="Ficha de press de banca" width="270"> |

Se verificaron los tipos y la compilación con `npm run build`. Oxlint no detectó incidencias en el código de la aplicación. Para repetir la comprobación manual se pueden seguir los pasos del [README](../README.md).

## 6. Pruebas pendientes

- [ ] Comprobar con usuarios de prueba el rechazo de lectura sin sesión y la restricción de escritura en el catálogo.
- [ ] Verificar navegación, formulario de registro, inicio y cierre de sesión, recuperación de contraseña y página 404.
- [ ] Probar la API de Express, la carga real, los resultados vacíos, los errores de red y los reintentos.
- [ ] Comprobar que cada usuario solo accede a sus propias rutinas y entrenamientos.
- [ ] Repetir las pruebas manuales en dispositivos físicos y en el despliegue de producción.

Cada funcionalidad nueva se documentará con su acción, resultado esperado, resultado observado y evidencia cuando aporte información.
