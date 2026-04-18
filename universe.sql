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
-- Name: database_description; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.database_description (
    database_description_id integer NOT NULL,
    name character varying(20) NOT NULL,
    description text
);


ALTER TABLE public.database_description OWNER TO freecodecamp;

--
-- Name: database_description_desc_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.database_description_desc_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.database_description_desc_id_seq OWNER TO freecodecamp;

--
-- Name: database_description_desc_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.database_description_desc_id_seq OWNED BY public.database_description.database_description_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40),
    has_life boolean,
    distance_from_earth_ly numeric(12,1),
    age_in_millions_of_years integer NOT NULL,
    description text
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
    name character varying(40),
    has_life boolean,
    distance_from_earth_ly numeric(12,1),
    age_in_millions_of_years integer NOT NULL,
    planet_id integer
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
    name character varying(40),
    has_life boolean,
    distance_from_earth_ly numeric(12,1),
    age_in_millions_of_years integer NOT NULL,
    star_id integer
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
    name character varying(40),
    has_life boolean,
    distance_from_earth_ly numeric(12,1),
    age_in_millions_of_years integer NOT NULL,
    galaxy_id integer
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
-- Name: database_description database_description_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.database_description ALTER COLUMN database_description_id SET DEFAULT nextval('public.database_description_desc_id_seq'::regclass);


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
-- Data for Name: database_description; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.database_description VALUES (1, 'galaxy', 'Contains names and information about each galaxy');
INSERT INTO public.database_description VALUES (2, 'planet', 'Contains names and information about planets within galaxies');
INSERT INTO public.database_description VALUES (3, 'moon', 'Contains names and information about universal moons');
INSERT INTO public.database_description VALUES (4, 'star', 'Contains names and information about stars in the sky');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (2, 'Andromeda', false, 2537000.0, 10000, NULL);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', false, 2730000.0, 12000, NULL);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', false, 23000000.0, 400, NULL);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', false, 29000000.0, 13000, NULL);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', false, 53000000.0, 13000, NULL);
INSERT INTO public.galaxy VALUES (1, 'Milky Way', true, 0.0, 13600, 'This is where our dear Earth exists :)');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', false, 0.0, 4500, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', false, 0.0, 4500, 1);
INSERT INTO public.moon VALUES (19, 'Dione', false, 0.0, 4500, 1);
INSERT INTO public.moon VALUES (20, 'Tethys', false, 0.0, 4500, 1);
INSERT INTO public.moon VALUES (4, 'Europa', false, 0.0, 4500, 2);
INSERT INTO public.moon VALUES (5, 'Ganymede', false, 0.0, 4500, 2);
INSERT INTO public.moon VALUES (17, 'Nereid', false, 0.0, 4500, 2);
INSERT INTO public.moon VALUES (18, 'Charon', false, 0.0, 4500, 2);
INSERT INTO public.moon VALUES (7, 'Io', false, 0.0, 4500, 3);
INSERT INTO public.moon VALUES (8, 'Titan', false, 0.0, 4500, 3);
INSERT INTO public.moon VALUES (15, 'Miranda', false, 0.0, 4500, 3);
INSERT INTO public.moon VALUES (16, 'Triton', false, 0.0, 4500, 3);
INSERT INTO public.moon VALUES (10, 'Mimas', false, 0.0, 4500, 4);
INSERT INTO public.moon VALUES (11, 'Rhea', false, 0.0, 4500, 4);
INSERT INTO public.moon VALUES (13, 'Oberon', false, 0.0, 4500, 4);
INSERT INTO public.moon VALUES (14, 'Titania', false, 0.0, 4500, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', false, 0.0, 4500, 5);
INSERT INTO public.moon VALUES (6, 'Callisto', false, 0.0, 4500, 5);
INSERT INTO public.moon VALUES (9, 'Enceladus', false, 0.0, 4500, 5);
INSERT INTO public.moon VALUES (12, 'Iapetus', false, 0.0, 4500, 5);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', false, 0.0, 4500, 1);
INSERT INTO public.planet VALUES (2, 'Venus', false, 0.0, 4500, 1);
INSERT INTO public.planet VALUES (3, 'Earth', true, 0.0, 4540, 1);
INSERT INTO public.planet VALUES (4, 'Mars', false, 0.0, 4500, 2);
INSERT INTO public.planet VALUES (5, 'Jupiter', false, 0.0, 4500, 2);
INSERT INTO public.planet VALUES (6, 'Saturn', false, 0.0, 4500, 2);
INSERT INTO public.planet VALUES (7, 'Uranus', false, 0.0, 4500, 3);
INSERT INTO public.planet VALUES (8, 'Neptune', false, 0.0, 4500, 3);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', false, 600.0, 4000, 3);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri b', false, 4.2, 4500, 4);
INSERT INTO public.planet VALUES (11, 'Gliese 581g', false, 20.3, 7000, 4);
INSERT INTO public.planet VALUES (12, 'HD 209458 b', false, 159.0, 4000, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Vega', false, 25.0, 455, 1);
INSERT INTO public.star VALUES (2, 'Polaris', false, 433.0, 7000, 1);
INSERT INTO public.star VALUES (3, 'Altair', false, 16.7, 1000, 1);
INSERT INTO public.star VALUES (4, 'Aldebaran', false, 65.0, 6500, 2);
INSERT INTO public.star VALUES (5, 'Antares', false, 550.0, 12, 2);
INSERT INTO public.star VALUES (6, 'Spica', false, 250.0, 12, 2);


--
-- Name: database_description_desc_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.database_description_desc_id_seq', 4, true);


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
-- Name: database_description database_description_id_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.database_description
    ADD CONSTRAINT database_description_id_unique UNIQUE (database_description_id);


--
-- Name: database_description database_description_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.database_description
    ADD CONSTRAINT database_description_pkey PRIMARY KEY (database_description_id);


--
-- Name: galaxy galaxy_id_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_id_unique UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_id_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_id_unique UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_id_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_id_unique UNIQUE (planet_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_id_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_id_unique UNIQUE (star_id);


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

