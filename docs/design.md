# Arquitectura de la aplicación - Forja Rep 2.0

## 1. Introducción

Forja Rep 2.0 se desarrollará utilizando una arquitectura
fullstack basada en la separación de responsabilidades
entre el frontend, el backend y la base de datos.

El objetivo es conseguir una aplicación organizada,
mantenible y preparada para incorporar nuevas
funcionalidades en el futuro.

Para esta primera versión se desarrollará un producto
mínimo viable (MVP), centrado en la gestión de usuarios,
ejercicios, rutinas, entrenamientos y estadísticas básicas.

Las funcionalidades avanzadas, como los rankings, los
logros y el sistema de experiencia, se incorporarán
en futuras versiones.

## 2. Arquitectura general

La aplicación estará dividida en tres partes principales.

### 2.1. Frontend

El frontend estará desarrollado con React y TypeScript,
utilizando Tailwind CSS para el diseño visual.

Será responsable de:

- Mostrar la interfaz de usuario.
- Gestionar la navegación entre páginas.
- Recoger los datos de los formularios.
- Validar los campos de entrada.
- Gestionar el estado de la aplicación.
- Realizar solicitudes a la API REST.
- Mostrar los resultados y mensajes de error.

### 2.2. Backend

El backend estará desarrollado con Node.js y Express,
utilizando TypeScript y una arquitectura por capas.

Será responsable de:

- Recibir las solicitudes del frontend.
- Validar los datos recibidos.
- Verificar la identidad y los permisos del usuario.
- Aplicar las reglas de negocio.
- Consultar y modificar la base de datos.
- Devolver respuestas en formato JSON.
- Gestionar los errores del servidor.

### 2.3. Base de datos

Se utilizará PostgreSQL mediante Supabase para almacenar
la información de la aplicación.

La base de datos permitirá almacenar:

- Perfiles de usuarios.
- Ejercicios.
- Rutinas personalizadas.
- Ejercicios asociados a cada rutina.
- Entrenamientos realizados.
- Series, repeticiones y pesos utilizados.

Además, se utilizará Supabase Auth para gestionar
el registro, el inicio de sesión y la recuperación
de contraseñas.
## 3. Estructura de componentes

La interfaz de Forja Rep estará organizada mediante
componentes de React, separando las páginas principales
de los elementos reutilizables.

Esta organización permitirá reducir la duplicación
de código y facilitar el mantenimiento de la aplicación.

### 3.1. Páginas principales

| Página | Responsabilidad |
|---|---|
| HomePage | Página de presentación de la aplicación |
| LoginPage | Inicio de sesión |
| RegisterPage | Registro de usuarios |
| ForgotPasswordPage | Solicitud de recuperación de contraseña |
| ResetPasswordPage | Establecimiento de una nueva contraseña |
| DashboardPage | Resumen de la actividad del usuario |
| ExercisesPage | Biblioteca de ejercicios |
| RoutinesPage | Gestión de rutinas |
| WorkoutPage | Registro de entrenamientos |
| HistoryPage | Historial de entrenamientos |
| ProgressPage | Estadísticas y evolución deportiva |
| ProfilePage | Gestión del perfil personal |
| NotFoundPage | Página de error 404 |

### 3.2. Componentes reutilizables

| Componente | Responsabilidad |
|---|---|
| Button | Botones de acción |
| Input | Campos de entrada de datos |
| Modal | Ventanas emergentes |
| ConfirmDialog | Confirmación de acciones |
| Header | Encabezado de la aplicación |
| Sidebar | Menú lateral de navegación |
| Footer | Pie de página |
| Loader | Indicador de carga |
| SearchBar | Barra de búsqueda |
| ErrorMessage | Mensajes de error |
| ExerciseCard | Información de un ejercicio |
| RoutineCard | Información de una rutina |
| StatCard | Estadísticas individuales |
| ProgressChart | Gráficos de progreso |

### 3.3. Composición de componentes

Los componentes recibirán propiedades tipadas mediante
interfaces de TypeScript.

Por ejemplo, el componente ExerciseCard recibirá los
datos de un ejercicio y podrá utilizarse tanto en la
biblioteca de ejercicios como en el formulario de
creación de rutinas.

El componente Button permitirá personalizar el texto,
el estilo y la acción que se ejecutará al pulsarlo.

Los componentes Header y Sidebar se compartirán entre
las páginas privadas mediante un diseño común llamado
DashboardLayout.
## 4. Gestión del estado de la aplicación

Para gestionar la información de Forja Rep se utilizarán
diferentes herramientas dependiendo del tipo de dato,
su duración y los componentes que necesiten acceder a él.

Se distinguirá entre estado local, estado global,
almacenamiento local y datos persistentes del servidor.

### 4.1. Estado local mediante useState

El hook useState permitirá gestionar información que
pertenece a un componente concreto y que puede modificarse
durante la interacción con el usuario.

Se utilizará para:

- Gestionar los campos de los formularios.
- Controlar la apertura y cierre de ventanas modales.
- Gestionar los filtros de búsqueda.
- Seleccionar ejercicios.
- Introducir pesos, series y repeticiones.
- Mostrar mensajes de error y confirmación.
- Controlar los indicadores de carga.

