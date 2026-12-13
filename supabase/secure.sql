-- Still With You only uses Supabase Realtime presence (channel 'sky-presence'); it stores
-- nothing in tables. The anon key in index.html is public by design, so make sure no table is
-- readable or writable with it: turn on Row Level Security for every table in the public
-- schema. With RLS on and no policies, the anon key can't touch any rows.
-- Run in Supabase: SQL Editor -> New query -> paste -> Run. Safe to run more than once.

do $$
declare t record;
begin
  for t in select schemaname, tablename from pg_tables where schemaname = 'public' loop
    execute format('alter table %I.%I enable row level security', t.schemaname, t.tablename);
    raise notice 'RLS on: %.%', t.schemaname, t.tablename;
  end loop;
end $$;

-- Check: every row here should say true.
select tablename, rowsecurity from pg_tables where schemaname = 'public' order by 1;
