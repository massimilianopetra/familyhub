-- Run this in the Supabase SQL Editor (Dashboard → SQL Editor → New query)
-- Sospensione / ripresa di una terapia dalla card.
-- is_active esiste già (false = terapia sospesa); suspended_at registra il
-- giorno da cui la terapia è sospesa (dose di quel giorno NON presa), così
-- la card può mostrare "Sospesa dal ...". Torna a null quando si riprende.
--
-- Le scorte vengono gestite lato app:
--   - alla sospensione si fissano su stock_units le scorte calcolate fino a
--     IERI (dosi fino al giorno prima della sospensione), e da lì restano
--     ferme finché la terapia è sospesa;
--   - alla ripresa stock_as_of diventa IERI, così lo scalo automatico
--     riparte dalla dose di oggi compresa, senza scalare retroattivamente le
--     dosi del periodo di sospensione.

alter table medicines
  add column if not exists suspended_at date;