Por ejemplo, cuando un usuario esté creando una rutina,
los datos introducidos en el formulario se almacenarán
temporalmente en el estado local del componente hasta
que se confirme su almacenamiento mediante la API.

### 4.2. Estado global mediante Context API

Se utilizará Context API para compartir información entre
diferentes componentes y páginas de la aplicación.

Se creará un contexto de autenticación denominado
AuthContext, acompañado de un proveedor AuthProvider.

Este contexto permitirá compartir:

- La información del usuario autenticado.
- El estado de la sesión.
- El estado de carga de la autenticación.
- Las funciones de inicio y cierre de sesión.

El proveedor permitirá que los componentes que se
encuentren dentro de él puedan acceder a esta información
mediante el hook useContext.

También se desarrollará un hook personalizado llamado
useAuth para facilitar el acceso al contexto.

Los principales componentes que utilizarán este contexto
serán:

| Componente | Utilización |
|---|---|
| Header | Mostrar el nombre del usuario |
| Sidebar | Mostrar las opciones de navegación |
| DashboardPage | Personalizar el panel principal |
| ProfilePage | Acceder a la información del usuario |
| ProtectedRoute | Controlar el acceso a páginas privadas |

El servidor verificará de forma independiente la identidad
y los permisos del usuario en las solicitudes protegidas.

### 4.3. Almacenamiento local mediante LocalStorage

LocalStorage permitirá conservar determinadas preferencias
del usuario en el navegador después de cerrar o recargar
la aplicación.

Se podrá utilizar para almacenar:

- Preferencias de apariencia.
- Configuración visual de la interfaz.
- Estado del menú lateral.
- Preferencias de visualización.

La gestión de las credenciales y de la sesión se delegará
en Supabase Auth.

LocalStorage no se utilizará como fuente principal de
almacenamiento de rutinas, ejercicios o entrenamientos.

### 4.4. Datos persistentes mediante Supabase

Los datos principales de la aplicación se almacenarán
en una base de datos PostgreSQL gestionada mediante
Supabase.

El frontend accederá a los datos de entrenamiento mediante
una API REST desarrollada con Node.js y Express.

La base de datos será la fuente de verdad de los siguientes
datos:

- Perfiles de usuarios.
- Biblioteca de ejercicios.
- Rutinas personalizadas.
- Ejercicios asociados a las rutinas.
- Historial de entrenamientos.
- Series, repeticiones y pesos registrados.

Esto permitirá que los usuarios puedan acceder a su
información desde diferentes dispositivos y conservar
sus datos después de cerrar sesión.

### 4.5. Gestión de datos asíncronos

Las solicitudes realizadas a la API podrán encontrarse
en diferentes estados.

| Estado | Descripción |
|---|---|
| Loading | La aplicación está esperando una respuesta |
| Success | Los datos se han recibido correctamente |
| Error | Se ha producido un problema durante la solicitud |
| Empty | La consulta ha finalizado sin resultados |

Estos estados permitirán informar al usuario mediante
indicadores de carga, mensajes de error y opciones
para volver a intentar una solicitud.

Para gestionar estas operaciones se utilizarán hooks
de React y funciones asíncronas con async y await.

### 4.6. Distribución del estado

| Información | Herramienta |
|---|---|
| Usuario autenticado | Context API y Supabase Auth |
| Campos de formularios | useState |
| Ventanas modales | useState |
| Filtros de búsqueda | useState |
| Preferencias visuales | LocalStorage |
| Ejercicios | PostgreSQL |
| Rutinas | PostgreSQL |
| Historial de entrenamientos | PostgreSQL |
| Series y repeticiones | PostgreSQL |
| Estadísticas | Cálculos sobre los datos registrados |
| Estados de carga y error | useState y hooks personalizados |

Esta separación permitirá mantener una estructura organizada,
evitar duplicaciones innecesarias de información y facilitar
el mantenimiento de la aplicación.
## 5. Diseño de la base de datos

La aplicación utilizará una base de datos relacional
PostgreSQL gestionada mediante Supabase.

El diseño parte del modelo de datos de la versión original
de Forja Rep, adaptándolo a las necesidades de la nueva
arquitectura e incorporando un registro detallado de las
series realizadas durante los entrenamientos.

La primera versión contará con seis tablas principales
de aplicación, además de las tablas internas gestionadas
por Supabase Auth.

### 5.1. Tabla profiles

Almacenará la información del perfil de cada usuario.

| Campo | Tipo | Restricción |
|---|---|---|
| id | UUID | PK, FK auth.users |
| username | VARCHAR(50) | UNIQUE, NOT NULL |
| full_name | VARCHAR(100) | Opcional |
| avatar_url | TEXT | Opcional |
| created_at | TIMESTAMPTZ | NOT NULL |
| updated_at | TIMESTAMPTZ | NOT NULL |

La autenticación y las credenciales serán gestionadas
mediante Supabase Auth.

### 5.2. Tabla exercises

