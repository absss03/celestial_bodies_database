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

DROP DATABASE universe;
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
-- Name: black_hole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.black_hole (
    black_hole_id integer NOT NULL,
    name character varying(200),
    short_name character varying(50),
    size_in_millions_of_kilometers integer NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    has_life boolean NOT NULL
);


ALTER TABLE public.black_hole OWNER TO freecodecamp;

--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.black_hole_black_hole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.black_hole_black_hole_id_seq OWNER TO freecodecamp;

--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.black_hole_black_hole_id_seq OWNED BY public.black_hole.black_hole_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(200),
    short_name character varying(50),
    planets_inside integer NOT NULL,
    stars_inside integer NOT NULL,
    moons_inside integer NOT NULL,
    has_life boolean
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
    name character varying(200),
    short_name character varying(50),
    composition text,
    age_in_millions_of_years integer NOT NULL,
    has_life boolean NOT NULL,
    orbit integer,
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
    name character varying(200),
    short_name character varying(50),
    composition text,
    age_in_millions_of_years integer NOT NULL,
    has_life boolean NOT NULL,
    orbit integer,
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
    name character varying(200),
    short_name character varying(50),
    mass numeric(10,4) NOT NULL,
    composition text,
    age_in_millions_of_years integer,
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
-- Name: black_hole black_hole_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole ALTER COLUMN black_hole_id SET DEFAULT nextval('public.black_hole_black_hole_id_seq'::regclass);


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
-- Data for Name: black_hole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.black_hole VALUES (1, 'Sagitario A*', 'Sgr A*', 18, 13000, false);
INSERT INTO public.black_hole VALUES (2, 'M87*', 'M87', 38, 13000, false);
INSERT INTO public.black_hole VALUES (3, 'Cygnus X-1', 'Cyg X-1', 50, 5000, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Vía Láctea', 'MW', 1000000, 100000, 200000, true);
INSERT INTO public.galaxy VALUES (2, 'Andrómeda', 'M31', 2000000, 1000000, 400000, false);
INSERT INTO public.galaxy VALUES (3, 'Triángulo', 'M33', 500000, 40000, 100000, false);
INSERT INTO public.galaxy VALUES (4, 'Galaxia del Sombrero', 'M104', 800000, 80000, 150000, false);
INSERT INTO public.galaxy VALUES (5, 'Remolino', 'M51', 750000, 60000, 120000, false);
INSERT INTO public.galaxy VALUES (6, 'Gran Nube de Magallanes', 'LMC', 300000, 30000, 50000, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 'Moon', 'Roca, Regolito', 4530, false, 1, 1);
INSERT INTO public.moon VALUES (2, 'Fobos', 'Phobos', 'Roca, Carbono', 4500, false, 1, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Deimos', 'Roca, Hielo', 4500, false, 2, 2);
INSERT INTO public.moon VALUES (4, 'Ío', 'Io', 'Azufre, Roca volcánica', 4500, false, 1, 4);
INSERT INTO public.moon VALUES (5, 'Europa', 'Europa', 'Hielo, Océano subterráneo', 4500, false, 2, 4);
INSERT INTO public.moon VALUES (6, 'Ganímedes', 'Ganymede', 'Hielo, Roca', 4500, false, 3, 4);
INSERT INTO public.moon VALUES (7, 'Calisto', 'Callisto', 'Hielo, Roca', 4500, false, 4, 4);
INSERT INTO public.moon VALUES (8, 'Titán', 'Titan', 'Nitrilo, Metano', 4500, false, 1, 5);
INSERT INTO public.moon VALUES (9, 'Encélado', 'Enceladus', 'Hielo, Geisers', 4500, false, 2, 5);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Mimas', 'Hielo, Cráter Herschel', 4500, false, 3, 5);
INSERT INTO public.moon VALUES (11, 'Miranda', 'Miranda', 'Hielo, Caos geológico', 4500, false, 1, 7);
INSERT INTO public.moon VALUES (12, 'Ariel', 'Ariel', 'Hielo, Superficie lisa', 4500, false, 2, 7);
INSERT INTO public.moon VALUES (13, 'Umbriel', 'Umbriel', 'Hielo, Oscuro', 4500, false, 3, 7);
INSERT INTO public.moon VALUES (14, 'Titania', 'Titania', 'Hielo, Grandes cráteres', 4500, false, 4, 7);
INSERT INTO public.moon VALUES (15, 'Oberón', 'Oberon', 'Hielo, Valle gigante', 4500, false, 5, 7);
INSERT INTO public.moon VALUES (16, 'Tritón', 'Triton', 'Nitrilo, Retrogrado', 4500, false, 1, 8);
INSERT INTO public.moon VALUES (17, 'Nereida', 'Nereid', 'Hielo, Órbita excéntrica', 4500, false, 2, 8);
INSERT INTO public.moon VALUES (18, 'Proteo', 'Proteus', 'Hielo, Irregular', 4500, false, 3, 8);
INSERT INTO public.moon VALUES (19, 'Larisa', 'Larissa', 'Hielo, Pequeño', 4500, false, 4, 8);
INSERT INTO public.moon VALUES (20, 'Despina', 'Despina', 'Hielo, Anillo pastor', 4500, false, 5, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Tierra', 'Earth', 'Roca, Agua, Atmósfera', 4540, true, 1, 1);
INSERT INTO public.planet VALUES (2, 'Marte', 'Mars', 'Roca, Hierro', 4540, false, 4, 1);
INSERT INTO public.planet VALUES (3, 'Venus', 'Venus', 'Roca, Atmósfera densa', 4540, false, 2, 1);
INSERT INTO public.planet VALUES (4, 'Júpiter', 'Jupiter', 'Gas, Hidrógeno, Helio', 4540, false, 5, 1);
INSERT INTO public.planet VALUES (5, 'Saturno', 'Saturn', 'Gas, Hidrógeno, Helio, Anillos', 4540, false, 6, 1);
INSERT INTO public.planet VALUES (6, 'Mercurio', 'Mercury', 'Roca, Metales', 4540, false, 1, 1);
INSERT INTO public.planet VALUES (7, 'Urano', 'Uranus', 'Gas, Hielo', 4540, false, 7, 1);
INSERT INTO public.planet VALUES (8, 'Neptuno', 'Neptune', 'Gas, Hielo', 4540, false, 8, 1);
INSERT INTO public.planet VALUES (9, 'Kepler-186f', 'KOI-571.05', 'Roca, Posible agua', 4000, false, 1, 2);
INSERT INTO public.planet VALUES (10, 'Proxima b', 'Proxima Centauri b', 'Roca, Posible atmósfera', 4850, false, 1, 3);
INSERT INTO public.planet VALUES (11, 'Gliese 581g', 'Gliese 581g', 'Roca, Zona habitable', 8000, false, 1, 4);
INSERT INTO public.planet VALUES (12, 'HD 209458 b', 'Osiris', 'Gas, Júpiter caliente', 5000, false, 1, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 'Sun', 1.0000, 'Hidrógeno (73%), Helio (25%)', 4600, 1);
INSERT INTO public.star VALUES (2, 'Sirio', 'Sirius A', 2.0630, 'Hidrógeno, Helio', 200, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Betelgeuse', 11.6000, 'Hidrógeno, Helio, Carbono', 8000, 1);
INSERT INTO public.star VALUES (4, 'Rigel', 'Rigel', 21.0000, 'Hidrógeno, Helio', 8000, 2);
INSERT INTO public.star VALUES (5, 'Vega', 'Vega', 2.1350, 'Hidrógeno, Helio', 455, 1);
INSERT INTO public.star VALUES (6, 'Altair', 'Altair', 1.7900, 'Hidrógeno, Helio', 1200, 1);


--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.black_hole_black_hole_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: black_hole black_hole_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_name_key UNIQUE (name);


--
-- Name: black_hole black_hole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_pkey PRIMARY KEY (black_hole_id);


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

