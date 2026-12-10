import { createClient } from "@supabase/supabase-js";
const url=import.meta.env.VITE_SUPABASE_URL as string|undefined;
const key=import.meta.env.VITE_SUPABASE_ANON_KEY as string|undefined;
export const supabase = url && key ? createClient(url,key,{auth:{persistSession:true,autoRefreshToken:true,detectSessionInUrl:true}}) : null;
export const apiUrl=import.meta.env.VITE_MOVIN_API_URL as string;
export const cloudUrl=import.meta.env.VITE_MOVIN_CLOUD_URL as string;
