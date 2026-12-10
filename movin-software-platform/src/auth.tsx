import {createContext,useContext,useEffect,useState,ReactNode} from "react"; import type {Session,User} from "@supabase/supabase-js"; import {supabase} from "./supabase";
type Ctx={session:Session|null;user:User|null;loading:boolean;signOut:()=>Promise<void>};
const C=createContext<Ctx>({session:null,user:null,loading:true,signOut:async()=>{}});
export function AuthProvider({children}:{children:ReactNode}){const [session,setSession]=useState<Session|null>(null);const [loading,setLoading]=useState(true);
useEffect(()=>{if(!supabase){setLoading(false);return;}supabase.auth.getSession().then(({data})=>{setSession(data.session);setLoading(false)});const {data:{subscription}}=supabase.auth.onAuthStateChange((_e,s)=>setSession(s));return()=>subscription.unsubscribe()},[]);
const signOut=async()=>{if(supabase)await supabase.auth.signOut()};return <C.Provider value={{session,user:session?.user??null,loading,signOut}}>{children}</C.Provider>}
export const useAuth=()=>useContext(C);