Almacenará el catálogo de ejercicios disponibles.

| Campo | Tipo | Restricción |
|---|---|---|
| id | BIGINT | PK, autogenerado |
| name | VARCHAR(100) | NOT NULL |
| muscle_group | VARCHAR(60) | NOT NULL |
| equipment | VARCHAR(100) | Opcional |
| instructions | TEXT | Opcional |
| image_url | TEXT | Opcional |
| created_at | TIMESTAMPTZ | NOT NULL |
| updated_at | TIMESTAMPTZ | NOT NULL |

### 5.3. Tabla routines

Almacenará las rutinas personalizadas de los usuarios.

| Campo | Tipo | Restricción |
|---|---|---|
| id | BIGINT | PK, autogenerado |
| user_id | UUID | FK profiles, NOT NULL |
| name | VARCHAR(100) | NOT NULL |
| description | TEXT | Opcional |
| difficulty | VARCHAR(20) | NOT NULL |
| location | VARCHAR(20) | NOT NULL |
| created_at | TIMESTAMPTZ | NOT NULL |
| updated_at | TIMESTAMPTZ | NOT NULL |

### 5.4. Tabla routine_exercise

Tabla intermedia que permitirá establecer una relación
de muchos a muchos entre las rutinas y los ejercicios.

| Campo | Tipo | Restricción |
|---|---|---|
| id | BIGINT | PK, autogenerado |
| routine_id | BIGINT | FK routines, NOT NULL |
| exercise_id | BIGINT | FK exercises, NOT NULL |
| sets | SMALLINT | Mayor que cero |
| reps | VARCHAR(30) | NOT NULL |
| rest_seconds | SMALLINT | Mayor o igual a cero |
| position | SMALLINT | Mayor o igual a cero |

Esta tabla permitirá configurar un mismo ejercicio de
forma diferente dependiendo de la rutina a la que
pertenezca.

### 5.5. Tabla workout_sessions

Almacenará las sesiones de entrenamiento de cada usuario.

| Campo | Tipo | Restricción |
|---|---|---|
| id | BIGINT | PK, autogenerado |
| user_id | UUID | FK profiles, NOT NULL |
| routine_id | BIGINT | FK routines, opcional |
| started_at | TIMESTAMPTZ | NOT NULL |
| completed_at | TIMESTAMPTZ | Opcional |
| notes | TEXT | Opcional |

Una sesión podrá permanecer abierta mientras el usuario
esté realizando el entrenamiento.

Su duración se calculará mediante la diferencia entre
la fecha de inicio y la fecha de finalización.

### 5.6. Tabla workout_sets

Almacenará las series realizadas durante cada
entrenamiento.

| Campo | Tipo | Restricción |
|---|---|---|
| id | BIGINT | PK, autogenerado |
| session_id | BIGINT | FK workout_sessions, NOT NULL |
| exercise_id | BIGINT | FK exercises, NOT NULL |
| set_number | SMALLINT | Mayor que cero |
| reps | SMALLINT | Mayor que cero |
| weight_kg | NUMERIC(6,2) | Mayor o igual a cero |

El almacenamiento individual de cada serie permitirá
calcular estadísticas de rendimiento, volumen de
entrenamiento y evolución de las cargas utilizadas.

### 5.7. Relaciones entre tablas

| Tabla de origen | Relación | Tabla de destino |
|---|---|---|
| auth.users | 1:1 | profiles |
| profiles | 1:N | routines |
| profiles | 1:N | workout_sessions |
| routines | 1:N | routine_exercise |
| exercises | 1:N | routine_exercise |
| routines | 1:N | workout_sessions |
| workout_sessions | 1:N | workout_sets |
| exercises | 1:N | workout_sets |

La relación entre routines y exercises será de muchos
a muchos mediante la tabla intermedia routine_exercise.

### 5.8. Diagrama entidad-relación

```mermaid
erDiagram
    AUTH_USERS ||--o| PROFILES : identifica
    PROFILES ||--o{ ROUTINES : crea
    PROFILES ||--o{ WORKOUT_SESSIONS : realiza
    ROUTINES ||--o{ ROUTINE_EXERCISE : contiene
    EXERCISES ||--o{ ROUTINE_EXERCISE : pertenece
    ROUTINES o|--o{ WORKOUT_SESSIONS : origina
    WORKOUT_SESSIONS ||--o{ WORKOUT_SETS : registra
    EXERCISES ||--o{ WORKOUT_SETS : incluye
```

### 5.9. Integridad de los datos

Se establecerán las siguientes reglas para mantener
la integridad de la información:

- Cada registro tendrá un identificador único.
- Cada rutina tendrá un usuario propietario.
- Cada entrenamiento pertenecerá a un usuario.
- Las series y repeticiones realizadas deberán ser positivas.
- Los pesos y descansos no podrán ser negativos.
- Un entrenamiento no podrá finalizar antes de su inicio.
- No se repetirán posiciones dentro de una misma rutina.
- La eliminación de una rutina eliminará sus asociaciones
  con ejercicios.
- La eliminación de una rutina conservará los entrenamientos
  anteriores, dejando su referencia a la rutina en null.
