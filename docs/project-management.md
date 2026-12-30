# Organización y gestión del proyecto – Forja Rep 2.0

## 1. Introducción

Para la planificación y organización del desarrollo de
Forja Rep he decidido utilizar la metodología Kanban
mediante la herramienta Trello.

El objetivo es mantener un seguimiento visual del estado
del proyecto, organizar las funcionalidades pendientes
y dividir el desarrollo en tareas más pequeñas y manejables.

## 2. Metodología de trabajo

He elegido Kanban debido a que el proyecto se desarrolla
de manera individual y necesito disponer de cierta
flexibilidad para organizar el trabajo.

Esta metodología me permite:

- Visualizar el progreso del proyecto.
- Establecer prioridades.
- Dividir funcionalidades complejas en subtareas.
- Identificar posibles bloqueos.
- Limitar el trabajo simultáneo.
- Revisar las funcionalidades antes de darlas por finalizadas.
- Adaptar la planificación durante el desarrollo.

## 3. Herramienta de gestión

La herramienta seleccionada para gestionar el proyecto
es Trello, ya que permite organizar las tareas mediante
tableros, listas, tarjetas, etiquetas y listas de comprobación.

### Enlace al tablero

[Acceder al tablero de Forja Rep](https://trello.com/b/CoqltOO1)

## 4. Estructura del tablero Kanban

El tablero está dividido en cinco columnas que representan
las diferentes etapas del desarrollo.

### Tareas pendientes

Contiene las funcionalidades previstas para el proyecto
que todavía no se han seleccionado para comenzar su desarrollo.

### Por hacer

Contiene las tareas que se han seleccionado como próximas
prioridades y que están preparadas para comenzar.

### En desarrollo

Contiene las tareas en las que estoy trabajando actualmente.

### En revisión

Contiene las tareas cuya implementación ha terminado y
que necesitan comprobaciones, pruebas o correcciones
antes de considerarse completadas.

### Finalizado

Contiene las tareas que han sido desarrolladas, revisadas
y verificadas correctamente.

## 5. Flujo de trabajo

Las tarjetas avanzan por las diferentes columnas según
el estado de cada tarea.

El procedimiento de trabajo será el siguiente:

1. Identificar una funcionalidad necesaria.
2. Crear una tarjeta con su descripción.
3. Definir las subtareas técnicas.
4. Asignar las etiquetas correspondientes.
5. Establecer su prioridad.
6. Mover la tarjeta a En desarrollo.
7. Implementar la funcionalidad.
8. Marcar las subtareas completadas.
9. Mover la tarjeta a En revisión.
10. Realizar las pruebas correspondientes.
11. Subir los cambios a GitHub.
12. Mover la tarjeta a Finalizado.

Si durante la revisión se detectan errores, la tarjeta
volverá a la columna En desarrollo para realizar las
correcciones necesarias.

## 6. Clasificación mediante etiquetas

Para identificar las diferentes áreas del proyecto se
ha establecido un sistema de etiquetas de colores.

| Color | Etiqueta | Finalidad |
| --- | --- | --- |
| ![](./images/etiqueta-verde.svg) Verde | Interfaz de usuario | Componentes y funcionalidades de React |
| ![](./images/etiqueta-azul.svg) Azul | Servidor y API | Desarrollo del backend y endpoints |
| ![](./images/etiqueta-morado.svg) Morado | Base de datos | Supabase y PostgreSQL |
| ![](./images/etiqueta-amarillo.svg) Amarillo | Documentación | Elaboración de documentos |
| ![](./images/etiqueta-naranja.svg) Naranja | Diseño visual | Estilos y experiencia de usuario |
| ![](./images/etiqueta-rojo.svg) Rojo | Errores | Corrección de fallos |
| ![](./images/etiqueta-negro.svg) Negro | Configuración | Instalación y configuración |
| ![](./images/etiqueta-celeste.svg) Celeste | Pruebas | Comprobaciones y validaciones |
| ![](./images/etiqueta-rosa.svg) Rosa | Funcionalidad opcional | Mejoras adicionales |

Una misma tarjeta puede contener varias etiquetas cuando
su desarrollo afecta a diferentes áreas del proyecto.

## 7. División de tareas y subtareas

La planificación inicial del proyecto se ha organizado
en 30 tarjetas, incluyendo funcionalidades principales,
tareas de configuración, documentación y mejoras opcionales.

Cada tarjeta dispone de una lista de comprobación con
las subtareas necesarias para completar su desarrollo.

Este sistema permite conocer el progreso de cada
funcionalidad de manera individual.

### Ejemplo de tarjeta

**Título:** Crear el registro de usuarios.

**Etiquetas:** Interfaz de usuario, Servidor y API,
Base de datos.

**Subtareas técnicas:**

- [ ] Crear el formulario de registro.
- [ ] Definir los tipos de datos.
- [ ] Implementar campos controlados.
- [ ] Validar el correo electrónico.
- [ ] Validar y confirmar la contraseña.
- [ ] Conectar el formulario con Supabase Auth.
- [ ] Gestionar mensajes de error.
- [ ] Mostrar la confirmación del registro.
- [ ] Documentar el formulario.

## 8. Límites de trabajo en curso (WIP)

Para evitar la acumulación de tareas incompletas he
establecido un límite máximo de dos tarjetas simultáneas
en la columna En desarrollo.

Antes de comenzar una nueva tarea intentaré finalizar
o resolver los bloqueos de las tareas actuales.

Esta medida me permitirá mantener la concentración,
organizar mejor el tiempo disponible y reducir la
cantidad de funcionalidades sin terminar.

## 9. Planificación del desarrollo

El desarrollo del proyecto se ha dividido en las
siguientes fases:

| Fase | Actividad |
|---|---|
| 1 | Investigación de metodologías ágiles |
| 2 | Definición de la idea y alcance del proyecto |
| 3 | Organización del tablero Kanban |
| 4 | Configuración del entorno de desarrollo |
| 5 | Diseño de la arquitectura |
| 6 | Configuración de Supabase y PostgreSQL |
| 7 | Desarrollo del backend y API REST |
| 8 | Desarrollo de la interfaz con React |
| 9 | Autenticación y gestión de usuarios |
| 10 | Implementación de rutinas y entrenamientos |
| 11 | Desarrollo de estadísticas y progreso |
| 12 | Pruebas y corrección de errores |
| 13 | Publicación de la aplicación tras las pruebas finales |
| 14 | Documentación y presentación final |

Estas fases podrán adaptarse en función de las necesidades
que aparezcan durante el desarrollo.

## 10. Criterios de finalización

Para considerar una tarea finalizada deberá cumplir
los siguientes criterios, siempre que sean aplicables:

- Todas las subtareas están completadas.
- La funcionalidad cumple los requisitos definidos.
- El código no presenta errores de TypeScript.
- No existen errores de ejecución conocidos.
- Se han realizado pruebas de funcionamiento.
- Se ha comprobado el diseño en diferentes dispositivos.
- La documentación correspondiente está actualizada.
- Los cambios se han registrado en GitHub.

Estos criterios constituyen la definición de terminado
del proyecto (Definition of Done).

## 11. Control de versiones

Para gestionar el código fuente se utilizan Git y GitHub.

Se realizarán commits progresivos que permitan mantener
un historial de los cambios realizados durante el proyecto.

Los mensajes de los commits seguirán una estructura
que permita identificar fácilmente el tipo de modificación.

| Prefijo | Utilización |
|---|---|
| feat | Nueva funcionalidad |
| fix | Corrección de errores |
| docs | Cambios en la documentación |
| style | Cambios de formato del código |
| refactor | Reorganización del código |
| test | Incorporación de pruebas |
| chore | Configuración y mantenimiento |

### Ejemplos de commits

- feat: implementar registro de usuarios
- fix: corregir validación del formulario de acceso
- docs: documentar arquitectura del proyecto
- refactor: reorganizar componentes reutilizables
- test: añadir pruebas del formulario de registro

### Repositorio del proyecto

[Acceder al repositorio de GitHub](https://github.com/MrTercio/forja-rep-fullstack)

## 12. Seguimiento y mejora continua

Durante el desarrollo revisaré periódicamente el tablero
de Trello para comprobar el estado de las tareas,
identificar posibles dificultades y reorganizar las
prioridades cuando sea necesario.

También registraré los errores encontrados y las soluciones
aplicadas para facilitar la documentación y la reflexión
final del proyecto.

## 13. Conclusión

La utilización de Kanban junto con Trello me permite
mantener una planificación organizada y visualizar
el progreso del proyecto durante todas sus etapas.

Esta forma de trabajo facilita la división de tareas
complejas, la gestión del tiempo y el seguimiento de
los objetivos establecidos para Forja Rep 2.0.
### Vista general del tablero Kanban
![Tablero Kanban de Forja Rep](./images/tablero-trello.png)