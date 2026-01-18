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
-- Name: discovery; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.discovery (
    discovery_id integer NOT NULL,
    galaxy_id integer NOT NULL,
    star_id integer NOT NULL,
    planet_id integer,
    moon_id integer,
    discovered_year integer,
    discovered_by character varying(100),
    name character varying(100) NOT NULL
);


ALTER TABLE public.discovery OWNER TO freecodecamp;

--
-- Name: discovery_discovery_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.discovery_discovery_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.discovery_discovery_id_seq OWNER TO freecodecamp;

--
-- Name: discovery_discovery_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.discovery_discovery_id_seq OWNED BY public.discovery.discovery_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    galaxy_types character varying(50),
    distance_from_earth numeric,
    number_of_stars bigint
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
    name character varying(50) NOT NULL,
    planet_id integer NOT NULL,
    is_spherical boolean,
    distance_from_planet integer,
    discovery_date date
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
    name character varying(50) NOT NULL,
    has_life boolean,
    is_spherical boolean,
    star_id integer NOT NULL,
    mass numeric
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
    name character varying(50) NOT NULL,
    age_in_millions_of_years integer,
    galaxy_id integer NOT NULL,
    is_spherical boolean,
    type character varying(50)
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
-- Name: discovery discovery_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery ALTER COLUMN discovery_id SET DEFAULT nextval('public.discovery_discovery_id_seq'::regclass);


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
-- Data for Name: discovery; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.discovery VALUES (101, 1, 13, 27, 21, 1659, 'Galileo Galilei', 'Moon discovery');
INSERT INTO public.discovery VALUES (102, 1, 13, 28, 22, 1877, 'Asaph Hall', 'Phobos discovery');
INSERT INTO public.discovery VALUES (103, 1, 13, 28, 23, 1877, 'Asaph Hall', 'Deimos discovery');
INSERT INTO public.discovery VALUES (104, 1, 13, 29, 24, 1610, 'Galileo Galilei', 'Io discovery');
INSERT INTO public.discovery VALUES (105, 1, 13, 29, 25, 1610, 'Galileo Galilei', 'Europa discovery');
INSERT INTO public.discovery VALUES (106, 1, 13, 29, 26, 1610, 'Galileo Galilei', 'Ganymede discovery');
INSERT INTO public.discovery VALUES (107, 1, 13, 29, 27, 1610, 'Galileo Galilei', 'Callisto discovery');
INSERT INTO public.discovery VALUES (108, 1, 13, 30, 28, 1655, 'Huygens', 'Titan discovery');
INSERT INTO public.discovery VALUES (109, 1, 13, 30, 29, 1789, 'William Herschel', 'Enceladus discovery');
INSERT INTO public.discovery VALUES (110, 1, 13, 30, 30, 1789, 'William Herschel', 'Mimas discovery');
INSERT INTO public.discovery VALUES (111, 1, 13, 30, 31, 1789, 'William Herschel', 'Tethys discovery');
INSERT INTO public.discovery VALUES (112, 1, 13, 30, 32, 1789, 'William Herschel', 'Dione discovery');
INSERT INTO public.discovery VALUES (113, 1, 13, 30, 33, 1789, 'William Herschel', 'Rhea discovery');
INSERT INTO public.discovery VALUES (114, 1, 13, 30, 34, 1789, 'William Herschel', 'Iapetus discovery');
INSERT INTO public.discovery VALUES (115, 1, 17, 34, 35, 1948, 'Gerard Kuiper', 'Miranda discovery');
INSERT INTO public.discovery VALUES (116, 1, 17, 34, 36, 1948, 'Gerard Kuiper', 'Ariel discovery');
INSERT INTO public.discovery VALUES (117, 1, 17, 34, 37, 1948, 'Gerard Kuiper', 'Umbriel discovery');
INSERT INTO public.discovery VALUES (118, 1, 17, 34, 38, 1948, 'Gerard Kuiper', 'Titania discovery');
INSERT INTO public.discovery VALUES (119, 1, 17, 34, 39, 1948, 'Gerard Kuiper', 'Oberon discovery');
INSERT INTO public.discovery VALUES (120, 1, 18, 36, 40, 1846, 'William Lassell', 'Triton discovery');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 'Spiral', 0, 250000000000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest spiral galaxy', 'Spiral', 2537000, 1000000000000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy', 'Spiral', 3000000, 40000000000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Interacting galaxy', 'Spiral', 23000000, 100000000000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Bright central bulge', 'Elliptical', 29000000, 80000000000);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 'Ring-shaped galaxy', 'Ring', 500000000, 1000000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'Moon', 27, true, 384400, '1659-01-01');
INSERT INTO public.moon VALUES (22, 'Phobos', 28, false, 9376, '1877-08-18');
INSERT INTO public.moon VALUES (23, 'Deimos', 28, false, 23460, '1877-08-18');
INSERT INTO public.moon VALUES (24, 'Io', 29, true, 421700, '1610-01-07');
INSERT INTO public.moon VALUES (25, 'Europa', 29, true, 670900, '1610-01-07');
INSERT INTO public.moon VALUES (26, 'Ganymede', 29, true, 1070400, '1610-01-07');
INSERT INTO public.moon VALUES (27, 'Callisto', 29, true, 1882700, '1610-01-07');
INSERT INTO public.moon VALUES (28, 'Titan', 30, true, 1221870, '1655-03-25');
INSERT INTO public.moon VALUES (29, 'Enceladus', 30, true, 238000, '1789-08-28');
INSERT INTO public.moon VALUES (30, 'Mimas', 30, true, 185520, '1789-08-28');
INSERT INTO public.moon VALUES (31, 'Tethys', 30, true, 294660, '1789-08-28');
INSERT INTO public.moon VALUES (32, 'Dione', 30, true, 377400, '1789-08-28');
INSERT INTO public.moon VALUES (33, 'Rhea', 30, true, 527040, '1789-08-28');
INSERT INTO public.moon VALUES (34, 'Iapetus', 30, true, 3561300, '1789-08-28');
INSERT INTO public.moon VALUES (35, 'Miranda', 34, true, 129390, '1948-09-01');
INSERT INTO public.moon VALUES (36, 'Ariel', 34, true, 191020, '1948-09-01');
INSERT INTO public.moon VALUES (37, 'Umbriel', 34, true, 266000, '1948-09-01');
INSERT INTO public.moon VALUES (38, 'Titania', 34, true, 436300, '1948-09-01');
INSERT INTO public.moon VALUES (39, 'Oberon', 34, true, 583500, '1948-09-01');
INSERT INTO public.moon VALUES (40, 'Triton', 36, true, 354800, '1846-10-10');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (25, 'Mercury', false, true, 13, 0.330);
INSERT INTO public.planet VALUES (26, 'Venus', false, true, 13, 4.87);
INSERT INTO public.planet VALUES (27, 'Earth', true, true, 13, 5.97);
INSERT INTO public.planet VALUES (28, 'Mars', false, true, 13, 0.642);
INSERT INTO public.planet VALUES (29, 'Jupiter', false, true, 13, 1898);
INSERT INTO public.planet VALUES (30, 'Saturn', false, true, 13, 568);
INSERT INTO public.planet VALUES (31, 'Uranus', false, true, 14, 86.8);
INSERT INTO public.planet VALUES (32, 'Neptune', false, true, 14, 102);
INSERT INTO public.planet VALUES (33, 'Proxima b', false, true, 16, 1.27);
INSERT INTO public.planet VALUES (34, 'Kepler-22b', false, true, 17, 36);
INSERT INTO public.planet VALUES (35, 'Gliese 581c', false, true, 17, 5.5);
INSERT INTO public.planet VALUES (36, 'HD 209458 b', false, true, 18, 220);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (13, 'Sun', 4600, 1, true, 'G-type');
INSERT INTO public.star VALUES (14, 'Alpha Centauri A', 5000, 1, true, 'G-type');
INSERT INTO public.star VALUES (15, 'Alpha Centauri B', 5000, 1, true, 'K-type');
INSERT INTO public.star VALUES (16, 'Proxima Centauri', 4500, 1, true, 'M-type');
INSERT INTO public.star VALUES (17, 'Kepler-452', 6000, 2, true, 'G-type');
INSERT INTO public.star VALUES (18, 'Betelgeuse', 10000, 3, true, 'M-type');


--
-- Name: discovery_discovery_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.discovery_discovery_id_seq', 120, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 40, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 36, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 18, true);


--
-- Name: discovery discovery_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery
    ADD CONSTRAINT discovery_name_key UNIQUE (name);


--
-- Name: discovery discovery_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery
    ADD CONSTRAINT discovery_pkey PRIMARY KEY (discovery_id);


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
-- Name: discovery discovery_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery
    ADD CONSTRAINT discovery_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: discovery discovery_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery
    ADD CONSTRAINT discovery_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: discovery discovery_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery
    ADD CONSTRAINT discovery_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: discovery discovery_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery
    ADD CONSTRAINT discovery_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