- La eliminación de un entrenamiento eliminará sus series.
- Se impedirá eliminar ejercicios que tengan registros
  históricos asociados.

### 5.10. Seguridad y privacidad

Se utilizarán políticas de seguridad a nivel de fila
(Row Level Security) en Supabase para controlar el acceso
a los datos de cada usuario.

Cada usuario podrá consultar y modificar únicamente
sus propios perfiles, rutinas y entrenamientos.

El catálogo de ejercicios estará disponible para su
consulta por los usuarios autenticados.

El backend verificará la identidad y los permisos
del usuario antes de realizar operaciones protegidas.

Las credenciales privadas se gestionarán mediante
variables de entorno del servidor.
## 6. Diseño de la API REST

La comunicación entre el frontend y el backend de Forja Rep
se realizará mediante una API REST desarrollada con Node.js,
Express y TypeScript.

La API permitirá consultar, crear, modificar y eliminar
los diferentes recursos de la aplicación mediante
solicitudes HTTP.

El intercambio de información se realizará principalmente
en formato JSON.

### 6.1. Versionado de la API

Todos los endpoints utilizarán el siguiente prefijo:

`/api/v1`

El uso de versiones permitirá incorporar cambios futuros
en la API manteniendo la compatibilidad con los clientes
que utilicen versiones anteriores, siempre que estas
continúen disponibles.

### 6.2. Métodos HTTP

| Método | Finalidad |
|---|---|
| GET | Consultar recursos |
| POST | Crear nuevos recursos |
| PATCH | Actualizar parcialmente un recurso |
| DELETE | Eliminar recursos |

Se utilizará PATCH para realizar modificaciones parciales
sin necesidad de enviar todas las propiedades del recurso.

### 6.3. Autenticación y autorización

La autenticación de los usuarios será gestionada mediante
Supabase Auth.

Las funcionalidades de autenticación incluirán:

- Registro de usuarios.
- Inicio de sesión.
- Cierre de sesión.
- Recuperación de contraseña.
- Renovación de la sesión.

El frontend enviará el token de acceso en las solicitudes
dirigidas a los endpoints protegidos.

El backend verificará la validez del token mediante un
middleware de autenticación antes de permitir el acceso
a los recursos privados.

El identificador del usuario se obtendrá de la identidad
verificada por el servidor.

Cada usuario únicamente podrá gestionar los recursos
que le pertenezcan.

### 6.4. Endpoints de perfil

| Método | Endpoint | Descripción |
|---|---|---|
| GET | /api/v1/profile | Consultar el perfil autenticado |
| PATCH | /api/v1/profile | Actualizar el perfil |

### 6.5. Endpoints de ejercicios

| Método | Endpoint | Descripción |
|---|---|---|
| GET | /api/v1/exercises | Obtener el catálogo de ejercicios |
| GET | /api/v1/exercises/:id | Consultar un ejercicio concreto |

El catálogo permitirá realizar búsquedas y aplicar filtros
mediante parámetros de consulta.

Ejemplos:

- `/api/v1/exercises?search=press`
- `/api/v1/exercises?muscleGroup=pecho`
- `/api/v1/exercises?equipment=mancuernas`

Durante la primera versión, el catálogo será de consulta
para los usuarios autenticados.

### 6.6. Endpoints de rutinas

| Método | Endpoint | Descripción |
|---|---|---|
| GET | /api/v1/routines | Obtener las rutinas del usuario |
| GET | /api/v1/routines/:id | Consultar una rutina |
| POST | /api/v1/routines | Crear una rutina |
| PATCH | /api/v1/routines/:id | Modificar una rutina |
| DELETE | /api/v1/routines/:id | Eliminar una rutina |

La creación y modificación de rutinas permitirá gestionar
los ejercicios asociados, las series, las repeticiones,
los descansos y el orden de ejecución.

Cuando una operación afecte a varias tablas se utilizarán
transacciones para garantizar la integridad de los datos.

La eliminación de una rutina conservará los entrenamientos
realizados anteriormente.

### 6.7. Endpoints de entrenamientos

| Método | Endpoint | Descripción |
|---|---|---|
| GET | /api/v1/workouts | Consultar el historial |
| GET | /api/v1/workouts/:id | Consultar un entrenamiento |
| POST | /api/v1/workouts | Iniciar un entrenamiento |
| PATCH | /api/v1/workouts/:id | Actualizar o finalizar una sesión |
| DELETE | /api/v1/workouts/:id | Eliminar un entrenamiento |

Cuando el usuario comience un entrenamiento se creará
una nueva sesión.

Durante su ejecución podrá registrar las series realizadas.

Al finalizar el entrenamiento se almacenará la fecha
de finalización y se podrá calcular su duración.

### 6.8. Endpoints de series

| Método | Endpoint | Descripción |
|---|---|---|
| GET | /api/v1/workouts/:id/sets | Consultar las series |
| POST | /api/v1/workouts/:id/sets | Registrar una serie |
| PATCH | /api/v1/workouts/:id/sets/:setId | Modificar una serie |
| DELETE | /api/v1/workouts/:id/sets/:setId | Eliminar una serie |

