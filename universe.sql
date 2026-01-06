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
-- Name: blackhole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.blackhole (
    blackhole_id integer NOT NULL,
    name character varying(40),
    age_million_years integer,
    solar_mass numeric,
    description text,
    habitable boolean,
    planet_types character varying(60) NOT NULL
);


ALTER TABLE public.blackhole OWNER TO freecodecamp;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40),
    age_million_years integer,
    solar_mass numeric,
    description text,
    habitable boolean,
    planet_types character varying(60) NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(40),
    age_million_years integer,
    solar_mass numeric,
    description text,
    habitable boolean,
    planet_types character varying(60) NOT NULL,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(40),
    age_million_years integer,
    solar_mass numeric,
    description text,
    habitable boolean,
    planet_types character varying(60) NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(40),
    age_million_years integer,
    solar_mass numeric,
    description text,
    habitable boolean,
    planet_types character varying(60) NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: blackhole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.blackhole VALUES (1, 'Sagittarius A*', 13000, 4000000.0, 'Center of Milky Way', false, 'BH1');
INSERT INTO public.blackhole VALUES (2, 'M87*', 13000, 6500000000.0, 'First imaged black hole', false, 'BH2');
INSERT INTO public.blackhole VALUES (3, 'Cygnus X-1', 5000, 21.0, 'High-mass X-ray binary', false, 'BH3');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13000, 1.5, 'Our home galaxy', true, 'Type G1');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 1.2, 'Nearest spiral galaxy', false, 'Type A1');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000, 0.5, 'Third largest in local group', false, 'Type T1');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 13000, 0.8, 'Unusual bright nucleus', false, 'Type S1');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 6000, 1.1, 'Interacting grand-design', false, 'Type W1');
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 13000, 1.0, 'Known for its dust lane', false, 'Type C1');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon 1', 4500, 0.1, 'Desc', false, 'M-Type 1', 1);
INSERT INTO public.moon VALUES (2, 'Moon 2', 4000, 0.1, 'Desc', false, 'M-Type 2', 2);
INSERT INTO public.moon VALUES (3, 'Moon 3', 4000, 0.1, 'Desc', false, 'M-Type 3', 2);
INSERT INTO public.moon VALUES (4, 'Moon 4', 4500, 0.1, 'Desc', false, 'M-Type 4', 3);
INSERT INTO public.moon VALUES (5, 'Moon 5', 4500, 0.1, 'Desc', false, 'M-Type 5', 3);
INSERT INTO public.moon VALUES (6, 'Moon 6', 4500, 0.1, 'Desc', false, 'M-Type 6', 3);
INSERT INTO public.moon VALUES (7, 'Moon 7', 4500, 0.1, 'Desc', false, 'M-Type 7', 3);
INSERT INTO public.moon VALUES (8, 'Moon 8', 4000, 0.1, 'Desc', false, 'M-Type 8', 4);
INSERT INTO public.moon VALUES (9, 'Moon 9', 4000, 0.1, 'Desc', false, 'M-Type 9', 4);
INSERT INTO public.moon VALUES (10, 'Moon 10', 4000, 0.1, 'Desc', false, 'M-Type 10', 4);
INSERT INTO public.moon VALUES (11, 'Moon 11', 100, 0.1, 'Desc', false, 'M-Type 11', 5);
INSERT INTO public.moon VALUES (12, 'Moon 12', 100, 0.1, 'Desc', false, 'M-Type 12', 6);
INSERT INTO public.moon VALUES (13, 'Moon 13', 100, 0.1, 'Desc', false, 'M-Type 13', 7);
INSERT INTO public.moon VALUES (14, 'Moon 14', 100, 0.1, 'Desc', false, 'M-Type 14', 8);
INSERT INTO public.moon VALUES (15, 'Moon 15', 100, 0.1, 'Desc', false, 'M-Type 15', 9);
INSERT INTO public.moon VALUES (16, 'Moon 16', 100, 0.1, 'Desc', false, 'M-Type 16', 10);
INSERT INTO public.moon VALUES (17, 'Moon 17', 100, 0.1, 'Desc', false, 'M-Type 17', 11);
INSERT INTO public.moon VALUES (18, 'Moon 18', 100, 0.1, 'Desc', false, 'M-Type 18', 12);
INSERT INTO public.moon VALUES (19, 'Moon 19', 100, 0.1, 'Desc', false, 'M-Type 19', 1);
INSERT INTO public.moon VALUES (20, 'Moon 20', 100, 0.1, 'Desc', false, 'M-Type 20', 2);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 4500, 0.000003, 'Life exists here', true, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (2, 'Mars', 4600, 0.0000003, 'The red planet', false, 'Desert', 1);
INSERT INTO public.planet VALUES (3, 'Jupiter', 4600, 0.0009, 'Gas giant', false, 'Gas', 1);
INSERT INTO public.planet VALUES (4, 'Saturn', 4600, 0.0002, 'Rings system', false, 'Ringed', 1);
INSERT INTO public.planet VALUES (5, 'Venus', 4500, 0.000002, 'Hottest planet', false, 'Volcanic', 1);
INSERT INTO public.planet VALUES (6, 'Mercury', 4500, 0.0000001, 'Smallest planet', false, 'Rocky', 1);
INSERT INTO public.planet VALUES (7, 'Planet B1', 1000, 0.0005, 'Unknown type', false, 'Ice 1', 2);
INSERT INTO public.planet VALUES (8, 'Planet B2', 1000, 0.0006, 'Frozen world', false, 'Ice 2', 2);
INSERT INTO public.planet VALUES (9, 'Planet C1', 2000, 0.0007, 'High gravity', false, 'Heavy 1', 3);
INSERT INTO public.planet VALUES (10, 'Planet C2', 2000, 0.0008, 'Rocky world', false, 'Heavy 2', 3);
INSERT INTO public.planet VALUES (11, 'Planet D1', 3000, 0.0009, 'Gas world', false, 'Gas A', 4);
INSERT INTO public.planet VALUES (12, 'Planet D2', 3000, 0.001, 'Gas world large', false, 'Gas B', 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, 1.0, 'Yellow dwarf', true, 'Yellow Star', 1);
INSERT INTO public.star VALUES (2, 'Sirius', 200, 2.0, 'Brightest star', false, 'White Star', 1);
INSERT INTO public.star VALUES (3, 'Alpha Centauri', 5000, 1.1, 'Closest star system', false, 'Triple Star', 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 10, 11.0, 'Red supergiant', false, 'Red Star', 2);
INSERT INTO public.star VALUES (5, 'Rigel', 8, 21.0, 'Blue supergiant', false, 'Blue Star', 2);
INSERT INTO public.star VALUES (6, 'Vega', 450, 2.1, 'Luminous star', false, 'Vega Type', 3);


--
-- Name: blackhole blackhole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_pkey PRIMARY KEY (blackhole_id);


--
-- Name: blackhole blackhole_planet_types_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_planet_types_key UNIQUE (planet_types);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy galaxy_planet_types_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_planet_types_key UNIQUE (planet_types);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: moon moon_planet_types_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_types_key UNIQUE (planet_types);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_types_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_types_key UNIQUE (planet_types);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_planet_types_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_planet_types_key UNIQUE (planet_types);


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

