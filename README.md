# Forja Rep

[Pruebas y capturas](docs/testing.md) · [Componentes de interfaz](docs/components.md) · [Arquitectura](docs/design.md)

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

## 4. Funcionalidades principales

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
| Vercel | Despliegue de la aplicación |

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

[Acceder al tablero de Trello de Forja Rep] https://trello.com/b/CoqltOO1/forjarep-20-desarrollo-fullstack

Para la organización del proyecto se utilizará Kanban
mediante un tablero de Trello.

El tablero estará dividido en las siguientes columnas:

- Backlog
- To Do
- In Progress
- Review
- Done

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
- Control de versiones y despliegue.

## 11. Estado del proyecto

Ya están disponibles los seis componentes básicos de interfaz y el catálogo
de 80 ejercicios en Supabase. Se ha comprobado la lectura del catálogo con
una sesión de prueba. El siguiente paso es conectar la navegación de la aplicación.

## 12. Autor

Matías Meneghin

Proyecto de desarrollo web Fullstack.