-- Scheduled guests (Dec 5, 2026). Additive: one new nullable column, nothing existing changes.
-- Guests picked when a round is scheduled ahead (a match or an Individual round) are kept here,
-- { "g_<guest id>": { name, hcp, money } }, and fill the start form on the day.
-- gt_save writes it with no change (it reads the columns). Run once in Supabase > SQL Editor.
alter table public.matches add column if not exists guests jsonb;
