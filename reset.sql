-- Remise à zéro de la démo : SQL Editor > coller > "Run". À faire le jour de l'AG.
truncate public.prises restart identity;
insert into public.prises (prenom, pris_le) values ('Kevin', now() - interval '3 days');
