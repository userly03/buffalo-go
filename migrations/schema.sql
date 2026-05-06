--
-- PostgreSQL database dump
--

\restrict Lv26nKs2hVdwtUCmbHTvkZtU7hC8uDDYH2lfmK5nBwuPXppTHSL9fW6avII0Cnb

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: alertas; Type: TABLE; Schema: public; Owner: casper
--

CREATE TABLE public.alertas (
    id uuid NOT NULL,
    embarcacion_id character varying(255) NOT NULL,
    tipo character varying(255) NOT NULL,
    descripcion character varying(255) NOT NULL,
    fecha character varying(255) NOT NULL,
    estado character varying(255) NOT NULL,
    prioridad character varying(255) NOT NULL,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.alertas OWNER TO casper;

--
-- Name: embarcacions; Type: TABLE; Schema: public; Owner: casper
--

CREATE TABLE public.embarcacions (
    id uuid NOT NULL,
    nombre character varying(255) NOT NULL,
    tipo character varying(255) NOT NULL,
    bandera character varying(255) NOT NULL,
    estado character varying(255) NOT NULL,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.embarcacions OWNER TO casper;

--
-- Name: incidentes; Type: TABLE; Schema: public; Owner: casper
--

CREATE TABLE public.incidentes (
    id uuid NOT NULL,
    embarcacion_id character varying(255) NOT NULL,
    tipo_incidente character varying(255) NOT NULL,
    descripcion character varying(255) NOT NULL,
    fecha_inicio character varying(255) NOT NULL,
    fecha_fin character varying(255) NOT NULL,
    estado character varying(255) NOT NULL,
    personas_rescatadas character varying(255) NOT NULL,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.incidentes OWNER TO casper;

--
-- Name: schema_migration; Type: TABLE; Schema: public; Owner: casper
--

CREATE TABLE public.schema_migration (
    version character varying(14) NOT NULL
);


ALTER TABLE public.schema_migration OWNER TO casper;

--
-- Name: alertas alertas_pkey; Type: CONSTRAINT; Schema: public; Owner: casper
--

ALTER TABLE ONLY public.alertas
    ADD CONSTRAINT alertas_pkey PRIMARY KEY (id);


--
-- Name: embarcacions embarcacions_pkey; Type: CONSTRAINT; Schema: public; Owner: casper
--

ALTER TABLE ONLY public.embarcacions
    ADD CONSTRAINT embarcacions_pkey PRIMARY KEY (id);


--
-- Name: incidentes incidentes_pkey; Type: CONSTRAINT; Schema: public; Owner: casper
--

ALTER TABLE ONLY public.incidentes
    ADD CONSTRAINT incidentes_pkey PRIMARY KEY (id);


--
-- Name: schema_migration schema_migration_pkey; Type: CONSTRAINT; Schema: public; Owner: casper
--

ALTER TABLE ONLY public.schema_migration
    ADD CONSTRAINT schema_migration_pkey PRIMARY KEY (version);


--
-- Name: schema_migration_version_idx; Type: INDEX; Schema: public; Owner: casper
--

CREATE UNIQUE INDEX schema_migration_version_idx ON public.schema_migration USING btree (version);


--
-- PostgreSQL database dump complete
--

\unrestrict Lv26nKs2hVdwtUCmbHTvkZtU7hC8uDDYH2lfmK5nBwuPXppTHSL9fW6avII0Cnb

