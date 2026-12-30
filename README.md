# Forja Rep

## Entrega parcial · Apartados 1 a 6

**Matias Nicolas Meneghin Alcazar** · Fase 5 · Aplicación fullstack

Forja Rep está en desarrollo. **El registro y el inicio de sesión aún no están disponibles para los usuarios.** Para evaluar el avance sin crear una cuenta, se pueden consultar las [pruebas y capturas de pantalla](docs/testing.md), la [guía de componentes](docs/components.md) y el [tablero de Trello](https://trello.com/b/CoqltOO1).

En la demostración local se pueden explorar 80 ejercicios de ocho grupos musculares, consultar instrucciones y preparar una selección temporal. La biblioteca utiliza el estado global de React y una copia local del catálogo. Para probarla basta con ejecutar el proyecto sin configurar Supabase ni crear un archivo `.env`.

### Cómo probar la aplicación en local

Con Node.js y npm instalados, abrir una terminal en la raíz del proyecto y ejecutar estos dos comandos.

```sh
npm ci
npm run dev
```

En PowerShell se puede usar `npm.cmd` en lugar de `npm`. Abrir la dirección local que muestra Vite.

1. Pulsar **Comenzar** en la portada. Se abre la biblioteca en `/ejercicios`.
2. Elegir **Pecho**. Deberían quedar diez tarjetas. Buscar «press de banca».
3. Abrir **Ver instrucciones** y cerrar la ficha con Escape.
4. Pulsar **+**, volver al inicio y entrar otra vez. **Seleccionados (1)** permite ver la selección compartida.
5. Quitar el ejercicio con la marca de verificación y pulsar **Limpiar filtros** para recuperar el catálogo completo.

La selección se mantiene al cambiar de página y se borra al recargar la aplicación. La integración con la API de Express y el guardado de rutinas se desarrollarán más adelante.

| Apartado | Evidencia |
|---|---|
| 1. Metodologías | [Agile, Scrum y Kanban](docs/agile.md) |
| 2. Idea | [Problema, usuarios y alcance de la primera versión](docs/idea.md) |
| 3. Organización | [Tablero de Trello](https://trello.com/b/CoqltOO1) |
| 4. Preparación | [Organización del trabajo](docs/project-management.md) y [dependencias](package.json) |
| 5. Arquitectura | [Modelo, contratos y flujo de datos](docs/design.md) |
| 6. Componentes | [Guía de componentes](docs/components.md), [tarjeta](src/components/exercises/ExerciseCard.tsx) y [pruebas](docs/testing.md) |

![Biblioteca filtrada por pecho con un ejercicio seleccionado](docs/images/biblioteca-escritorio.png)

## 1. Descripción del proyecto

Forja Rep es una aplicación web fullstack orientada al fitness,
la planificación de entrenamientos y el seguimiento del progreso
deportivo de los usuarios.

La aplicación permitirá organizar rutinas de entrenamiento,
registrar ejercicios y consultar la evolución del rendimiento
personal desde cualquier dispositivo.

El proyecto surge a partir de una aplicación personal desarrollada
anteriormente con Laravel y MySQL. Para esta nueva versión se
plantea una migración tecnológica y un rediseño de su arquitectura,
aplicando los conocimientos adquiridos durante el curso.

## 2. Problema que intenta resolver

Muchas personas que entrenan en el gimnasio utilizan notas,
hojas de cálculo o su propia memoria para registrar sus
entrenamientos.

Esto dificulta el seguimiento de los pesos utilizados, las
repeticiones realizadas y la evolución del rendimiento deportivo.

Forja Rep pretende centralizar toda esta información en una
plataforma intuitiva, accesible y organizada que facilite la
planificación y fomente la constancia en el entrenamiento.

## 3. Público objetivo

La aplicación estará dirigida a:

- Personas que comienzan a entrenar en el gimnasio.
- Deportistas que desean controlar su evolución.
- Usuarios que quieren crear sus propias rutinas.
- Personas interesadas en mejorar su rendimiento físico.

## 4. Funcionalidades previstas para la aplicación completa

### Gestión de usuarios
- Registro de nuevos usuarios.
- Inicio y cierre de sesión.
- Recuperación de contraseña.
- Gestión del perfil personal.

### Panel principal
- Resumen de la actividad deportiva.
- Estadísticas personales.
- Últimos entrenamientos realizados.

### Biblioteca de ejercicios
- Consulta de ejercicios disponibles.
- Clasificación por grupos musculares.
- Búsqueda y filtrado de ejercicios.
- Información sobre la ejecución de cada ejercicio.

### Gestión de rutinas
- Creación de rutinas personalizadas.
- Edición y eliminación de rutinas.
- Asignación de ejercicios.
- Configuración de series, repeticiones y descansos.

### Registro de entrenamientos
- Registro de los ejercicios realizados.
- Control de pesos, series y repeticiones.
- Historial de entrenamientos.

### Seguimiento del progreso
- Consulta de estadísticas.
- Visualización de la evolución deportiva mediante gráficos.
- Seguimiento de marcas personales.

## 5. Funcionalidades opcionales

- Sistema de rankings entre usuarios.
- Logros y recompensas.
- Temporizador de descanso entre series.
- Organización de ejercicios mediante drag and drop.
- Personalización del tema visual.
- Animaciones e interacciones visuales.

## 6. Tecnologías previstas

### Frontend

| Tecnología | Finalidad |
|---|---|
| React | Desarrollo de la interfaz |
| TypeScript | Tipado estático |
| Vite | Entorno de desarrollo |
| Tailwind CSS | Diseño y estilos responsive |
| React Router | Navegación entre páginas |
| Context API | Gestión del estado global |
| Lucide React | Iconografía |

### Backend y base de datos

| Tecnología | Finalidad |
|---|---|
| Node.js | Entorno de ejecución del servidor |
| Express | Desarrollo de la API REST |
| Supabase | Plataforma de servicios backend |
| PostgreSQL | Almacenamiento de datos |
| Supabase Auth | Autenticación y recuperación de contraseña |

### Herramientas de desarrollo

| Herramienta | Finalidad |
|---|---|
| Git | Control de versiones |
| GitHub | Alojamiento del repositorio |
| Trello | Organización de tareas |

## 7. Arquitectura de la aplicación

La aplicación estará organizada mediante una arquitectura
fullstack con separación de responsabilidades entre frontend
y backend.

El frontend se desarrollará utilizando React y TypeScript,
con componentes reutilizables, hooks personalizados y un
cliente de API tipado.

El backend se desarrollará con Node.js y Express siguiendo
una arquitectura por capas:

- Routes: definición de las rutas de la API.
- Controllers: gestión de las solicitudes y respuestas HTTP.
- Services: implementación de la lógica de negocio.
- Middlewares: autenticación y control de acceso.
- Validators: validación de los datos recibidos.
- Config: configuración de los servicios externos.

La comunicación entre ambas partes se realizará mediante
una API REST.

Supabase proporcionará la base de datos PostgreSQL y el
sistema de autenticación de usuarios.

## 8. Metodología de trabajo

### Tablero de gestión del proyecto

[Acceder al tablero de Trello de Forja Rep](https://trello.com/b/CoqltOO1)

Para la organización del proyecto se utilizará Kanban
mediante un tablero de Trello.

El tablero estará dividido en las siguientes columnas:

- Tareas pendientes
- Próximo por hacer
- En desarrollo
- En revisión
- Finalizado

Cada funcionalidad se dividirá en tareas y subtareas técnicas
para facilitar el seguimiento del desarrollo.

## 9. Posibles mejoras futuras

- Integración con relojes y dispositivos deportivos.
- Recomendaciones de entrenamiento personalizadas.
- Seguimiento nutricional.
- Perfiles específicos para entrenadores personales.
- Sistema de seguimiento entre usuarios.
- Desarrollo de una aplicación móvil.

## 10. Objetivos del proyecto

El objetivo principal es desarrollar una aplicación web
funcional, mantenible y preparada para futuras ampliaciones.

Desde el punto de vista académico, el proyecto permitirá
poner en práctica los siguientes conocimientos:

- Desarrollo de aplicaciones fullstack.
- Programación con TypeScript.
- Creación de componentes reutilizables.
- Gestión del estado en React.
- Desarrollo y consumo de APIs REST.
- Arquitectura por capas.
- Autenticación de usuarios.
- Gestión de bases de datos relacionales.
- Metodologías ágiles.
- Control de versiones.

## 11. Estado del proyecto

La portada y la biblioteca de ejercicios ya están conectadas mediante React Router. La interfaz incluye seis componentes básicos y la tarjeta `ExerciseCard`. La selección es temporal. También se verificó la lectura de los 80 ejercicios de Supabase con una sesión de prueba independiente. El registro, el inicio de sesión, la página 404 y la API de Express quedan para las fases siguientes.

## 12. Autor

Matias Nicolas Meneghin Alcazar

Proyecto de desarrollo web Fullstack.