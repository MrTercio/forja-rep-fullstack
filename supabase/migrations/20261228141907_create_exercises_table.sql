-- ============================================
-- FORJA REP
-- Creación del catálogo de ejercicios
-- ============================================

CREATE TABLE public.exercises (

    -- Identificador único del ejercicio
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    -- Información del ejercicio
    name VARCHAR(100) NOT NULL,
    muscle_group VARCHAR(60) NOT NULL,
    equipment VARCHAR(100),
    instructions TEXT,
    image_url TEXT,

    -- Fechas de creación y actualización
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    -- Validaciones
    CONSTRAINT exercises_name_not_empty
        CHECK (TRIM(name) <> ''),

    CONSTRAINT exercises_muscle_group_not_empty
        CHECK (TRIM(muscle_group) <> '')
);

-- Activar la seguridad a nivel de filas
ALTER TABLE public.exercises
ENABLE ROW LEVEL SECURITY;
