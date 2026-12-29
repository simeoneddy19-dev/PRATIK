import { createClient } from '@supabase/supabase-js';
const env = (import.meta as ImportMeta & {
  env: Record<string, string | undefined>;
}).env;
const supabaseUrl = env.VITE_SUPABASE_URL;
const supabaseAnonKey = env.VITE_SUPABASE_ANON_KEY;
export const supabase = url && key ? createClient(url, key) : null;
export const backendConfigured = Boolean(supabase);