Cada serie estará vinculada a un entrenamiento y a un
ejercicio determinado.

El servidor comprobará que el entrenamiento pertenece
al usuario autenticado y que la serie corresponde al
entrenamiento solicitado.

### 6.9. Códigos de respuesta HTTP

| Código | Significado | Utilización |
|---|---|---|
| 200 | OK | Consulta o actualización correcta |
| 201 | Created | Creación correcta de un recurso |
| 204 | No Content | Eliminación correcta sin contenido |
| 400 | Bad Request | Datos incorrectos o incompletos |
| 401 | Unauthorized | Autenticación ausente o inválida |
| 403 | Forbidden | Permisos insuficientes |
| 404 | Not Found | Recurso inexistente |
| 500 | Internal Server Error | Error interno del servidor |

### 6.10. Ejemplo de solicitud y respuesta

#### Creación de una rutina

Método: POST

Endpoint: `/api/v1/routines`

Cuerpo de la solicitud:

```json
{
  "name": "Pecho y tríceps",
  "description": "Entrenamiento de hipertrofia",
  "difficulty": "intermediate",
  "location": "gym",
  "exercises": [
    {
      "exerciseId": 1,
      "sets": 4,
      "reps": "8-12",
      "restSeconds": 90,
      "position": 1
    }
  ]
}
```

Respuesta correcta (201 Created):

```json
{
  "success": true,
  "message": "Rutina creada correctamente",
  "data": {
    "id": 15,
    "name": "Pecho y tríceps",
    "description": "Entrenamiento de hipertrofia",
    "difficulty": "intermediate",
    "location": "gym",
    "exercises": [
      {
        "exerciseId": 1,
        "sets": 4,
        "reps": "8-12",
        "restSeconds": 90,
        "position": 1
      }
    ]
  }
}
```

Respuesta de error (400 Bad Request):

```json
{
  "success": false,
  "message": "Los datos proporcionados no son válidos",
  "errors": [
    "El nombre de la rutina es obligatorio",
    "El número de series debe ser mayor que cero"
  ]
}
```

### 6.11. Validación de datos

El backend validará los datos recibidos antes de realizar
cualquier operación sobre la base de datos.

Se aplicarán las siguientes comprobaciones:

- Presencia de los campos obligatorios.
- Tipos de datos correctos.
- Longitud permitida de los textos.
- Identificadores válidos.
- Existencia de los recursos relacionados.
- Valores numéricos dentro de los límites permitidos.
- Propiedad de los recursos solicitados.
- Permisos del usuario autenticado.

### 6.12. Arquitectura por capas del backend

El backend estará organizado en diferentes capas para
separar las responsabilidades y facilitar el mantenimiento.

| Carpeta | Responsabilidad |
|---|---|
| routes | Definir los endpoints y métodos HTTP |
| controllers | Gestionar solicitudes y respuestas |
| services | Implementar la lógica de negocio |
| middlewares | Verificar autenticación y permisos |
| validators | Validar los datos recibidos |
| config | Configurar servicios externos |
| types | Definir interfaces y tipos |
| utils | Proporcionar funciones auxiliares |

El tratamiento de errores se centralizará mediante un
middleware para proporcionar respuestas consistentes
y evitar exponer información interna del servidor.
## 7. Contratos de datos

Para garantizar una comunicación consistente entre el
frontend y el backend se definirán contratos de datos
mediante interfaces y tipos de TypeScript.

Estos contratos establecerán la estructura de la información
intercambiada mediante la API REST, especificando los campos
obligatorios, los tipos de datos y los posibles resultados
de cada operación.

### 7.1. Convenciones de nomenclatura

Se utilizará camelCase para las propiedades de los objetos
TypeScript y snake_case para las columnas de PostgreSQL.

| Base de datos | TypeScript |
|---|---|
| user_id | userId |
| full_name | fullName |
| avatar_url | avatarUrl |
| muscle_group | muscleGroup |
| exercise_id | exerciseId |
| routine_id | routineId |
| rest_seconds | restSeconds |
| weight_kg | weightKg |
| started_at | startedAt |
| completed_at | completedAt |
| created_at | createdAt |
| updated_at | updatedAt |

El backend realizará las conversiones necesarias entre
ambos formatos.

Los identificadores UUID se representarán mediante string.
Las fechas se transmitirán como cadenas de texto en
formato ISO 8601.

Los identificadores numéricos deberán mantenerse dentro
del rango de enteros seguros de JavaScript.

### 7.2. Contrato del perfil de usuario

La interfaz Profile representará la información pública
para el propio usuario de su perfil de aplicación.

```typescript
export interface Profile {
    readonly id: string;
    username: string;
    fullName: string | null;
    avatarUrl: string | null;
    readonly createdAt: string;
    readonly updatedAt: string;
}
```

Para actualizar el perfil se utilizará el siguiente tipo:

```typescript
export type UpdateProfileInput = Partial<
    Pick<Profile, "username" | "fullName" | "avatarUrl">
>;
```

