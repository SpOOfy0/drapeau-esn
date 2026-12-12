-- À coller dans Supabase > SQL Editor, puis "Run". Peut être relancé : il repart de zéro.
drop table if exists public.prises;
create table public.prises (
  id      bigint generated always as identity primary key,
  prenom  text not null check (char_length(btrim(prenom)) between 1 and 30),
  pris_le timestamptz not null default now()
);

-- Les visiteurs peuvent lire et ajouter une prise (prénom seulement), rien d'autre.
alter table public.prises enable row level security;
revoke all on public.prises from anon, authenticated;
grant select on public.prises to anon;
grant insert (prenom) on public.prises to anon;
create policy "lecture publique" on public.prises for select to anon using (true);
create policy "ajout public"     on public.prises for insert to anon with check (true);

-- État de départ : Kevin a le drapeau depuis 3 jours.
insert into public.prises (prenom, pris_le) values ('Kevin', now() - interval '3 days');
