--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer DEFAULT 0
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (2, 'user_1761765561385', 2, 289);
INSERT INTO public.users VALUES (30, 'user_1761768155909', 2, 274);
INSERT INTO public.users VALUES (1, 'user_1761765561386', 5, 244);
INSERT INTO public.users VALUES (29, 'user_1761768155910', 5, 50);
INSERT INTO public.users VALUES (4, 'user_1761765573549', 2, 483);
INSERT INTO public.users VALUES (3, 'user_1761765573550', 5, 499);
INSERT INTO public.users VALUES (32, 'user_1761768233528', 2, 813);
INSERT INTO public.users VALUES (6, 'user_1761765663030', 2, 127);
INSERT INTO public.users VALUES (31, 'user_1761768233529', 5, 256);
INSERT INTO public.users VALUES (5, 'user_1761765663031', 5, 120);
INSERT INTO public.users VALUES (34, 'user_1761768242568', 2, 178);
INSERT INTO public.users VALUES (8, 'user_1761765826288', 2, 574);
INSERT INTO public.users VALUES (7, 'user_1761765826289', 5, 97);
INSERT INTO public.users VALUES (33, 'user_1761768242569', 5, 75);
INSERT INTO public.users VALUES (9, 'Leo', 2, 10);
INSERT INTO public.users VALUES (11, 'user_1761765992413', 2, 484);
INSERT INTO public.users VALUES (10, 'user_1761765992414', 5, 32);
INSERT INTO public.users VALUES (36, 'user_1761768926730', 2, 176);
INSERT INTO public.users VALUES (13, 'user_1761766844717', 2, 526);
INSERT INTO public.users VALUES (12, 'user_1761766844718', 5, 42);
INSERT INTO public.users VALUES (35, 'user_1761768926731', 5, 7);
INSERT INTO public.users VALUES (15, 'user_1761766856410', 2, 790);
INSERT INTO public.users VALUES (14, 'user_1761766856411', 5, 33);
INSERT INTO public.users VALUES (17, 'user_1761766864696', 2, 459);
INSERT INTO public.users VALUES (38, 'user_1761768950459', 2, 240);
INSERT INTO public.users VALUES (16, 'user_1761766864697', 5, 326);
INSERT INTO public.users VALUES (18, 'testuser', 2, 5);
INSERT INTO public.users VALUES (20, 'user_1761767008970', 2, 67);
INSERT INTO public.users VALUES (37, 'user_1761768950460', 5, 62);
INSERT INTO public.users VALUES (19, 'user_1761767008971', 5, 281);
INSERT INTO public.users VALUES (22, 'user_1761767017665', 2, 36);
INSERT INTO public.users VALUES (21, 'user_1761767017666', 5, 118);
INSERT INTO public.users VALUES (24, 'user_1761767240851', 2, 171);
INSERT INTO public.users VALUES (40, 'user_1761769078586', 2, 779);
INSERT INTO public.users VALUES (23, 'user_1761767240852', 5, 151);
INSERT INTO public.users VALUES (26, 'user_1761767967490', 2, 344);
INSERT INTO public.users VALUES (39, 'user_1761769078587', 5, 157);
INSERT INTO public.users VALUES (25, 'user_1761767967491', 5, 181);
INSERT INTO public.users VALUES (28, 'user_1761768055168', 2, 61);
INSERT INTO public.users VALUES (27, 'user_1761768055169', 5, 37);
INSERT INTO public.users VALUES (42, 'user_1761769100411', 2, 112);
INSERT INTO public.users VALUES (41, 'user_1761769100412', 5, 348);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 42, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

