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

--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: det_planets; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.det_planets (
    det_planets_id integer NOT NULL,
    det1 text,
    det2 text,
    name character varying(60) NOT NULL,
    det3 text NOT NULL,
    hab integer NOT NULL
);


ALTER TABLE public.det_planets OWNER TO freecodecamp;

--
-- Name: det_planets_det_planets_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.det_planets_det_planets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.det_planets_det_planets_id_seq OWNER TO freecodecamp;

--
-- Name: det_planets_det_planets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.det_planets_det_planets_id_seq OWNED BY public.det_planets.det_planets_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60) NOT NULL,
    n_nebulosas integer,
    extension integer,
    v_rotation_kmps numeric,
    colores text,
    oxigen boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(60),
    extension integer,
    masa integer,
    v_rotation_kmps numeric,
    colores text,
    oxigen boolean,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(60),
    masa integer,
    extension integer,
    v_rotation_kmps numeric,
    colores text,
    oxigen boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(60),
    extension integer,
    masa integer,
    v_rotation_kmps numeric,
    colores text,
    oxigen boolean,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: det_planets det_planets_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.det_planets ALTER COLUMN det_planets_id SET DEFAULT nextval('public.det_planets_det_planets_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: det_planets; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.det_planets VALUES (6, 'Habitable', 'con oxigeno', 'entorno', 'alta temperatura', 1);
INSERT INTO public.det_planets VALUES (7, 'No habitable', 'sin oxigeno', 'inospito', 'baja temperatura', 2);
INSERT INTO public.det_planets VALUES (8, 'por investigar', 'por investigar', 'estudiando', 'extremo baja temperatura', 5);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'galaxy123', 1233, 3112, 321, 'rojizo azulado', false);
INSERT INTO public.galaxy VALUES (2, 'galaxy21', 21233, 12112, 2321, 'azulado', false);
INSERT INTO public.galaxy VALUES (3, 'Galaxy54', 23123, 21233, 12321, 'amarillo', false);
INSERT INTO public.galaxy VALUES (4, 'galaxy31', 11233, 32112, 1321, 'azulado', false);
INSERT INTO public.galaxy VALUES (5, 'Galaxy44', 223123, 221233, 112321, 'amarillo', false);
INSERT INTO public.galaxy VALUES (6, 'Andromeda', 231233, 32123, 42122, 'verdoso', false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'phobos', 243, 412, 221, 'plateado', false, 1);
INSERT INTO public.moon VALUES (2, 'lion', 233, 312, 121, 'blanco', false, 2);
INSERT INTO public.moon VALUES (3, 'SE3', 331, 321, 423, 'blanco', false, 3);
INSERT INTO public.moon VALUES (4, 'moon2', 1133, 2212, 2221, 'azul', false, 3);
INSERT INTO public.moon VALUES (5, 'moon22', 331, 1321, 5423, 'cafe', false, 4);
INSERT INTO public.moon VALUES (6, 'moon232', 213, 321, 322, 'azul', true, 5);
INSERT INTO public.moon VALUES (7, 'moon3211', 3212, 22321, 2312, 'rojo', true, 6);
INSERT INTO public.moon VALUES (8, 'moonm1', 221, 2456, 5223, 'azul', true, 3);
INSERT INTO public.moon VALUES (9, 'moon52', 3123, 133, 2133, 'naranja', false, 8);
INSERT INTO public.moon VALUES (10, 'moon521', 462, 234, 123, 'cafe', true, 8);
INSERT INTO public.moon VALUES (11, 'moon221', 23112, 334, 332, 'blanco', false, 5);
INSERT INTO public.moon VALUES (12, 'moon2211', 4754, 332, 2321, 'plateado', true, 10);
INSERT INTO public.moon VALUES (13, 'moon56', 1133, 2212, 2221, 'azul', false, 3);
INSERT INTO public.moon VALUES (14, 'moon322', 331, 1321, 5423, 'cafe', false, 4);
INSERT INTO public.moon VALUES (15, 'moon1232', 213, 321, 322, 'azul', true, 5);
INSERT INTO public.moon VALUES (16, 'moon7211', 3212, 22321, 2312, 'rojo', true, 12);
INSERT INTO public.moon VALUES (17, 'moonm12', 221, 2456, 5223, 'azul', true, 11);
INSERT INTO public.moon VALUES (18, 'moon5256', 3123, 133, 2133, 'naranja', false, 7);
INSERT INTO public.moon VALUES (19, 'moon52113', 462, 234, 123, 'cafe', true, 10);
INSERT INTO public.moon VALUES (20, 'moon226', 3112, 334, 332, 'blanco', false, 5);
INSERT INTO public.moon VALUES (21, 'moon9211', 4754, 332, 2321, 'plateado', true, 10);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Marte', 112, 233, 321, 'rojizo', true, 1);
INSERT INTO public.planet VALUES (2, 'tierra', 212, 133, 221, 'azu', true, 2);
INSERT INTO public.planet VALUES (3, 'mercurio', 321, 331, 423, 'blanco', false, 3);
INSERT INTO public.planet VALUES (4, 'planet2', 2212, 1133, 2221, 'azul', false, 3);
INSERT INTO public.planet VALUES (5, 'planet23', 1321, 1331, 5423, 'cafe', false, 4);
INSERT INTO public.planet VALUES (6, 'planet213', 321, 213, 322, 'azul', true, 5);
INSERT INTO public.planet VALUES (7, 'planet3', 22321, 3212, 2312, 'rojo', true, 6);
INSERT INTO public.planet VALUES (8, 'planet4', 32456, 3221, 5223, 'azul', true, 3);
INSERT INTO public.planet VALUES (9, 'planet552', 2133, 23123, 2133, 'naranja', false, 4);
INSERT INTO public.planet VALUES (10, 'planet325', 2234, 6462, 2123, 'cafe', true, 6);
INSERT INTO public.planet VALUES (11, 'planet421', 6334, 23112, 6332, 'blanco', false, 5);
INSERT INTO public.planet VALUES (12, 'planet4221', 6332, 46754, 23321, 'plateado', true, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'galaxy123', 1233, 3112, 321, 'rojizo azulado', false, 1);
INSERT INTO public.star VALUES (3, 'star32', 231, 321, 223, 'amarillo', false, 3);
INSERT INTO public.star VALUES (4, 'star12', 1233, 3112, 2221, 'amarillo', false, 4);
INSERT INTO public.star VALUES (5, 'star33', 5231, 2321, 1223, 'blanco', false, 5);
INSERT INTO public.star VALUES (6, 'star231', 3212, 3213, 1233, 'verde', false, 5);
INSERT INTO public.star VALUES (2, 'star52', 233, 112, 221, 'rojizo', false, 2);


--
-- Name: det_planets_det_planets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.det_planets_det_planets_id_seq', 8, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: det_planets det_planets_hab_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.det_planets
    ADD CONSTRAINT det_planets_hab_key UNIQUE (hab);


--
-- Name: det_planets det_planets_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.det_planets
    ADD CONSTRAINT det_planets_name_key UNIQUE (name);


--
-- Name: det_planets det_planets_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.det_planets
    ADD CONSTRAINT det_planets_name_key1 UNIQUE (name);


--
-- Name: det_planets det_planets_name_key2; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.det_planets
    ADD CONSTRAINT det_planets_name_key2 UNIQUE (name);


--
-- Name: det_planets det_planets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.det_planets
    ADD CONSTRAINT det_planets_pkey PRIMARY KEY (det_planets_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

