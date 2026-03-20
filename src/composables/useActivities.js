import { useQuery } from '@tanstack/vue-query'
import { supabase, supabaseConfigured } from '@/lib/supabaseClient'

const fallbackActivities = [
  { id: 1, unit: 1, level: 1, definition: '{"type":"choice","question":"¿Color?","options":"rojo,azul,verde"}' },
  { id: 2, unit: 1, level: 2, definition: '{"type":"fill-blanks","text":"Hola __"}' }
]

async function fetchActivities(unitId, level) {
  if (!supabaseConfigured) {
    return fallbackActivities.filter((a) => a.unit === Number(unitId) && a.level === Number(level))
  }

  const { data, error } = await supabase
    .from('activities')
    .select('id, level, definition')
    .eq('unit', unitId)
    .eq('level', level)
  if (error) throw error
  return data
}

export function useActivities(unitId, level) {
  return useQuery({
    queryKey: ['activities', unitId, level],
    queryFn: () => fetchActivities(unitId, level),
    staleTime: Infinity
  })
}

async function fetchLevelsByUnit(unitId) {
  if (!supabaseConfigured) {
    const grouped = fallbackActivities.filter((a) => a.unit === Number(unitId))
    const countByLevel = grouped.reduce((acc, row) => {
      acc[row.level] = (acc[row.level] || 0) + 1
      return acc
    }, {})

    return Object.entries(countByLevel)
      .map(([level, count]) => ({ level: Number(level), activityCount: count }))
      .sort((a, b) => a.level - b.level)
  }

  const { data, error } = await supabase
    .from('activities')
    .select('level')
    .eq('unit', unitId)
  if (error) throw error

  const countByLevel = data.reduce((acc, row) => {
    acc[row.level] = (acc[row.level] || 0) + 1
    return acc
  }, {})

  return Object.entries(countByLevel)
    .map(([level, count]) => ({ level: Number(level), activityCount: count }))
    .sort((a, b) => a.level - b.level)
}

export function useLevelsByUnit(unitId) {
  return useQuery({
    queryKey: ['levels-by-unit', unitId],
    queryFn: () => fetchLevelsByUnit(unitId),
    staleTime: Infinity
  })
}
