CREATE TABLE public.protocollering_gebeurtenissen
(
	request_id                  character varying(36)                     NOT NULL,
	request_datum               timestamp without time zone DEFAULT now() NOT NULL,
	afnemer_code                integer                                   NOT NULL,
	pl_id                       bigint                                    NOT NULL,
	request_zoek_rubrieken      text,
	request_gevraagde_rubrieken text,
	verwerkt                    boolean                     			  DEFAULT false
) PARTITION BY RANGE (request_datum);

CREATE TABLE public.protocollering_gebeurtenissen_default PARTITION OF public.protocollering_gebeurtenissen DEFAULT;

ALTER TABLE public.protocollering_gebeurtenissen
	OWNER TO brp_gebeurtenissen_eigenaar;


CREATE SCHEMA tbl_partitions;


ALTER SCHEMA tbl_partitions OWNER TO brp_gebeurtenissen_eigenaar;