Esto permitirá modificar únicamente las propiedades
habilitadas para la edición.

Las credenciales de autenticación serán gestionadas
por Supabase Auth.

### 7.3. Contrato de ejercicios

La interfaz Exercise representará cada ejercicio disponible
en la biblioteca de Forja Rep.

```typescript
export interface Exercise {
    readonly id: number;
    name: string;
    muscleGroup: string;
    equipment: string | null;
    instructions: string | null;
    imageUrl: string | null;
    readonly createdAt: string;
    readonly updatedAt: string;
}
```

También se definirán los filtros disponibles para realizar
consultas sobre el catálogo.

```typescript
export interface ExerciseFilters {
    search?: string;
    muscleGroup?: string;
    equipment?: string;
}
```

Los filtros serán opcionales para permitir consultar
el catálogo completo o realizar búsquedas específicas.

### 7.4. Contrato de ejercicios asociados a rutinas

La interfaz RoutineExercise representará la configuración
de un ejercicio dentro de una rutina.

```typescript
export interface RoutineExercise {
    exerciseId: number;
    sets: number;
    reps: string;
    restSeconds: number;
    position: number;
}
```

La propiedad reps será de tipo string para permitir
representar tanto cantidades concretas como rangos
de repeticiones.

Ejemplos:

- 10
- 8-12
- 12-15

### 7.5. Contrato de rutinas

Se definirán tipos específicos para limitar los valores
permitidos en la dificultad y ubicación de las rutinas.

```typescript
export type Difficulty =
    | "beginner"
    | "intermediate"
    | "advanced";

export type WorkoutLocation =
    | "home"
    | "gym"
    | "both";
```

La interfaz Routine representará una rutina completa.

```typescript
export interface Routine {
    readonly id: number;
    name: string;
    description: string | null;
    difficulty: Difficulty;
    location: WorkoutLocation;
    exercises: RoutineExercise[];
}
```

Para crear una rutina se utilizará un contrato que
excluya el identificador generado por la base de datos.

```typescript
export type CreateRoutineInput =
    Omit<Routine, "id" | "description"> & {
        description?: string | null;
    };
```

Para modificar una rutina se utilizará el tipo Partial.

```typescript
export type UpdateRoutineInput =
    Partial<CreateRoutineInput>;
```

Esto permitirá actualizar únicamente los campos que
el usuario haya modificado.

Si una actualización incluye la propiedad exercises,
esta representará la nueva lista completa de ejercicios
asociados a la rutina.

### 7.6. Contrato de entrenamientos

La interfaz WorkoutSession representará una sesión de
entrenamiento iniciada por un usuario.

```typescript
export interface WorkoutSession {
    readonly id: number;
    routineId: number | null;
    startedAt: string;
    completedAt: string | null;
    notes: string | null;
}
```

Para iniciar un entrenamiento se utilizará:

```typescript
export interface CreateWorkoutInput {
    routineId?: number | null;
    notes?: string;
}
```

Para modificar o finalizar un entrenamiento:

```typescript
export interface UpdateWorkoutInput {
    completedAt?: string;
    notes?: string | null;
}
```

La fecha de inicio será generada por el servidor.

Mientras el entrenamiento permanezca abierto, la propiedad
completedAt tendrá el valor null.

### 7.7. Contrato de series realizadas

La interfaz WorkoutSet representará los datos de una serie
realizada durante un entrenamiento.

```typescript
export interface WorkoutSet {
    readonly id: number;
    readonly sessionId: number;
    exerciseId: number;
    setNumber: number;
    reps: number;
    weightKg: number;
}
```

Para registrar una nueva serie:

```typescript
export type CreateWorkoutSetInput =
    Omit<WorkoutSet, "id" | "sessionId">;
```

Para modificar una serie existente:

```typescript
export type UpdateWorkoutSetInput =
    Partial<CreateWorkoutSetInput>;
```

El identificador del entrenamiento se obtendrá de la
ruta de la solicitud HTTP.

### 7.8. Contrato genérico de respuestas de la API

Para mantener una estructura uniforme en las respuestas
de la API se utilizarán tipos genéricos.

Se distinguirán las respuestas correctas de las respuestas
de error mediante una unión discriminada.

```typescript
export interface ApiSuccess<T> {
    success: true;
    message: string;
    data: T;
}

export interface ApiError {
    success: false;
    message: string;
    errors: string[];
}

export type ApiResponse<T> =
    | ApiSuccess<T>
    | ApiError;
```

La propiedad success permitirá identificar el resultado
de la operación y acceder de forma segura a las propiedades
correspondientes.

Ejemplos de utilización:

```typescript
type ProfileResponse = ApiResponse<Profile>;

type ExerciseResponse = ApiResponse<Exercise>;

type ExercisesResponse = ApiResponse<Exercise[]>;

type RoutineResponse = ApiResponse<Routine>;

type RoutinesResponse = ApiResponse<Routine[]>;

type WorkoutResponse = ApiResponse<WorkoutSession>;

type WorkoutsResponse = ApiResponse<WorkoutSession[]>;

type WorkoutSetsResponse = ApiResponse<WorkoutSet[]>;
```

