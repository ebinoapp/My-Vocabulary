create table public.vocabulary_decks (
 id uuid primary key, user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 title text not null check (char_length(title) between 1 and 120),
 cards jsonb not null check (jsonb_typeof(cards)='array' and jsonb_array_length(cards) between 1 and 3000),
 created_at timestamptz not null default now()
);
alter table public.vocabulary_decks enable row level security;
revoke all on public.vocabulary_decks from anon, authenticated;
grant select, insert on public.vocabulary_decks to authenticated;
create policy vocab_read_own on public.vocabulary_decks for select to authenticated using ((select auth.uid()) = user_id);
create policy vocab_insert_own on public.vocabulary_decks for insert to authenticated with check ((select auth.uid()) = user_id);
create index vocabulary_decks_user_idx on public.vocabulary_decks(user_id);
