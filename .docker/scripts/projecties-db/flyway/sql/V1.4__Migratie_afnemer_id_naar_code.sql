alter table if exists public.abonnees alter column afnemer_id type integer using (afnemer_id::integer);
alter table if exists public.abonnees rename afnemer_id to afnemer_code;


alter table if exists public.abonnementen
	rename constraint fk_abonnementen_groep_id__id to fk_abonnementen_groep_id;

alter table if exists public.gebeurtenissen
	rename constraint fk_gebeurtenissen_abonnee_id__id to fk_gebeurtenissen_abonnee_id;

alter table if exists public.groepen
	rename constraint fk_groepen_abonnee_id__id to fk_groepen_abonnee_id;
