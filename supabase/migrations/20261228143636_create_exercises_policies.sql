-- ============================================
-- FORJA REP
-- Políticas de acceso al catálogo de ejercicios
-- ============================================

-- Retirar los permisos generales
REVOKE ALL ON TABLE public.exercises
FROM PUBLIC, anon, authenticated;

-- Permitir únicamente la lectura
-- a los usuarios autenticados
GRANT SELECT ON TABLE public.exercises
TO authenticated;

-- Permitir consultar todos los ejercicios
-- del catálogo a los usuarios autenticados
CREATE POLICY "Usuarios autenticados pueden consultar ejercicios"
ON public.exercises
FOR SELECT
TO authenticated
USING (true);
