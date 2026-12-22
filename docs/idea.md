# Forja Rep 2.0 -Definición del Proyecto

## 1. Descripción general

Forja Rep es una aplicación web fullstack orientada a la
planificación de entrenamientos, el registro de la actividad
física y el seguimiento del progreso deportivo.

El objetivo es ofrecer una herramienta que permita a los
usuarios organizar sus entrenamientos de manera personalizada,
consultar ejercicios y analizar su evolución a lo largo
del tiempo.

La aplicación contará con una interfaz intuitiva, moderna
y adapatable a dispositivos móviles y de escritorio.

## 2. Origen y motivación del proyecto

La idea surge de mi interés por el entrenamiento físico
y el desarrolo de aplicaciones web.

Anteriormente desarrolle una primera versión de Forja Rep
utilizando Laravel, Blade y MySQL.

Para este proyecto he decidido recuperar la idea original
y desarrollar una nueva versión desde cero, aprovechando 
los conocimientos adquiridos durante el curso.

Esta nueva versión permitirá trabajar con una arquitectura
que separa el fronted del backend, utilizar una API REST
y aplicar tecnologías como React, TypeScript, Tailwind CSS,
Express y Supabase.

También supone una oportunidad para identificar aspectos mejorales
de la aplicación anterior y replantear algunas de sus funcionalidades.

## 3. Problema que intenta resolver

Muchas personas que entrenan en el gimnasio tienen dificultades
para organizar sus rutinas y realizar un seguimiento adecuado
de sus progresos.

Es habitual utilizar diferentes herramientas como aplicaciones
de notas, hojas de cálculo o libretas para registrar los
entrenamientos.

Esto puede provocar los siguientes problemas:

- Pérdida de información sobre entrenamientos anteriores.
- Dificultad para recordar los pesos utilizados.
- Falta de organización de las rutinas.
- Dificultad para identificar mejoras en el rendimiento.
- Falta de motivación al no visualizar los progresos.
- Información distribuida entre diferentes herramientas.

Forja Rep pretende resolver estos problemas centralizando
la información deportiva en una única aplicación.

## 4. Público objetivo

### Usuarios principiantes

Personas que comienzan a entrenar y necesitan una herramienta
que les ayude a organizar sus ejercicios y mantener una
rutina de entrenamiento.

### Usuarios intermedios

Personas que entrenan regularmente y desean llevar un
control de sus series, repeticiones, pesos y descansos.

### Usuarios avanzados

Deportistas que necesitan consultar estadísticas, analizar
su rendimiento y realizar un seguimiento de sus marcas
personales.

## 5. Objetivos del proyecto

### Objetivo general

Desarrollar una aplicación web que facilite la planificación,
el registro y el seguimiento de los entrenamientos físicos.

### Objetivos específicos

- Facilitar la creación de rutinas personalizadas.
- Permitir el registro de entrenamientos.
- Centralizar la información deportiva del usuario.
- Visualizar la evolución del rendimiento mediante gráficos.
- Fomentar la constancia y la motivación.
- Garantizar una experiencia adaptable a diferentes dispositivos.
- Proteger la información personal de cada usuario.

## 6. Funcionalidades principales

### 6.1. Gestión de usuarios

- Registro mediante correo electrónico y contraseña.
- Inicio y cierre de sesión.
- Recuperación de contraseña.
- Edición del perfil personal.
- Acceso protegido a la información privada.

### 6.2. Panel principal

- Resumen de la actividad deportiva.
- Número de entrenamientos realizados.
- Últimos entrenamientos registrados.
- Acceso rápido a las rutinas.
- Estadísticas generales del usuario.

### 6.3. Biblioteca de ejercicios

- Consulta del catálogo de ejercicios.
- Búsqueda por nombre.
- Filtrado por grupo muscular.
- Información sobre el material necesario.
- Instrucciones de ejecución.

### 6.4. Gestión de rutinas

- Creación de rutinas personalizadas.
- Edición y eliminación de rutinas.
- Selección de ejercicios.
- Configuración de series y repeticiones.
- Configuración de tiempos de descanso.
- Organización del orden de los ejercicios.

### 6.5. Registro de entrenamientos

- Selección de una rutina.
- Registro de los ejercicios realizados.
- Registro del peso utilizado en cada serie.
- Registro de repeticiones completadas.
- Control de la duración del entrenamiento.
- Finalización y almacenamiento del entrenamiento.
- Consulta del historial de sesiones.

### 6.6. Seguimiento del progreso

- Visualización de estadísticas personales.
- Seguimiento de marcas personales.
- Gráficos de evolución de cargas.
- Consulta de la frecuencia de entrenamiento.
- Cálculo del volumen de entrenamiento.

## 7. Ejemplo de uso de la aplicación

Un usuario se registra en Forja Rep y accede a su panel
principal.

