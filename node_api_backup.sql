--
-- PostgreSQL database dump
--

\restrict uG1m6f1r0HnOwDltnRtZYXhG0nhx46Iew6nxjjCpiaeQwghZmIRo6YbsgLd9CO8

-- Dumped from database version 16.14
-- Dumped by pg_dump version 16.14

-- Started on 2026-06-07 17:56:01

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- TOC entry 216 (class 1259 OID 16480)
-- Name: posts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.posts (
    id integer NOT NULL,
    title character varying(100),
    anons text,
    full_text text
);


ALTER TABLE public.posts OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 16479)
-- Name: posts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.posts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.posts_id_seq OWNER TO postgres;

--
-- TOC entry 4785 (class 0 OID 0)
-- Dependencies: 215
-- Name: posts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.posts_id_seq OWNED BY public.posts.id;


--
-- TOC entry 4634 (class 2604 OID 16483)
-- Name: posts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts ALTER COLUMN id SET DEFAULT nextval('public.posts_id_seq'::regclass);


--
-- TOC entry 4636 (class 2606 OID 16487)
-- Name: posts posts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_pkey PRIMARY KEY (id);


-- Completed on 2026-06-07 17:56:01

--
-- PostgreSQL database dump complete
--

\unrestrict uG1m6f1r0HnOwDltnRtZYXhG0nhx46Iew6nxjjCpiaeQwghZmIRo6YbsgLd9CO8

