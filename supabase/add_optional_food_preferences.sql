-- Run this migration in Supabase SQL Editor before deploying the website update.
-- Safe to rerun. Existing feedback, registration links, archives, and policies remain intact.
begin;

alter table public.surveys
  add column if not exists preferred_food_items text,
  alter column experience drop not null,
  alter column rating drop not null;

notify pgrst, 'reload schema';

commit;
