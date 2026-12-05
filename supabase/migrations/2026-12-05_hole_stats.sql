-- Putts, GIR, FIR (Dec 5, 2026). Additive: three new nullable columns, nothing existing changes.
-- On the live card these sit in cards.scores.__stats = { slug: { p: [putts], g: [GIR], f: [FIR] } } (no change to cards).
-- When the card is submitted each family player's round keeps its own lists here, one entry per hole
-- (null = not entered), like hole_scores and drives. gt_save writes them with no change (it reads the columns).
-- Run once in Supabase > SQL Editor.
alter table public.rounds add column if not exists putts int[];
alter table public.rounds add column if not exists gir boolean[];
alter table public.rounds add column if not exists fir boolean[];
