import { createClient } from "@supabase/supabase-js";

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
const supabasePublishableKey = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY;
export const supabaseConfigured = Boolean(supabaseUrl && supabasePublishableKey);

function createDummyQuery(data = []) {
  const query = {
    select() { return this },
    order() { return this },
    eq() { return this },
    async insert() { return { data: null, error: null } },
    async update() { return { data: null, error: null } },
    async delete() { return { data: null, error: null } },
    then(onFulfilled) {
      return Promise.resolve(onFulfilled({ data, error: null }))
    },
    catch() {
      return Promise.resolve({ data, error: null })
    }
  }

  return query
}

const dummySupabase = {
  auth: {
    async getSession() { return { data: { session: null } } },
    onAuthStateChange(callback) {
      if (typeof callback === 'function') {
        callback('INIT', null)
      }
      return { data: { subscription: null } }
    },
    async signInWithPassword() { return { data: null, error: null } },
    async signUp() { return { data: null, error: null } },
    async signOut() { return { error: null } }
  },
  from() {
    return createDummyQuery([])
  }
}

export const supabase = supabaseConfigured
  ? createClient(supabaseUrl, supabasePublishableKey)
  : dummySupabase;

if (!supabaseConfigured) {
  console.warn('[supabaseClient] VITE_SUPABASE_URL or VITE_SUPABASE_PUBLISHABLE_KEY not set. starting in local demo mode.')
}
