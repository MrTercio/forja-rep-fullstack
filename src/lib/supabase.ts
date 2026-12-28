import { createClient } from '@supabase/supabase-js'

// Obtener las variables de entorno
const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabasePublishablekey= import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY

// Validar la configuración

if (!supabaseUrl || !supabasePublishablekey) {
throw new Error('Faltan las variables de entorno de Supabase')
}

// Crear y exportar el cliente de Supabase
export const supabase = createClient(supabaseUrl, supabasePublishablekey)
