create table public.protocolleren_gebeurtenissen
(
	request_id                  varchar(36)             not null,
	request_datum               timestamp default now() not null,
	afnemer_code                integer                 not null,
	pl_id                       bigint                  not null,
	request_zoek_rubrieken      text,
	request_gevraagde_rubrieken text,
	verwerkt                    boolean   default false
);

alter table public.protocolleren_gebeurtenissen
	owner to brp_gebeurtenissen_eigenaar;

create index protocolleren_gebeurtenissen_id_request_id
	on public.protocolleren_gebeurtenissen (request_id);