Desde la sección de rutinas crea una nueva rutina llamada
"Pecho y tríceps" y selecciona los siguientes ejercicios:

| Ejercicio | Series | Repeticiones | Descanso |
|---|---|---|---|
| Press de banca | 4 | 10 | 90 segundos |
| Press inclinado | 3 | 12 | 90 segundos |
| Aperturas | 3 | 12 | 60 segundos |
| Extensión de tríceps | 3 | 15 | 60 segundos |

Cuando comienza su entrenamiento, registra el peso utilizado
y las repeticiones realizadas en cada serie.

Al finalizar, la aplicación almacena los resultados y
actualiza las estadísticas del usuario.

En futuros entrenamientos podrá consultar los registros
anteriores y comprobar cómo ha evolucionado su rendimiento.

## 8. Funcionalidades opcionales

Una vez completadas las funcionalidades principales,
se valorará incorporar las siguientes mejoras:

- Clasificación de usuarios mediante un sistema de puntos.
- Sistema de logros y recompensas.
- Temporizador de descanso entre series.
- Organización de ejercicios mediante arrastrar y soltar.
- Personalización del tema visual.
- Animaciones y transiciones.
- Pruebas automatizadas.
- Documentación interactiva de la API con Swagger.

## 9. Alcance de la primera versión (MVP)

El producto mínimo viable permitirá completar el flujo
principal de utilización de la aplicación.

El usuario podrá:

1. Registrarse e iniciar sesión.
2. Consultar la biblioteca de ejercicios.
3. Crear una rutina personalizada.
4. Realizar y registrar un entrenamiento.
5. Consultar el historial de entrenamientos.
6. Visualizar sus estadísticas básicas.
7. Gestionar su perfil y cerrar sesión.

La primera versión se considerará funcional cuando un
usuario pueda completar este proceso y recuperar sus
datos después de cerrar y volver a iniciar sesión.

Las funcionalidades de gamificación y personalización
avanzada quedarán para una fase posterior.

## 10. Migración tecnológica

La aplicación original se utilizará como referencia para
el desarrollo de esta nueva versión.

| Versión original | Nueva versión |
|---|---|
| Laravel | Node.js y Express |
| PHP | TypeScript |
| Blade | React |
| CSS tradicional | Tailwind CSS |
| MySQL y TiDB | PostgreSQL en Supabase |
| Autenticación de Laravel | Supabase Auth |
| Controladores Laravel | API REST con Express |

Se conservarán los conceptos principales del modelo
de datos y la identidad visual del proyecto original.

El desarrollo se realizará en un repositorio independiente.

Inicialmente se utilizarán datos de prueba para comprobar
el funcionamiento de la nueva arquitectura antes de
plantear una migración de los datos existentes.

## 11. Tecnologías utilizadas

### Frontend

- React
- TypeScript
- Vite
- Tailwind CSS
- React Router
- Context API
- Lucide React
- Recharts
- date-fns

### Backend

- Node.js
- Express
- TypeScript
- API REST

### Base de datos y autenticación

- Supabase
- PostgreSQL
- Supabase Auth

### Herramientas de desarrollo

- Visual Studio Code
- Git
- GitHub
- Trello
- Vercel

## 12. Identidad visual

La aplicación mantendrá la identidad visual de Forja Rep,
utilizando una estética deportiva con fondos oscuros,
tipografías destacadas y elementos de color verde lima.

La paleta de colores inicial será la siguiente:

| Color | Código hexadecimal | Uso |
|---|---|---|
| Verde lima | #C5F36C | Botones y elementos destacados |
| Negro | #09090B | Fondo principal |
| Gris oscuro | #18181B | Tarjetas y contenedores |
| Blanco | #FFFFFF | Textos principales |
| Gris claro | #A1A1AA | Textos secundarios |

El diseño priorizará la facilidad de uso desde dispositivos
móviles, teniendo en cuenta que muchos usuarios utilizarán
la aplicación durante sus entrenamientos.

## 13. Posibles mejoras futuras

- Integración con relojes inteligentes.
- Seguimiento nutricional.
- Registro de medidas corporales.
- Recomendaciones de entrenamiento personalizadas.
- Perfiles para entrenadores personales.
- Gestión de clientes por parte de entrenadores.
- Sistema de seguimiento entre usuarios.
- Desarrollo de una aplicación móvil.
- Exportación de estadísticas en PDF.

## 14. Conclusión

Forja Rep 2.0 representa una oportunidad para aplicar
los conocimientos adquiridos durante el curso mediante
el desarrollo de una aplicación basada en una necesidad real.

El proyecto me permitirá mejorar mis habilidades en
desarrollo frontend y backend, arquitectura de software,
gestión de bases de datos, autenticación, planificación
y documentación de proyectos.

Además, mi intención es continuar ampliando sus
funcionalidades una vez finalizada la actividad académica
e incorporarlo a mi portfolio profesional.