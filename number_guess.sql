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
    best_game integer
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

INSERT INTO public.users VALUES (2, 'user_1770145290834', 2, 540);
INSERT INTO public.users VALUES (1, 'user_1770145290835', 5, 129);
INSERT INTO public.users VALUES (4, 'user_1770145456280', 2, 201);
INSERT INTO public.users VALUES (15, 'user_1770146365022', 2, 181);
INSERT INTO public.users VALUES (3, 'user_1770145456281', 5, 58);
INSERT INTO public.users VALUES (14, 'user_1770146365023', 5, 256);
INSERT INTO public.users VALUES (7, 'user_1770145909083', 2, 200);
INSERT INTO public.users VALUES (6, 'user_1770145909084', 5, 45);
INSERT INTO public.users VALUES (9, 'user_1770145987487', 2, 114);
INSERT INTO public.users VALUES (17, 'user_1770146632936', 2, 15);
INSERT INTO public.users VALUES (8, 'user_1770145987488', 5, 101);
INSERT INTO public.users VALUES (16, 'user_1770146632937', 5, 290);
INSERT INTO public.users VALUES (11, 'user_1770146127693', 2, 431);
INSERT INTO public.users VALUES (10, 'user_1770146127694', 5, 398);
INSERT INTO public.users VALUES (5, 'Kostas', 3, 8);
INSERT INTO public.users VALUES (19, 'user_1770146681308', 2, 488);
INSERT INTO public.users VALUES (13, 'user_1770146340732', 2, 191);
INSERT INTO public.users VALUES (18, 'user_1770146681309', 5, 379);
INSERT INTO public.users VALUES (12, 'user_1770146340733', 5, 205);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 19, true);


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

