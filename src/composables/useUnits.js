import { useQuery } from '@tanstack/vue-query'
import { supabase, supabaseConfigured } from '@/lib/supabaseClient'

const fallbackUnits = [
  { id: 1, label: 'Unidad 1', description: 'Introducción' },
  { id: 2, label: 'Unidad 2', description: 'Gramática' },
  { id: 3, label: 'Unidad 3', description: 'Vocabulario' },
  { id: 4, label: 'Unidad 4', description: 'Comprensión' },
]

async function fetchUnits() {
  if (!supabaseConfigured) {
    return fallbackUnits
  }

  const { data, error } = await supabase
    .from('units')
    .select('id, label, description')
    .order('sort_order')
  if (error) throw error
  return data
}

export function useUnits() {
  return useQuery({
    queryKey: ['units'],
    queryFn: fetchUnits,
    staleTime: Infinity
  })
}