Las operaciones de eliminación que devuelvan el código
HTTP 204 no incluirán un cuerpo JSON.

### 7.9. Correspondencia entre operaciones y contratos

| Operación | Datos enviados | Datos devueltos en caso de éxito |
|---|---|---|
| Consultar perfil | Ninguno | Profile |
| Actualizar perfil | UpdateProfileInput | Profile |
| Consultar ejercicios | ExerciseFilters | Exercise[] |
| Consultar ejercicio | ID | Exercise |
| Consultar rutinas | Ninguno | Routine[] |
| Consultar rutina | ID | Routine |
| Crear rutina | CreateRoutineInput | Routine |
| Actualizar rutina | UpdateRoutineInput | Routine |
| Eliminar rutina | ID | Sin contenido |
| Consultar entrenamientos | Ninguno | WorkoutSession[] |
| Consultar entrenamiento | ID | WorkoutSession |
| Iniciar entrenamiento | CreateWorkoutInput | WorkoutSession |
| Actualizar entrenamiento | UpdateWorkoutInput | WorkoutSession |
| Eliminar entrenamiento | ID | Sin contenido |
| Consultar series | ID de sesión | WorkoutSet[] |
| Registrar serie | CreateWorkoutSetInput | WorkoutSet |
| Actualizar serie | UpdateWorkoutSetInput | WorkoutSet |
| Eliminar serie | ID de sesión y serie | Sin contenido |

Los identificadores necesarios para cada operación se
enviarán mediante los parámetros de las rutas.

Las respuestas con contenido estarán envueltas en el
contrato genérico ApiResponse<T>.

### 7.10. Estados de las solicitudes de red

Para representar los diferentes estados de una solicitud
en el frontend se utilizará una unión discriminada.

```typescript
export type RequestState<T> =
    | { status: "loading" }
    | { status: "success"; data: T }
    | { status: "error"; message: string }
    | { status: "empty" };
```

Esto permitirá que los componentes de React muestren
diferentes elementos según el estado de la solicitud.

- Indicadores de carga.
- Información obtenida correctamente.
- Mensajes de error.
- Mensajes de ausencia de resultados.

### 7.11. Validación de los contratos

TypeScript permitirá detectar errores de tipos durante
el desarrollo y facilitará la comunicación entre las
diferentes capas de la aplicación.

Además, el backend realizará validaciones durante la
ejecución para comprobar que los datos recibidos cumplen
con las restricciones establecidas.

Se comprobarán aspectos como los siguientes:

- Presencia de los campos obligatorios.
- Tipos de datos correctos.
- Valores permitidos.
- Cantidades y pesos válidos.
- Fechas coherentes.
- Existencia de los recursos relacionados.
- Permisos del usuario.
- Presencia de al menos un campo válido en las
  actualizaciones parciales.

Los contratos compartidos se mantendrán sincronizados
entre el frontend y el backend para evitar inconsistencias.
## 8. Diagrama del flujo de datos

El flujo de datos de Forja Rep describe cómo se
comunican los diferentes componentes de la aplicación
desde que el usuario realiza una acción hasta que
recibe una respuesta.

La aplicación seguirá una arquitectura cliente-servidor,
con una separación de responsabilidades entre la
interfaz de usuario, la lógica de negocio, la
autenticación y la persistencia de datos.

### 8.1. Diagrama general del flujo de datos

```mermaid
flowchart TD

    A[Usuario] --> B[Interfaz de usuario]

    subgraph Frontend
        B --> C[Componentes React]
        C --> D[Estado y Hooks]
        D --> E[Cliente HTTP]
    end

    subgraph Autenticacion[Autenticación]
        F[Supabase Auth]
    end

    subgraph Backend
        G[API REST - Express]
        H[Middleware de autenticación]
        I[Validación de datos]
        J[Controladores]
        K[Servicios y lógica de negocio]
        L[Gestión de errores]
    end

    subgraph Persistencia
        M[(PostgreSQL - Supabase)]
    end

    C -->|Inicio de sesión| F
    F -->|Sesión y token| D

    E -->|Petición HTTP con token| G
    G --> H
    H -->|Verificar identidad| F
    F -->|Resultado de autenticación| H

    H -->|Usuario autenticado| I
    H -->|Acceso rechazado| L

    I -->|Datos válidos| J
    I -->|Datos incorrectos| L

    J --> K
    K -->|Consulta o escritura| M
    M -->|Resultados| K

    K -->|Resultado| J
    K -->|Error| L

    J -->|Respuesta JSON o HTTP 204| E
    L -->|Respuesta de error| E

    E -->|Actualizar estado| D
    D -->|Renderizado| C
    C --> B
    B -->|Resultado visual| A

    style A fill:#475569,color:#ffffff
    style B fill:#c5f36c,color:#111827
    style C fill:#c5f36c,color:#111827
    style D fill:#c5f36c,color:#111827
    style E fill:#c5f36c,color:#111827

    style F fill:#34d399,color:#111827

    style G fill:#60a5fa,color:#111827
    style H fill:#60a5fa,color:#111827
    style I fill:#60a5fa,color:#111827
    style J fill:#60a5fa,color:#111827
    style K fill:#60a5fa,color:#111827

    style L fill:#f87171,color:#111827
    style M fill:#c084fc,color:#111827
```

