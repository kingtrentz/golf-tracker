-- Adds Paul Walker Golf Course (Bowling Green, KY), a 9-hole city course, saved as 18 holes played twice:
-- holes 10 to 18 are holes 1 to 9 again (config.js nineTwice makes their maps the same).
-- Pars and yardage-based ratings from the city's scorecard (bgky.org/golf/paul-walker/scorecard), Dec 5, 2026:
-- par 35 a nine, 70 for 18. Older cards list hole 6 as a par 5 (par 36); fix on the card with Par if it plays as one.
-- Hole handicaps: the older 18-hole style card's order (front odd, back even), since the city card has none.
-- Location from the course's listing (1044 Covington St). Data only, no schema change; safe to run twice.
insert into courses (name, tee_name, rating, slope, par, pars, sis, lat, lng, city, state)
select 'Paul Walker Golf Course', t.tee, t.rating, t.slope, 70,
  array[4,5,3,4,4,4,4,3,4,4,5,3,4,4,4,4,3,4],
  array[9,1,17,13,5,7,3,15,11,10,2,18,14,6,8,4,16,12],
  36.979922, -86.43537, 'Bowling Green', 'KY'
from (values ('Black', 67.6, 121), ('Gold', 67.6, 121), ('Green', 64.1, 114), ('Red', 67.3, 116)) as t(tee, rating, slope)
where not exists (select 1 from courses where name = 'Paul Walker Golf Course');