### 8.2. Responsabilidades de cada capa

| Capa | Responsabilidad |
|---|---|
| Usuario | Interactuar con la aplicación |
| Interfaz de usuario | Mostrar información y recoger acciones |
| Componentes React | Representar los elementos visuales |
| Estado y Hooks | Gestionar los datos temporales de la interfaz |
| Cliente HTTP | Enviar solicitudes y procesar respuestas |
| Supabase Auth | Gestionar la autenticación y las sesiones |
| API REST | Recibir y dirigir las peticiones HTTP |
| Middleware | Comprobar la identidad del usuario |
| Validadores | Verificar los datos recibidos |
| Controladores | Coordinar las solicitudes y respuestas |
| Servicios | Ejecutar la lógica de negocio y comprobar permisos |
| PostgreSQL | Almacenar la información de forma persistente |
| Gestión de errores | Centralizar las respuestas de error |

### 8.3. Flujo de autenticación

La autenticación de los usuarios se realizará
mediante Supabase Auth.

```mermaid
flowchart TD

    A[Usuario] --> B[Formulario de inicio de sesión]
    B --> C[Supabase Auth]
    C --> D{¿Credenciales válidas?}

    D -->|Sí| E[Crear sesión]
    E --> F[Actualizar AuthContext]
    F --> G[Acceder al panel principal]

    D -->|No| H[Mostrar mensaje de error]
    H --> B

    style A fill:#475569,color:#ffffff
    style B fill:#c5f36c,color:#111827
    style C fill:#34d399,color:#111827
    style D fill:#facc15,color:#111827
    style E fill:#60a5fa,color:#111827
    style F fill:#60a5fa,color:#111827
    style G fill:#c5f36c,color:#111827
    style H fill:#f87171,color:#111827
```

Una vez autenticado el usuario, el frontend utilizará
el token de acceso para realizar solicitudes a los
recursos protegidos de la API REST.

El backend verificará la identidad del usuario y
comprobará sus permisos antes de permitir el acceso
a los datos solicitados.

### 8.4. Ejemplo práctico de creación de una rutina

El siguiente diagrama representa el proceso completo
de creación de una rutina de entrenamiento.

```mermaid
sequenceDiagram

    actor U as Usuario
    participant R as React
    participant API as API REST
    participant AUTH as Supabase Auth
    participant DB as PostgreSQL

    U->>R: Completar formulario de rutina
    R->>R: Validar campos
    R->>API: POST /api/v1/routines con token

    API->>AUTH: Verificar identidad
    AUTH-->>API: Resultado de autenticación

    alt Usuario autenticado

        API->>API: Validar datos y permisos

        alt Datos válidos

            API->>DB: Guardar rutina y ejercicios
            DB-->>API: Rutina creada
            API-->>R: 201 Created
            R->>R: Actualizar estado
            R-->>U: Mostrar rutina creada

        else Datos incorrectos

            API-->>R: 400 Bad Request
            R-->>U: Mostrar errores de validación

        end

    else Sesión no válida

        API-->>R: 401 Unauthorized
        R-->>U: Solicitar inicio de sesión

    end
```

La creación de la rutina y sus ejercicios asociados
se realizará mediante una transacción para garantizar
la integridad de los datos.

Si alguna operación falla, se revertirán los cambios
de la transacción para evitar registros incompletos.

### 8.5. Gestión de errores durante el flujo de datos

Durante la comunicación entre el frontend y el
backend pueden producirse diferentes errores.

La aplicación gestionará estas situaciones mediante
respuestas HTTP y mensajes comprensibles para el usuario.

| Código HTTP | Situación | Comportamiento del frontend |
|---|---|---|
| 400 | Datos incorrectos | Mostrar errores de validación |
| 401 | Sesión no válida | Solicitar autenticación |
| 403 | Permisos insuficientes | Informar del acceso denegado |
| 404 | Recurso inexistente | Mostrar un aviso |
| 500 | Error interno del servidor | Mostrar un mensaje genérico |

También se gestionarán los errores de conexión
para informar al usuario y permitirle volver a
intentar la operación.

### 8.6. Persistencia y actualización de la interfaz

PostgreSQL será la fuente principal de información
de los datos de entrenamiento de la aplicación.

El frontend mantendrá temporalmente los datos
necesarios para representar la interfaz de usuario.

Cuando se realice una operación de creación,
modificación o eliminación, React actualizará
su estado después de recibir la confirmación
del servidor.

Este comportamiento permitirá:

- Mantener la coherencia entre la interfaz y la base de datos.
- Evitar la duplicación innecesaria de información.
- Conservar los datos entre diferentes dispositivos.
- Recuperar la información al recargar la página.
- Informar al usuario cuando una operación falle.
- Evitar el almacenamiento de datos de negocio en localStorage.