--
-- PostgreSQL database dump
--

\restrict d6kihkWQ5lctNW5hbC3cBxCQ9cYbvSyjs6Xhh2pE5JzGhACCDeszuVchaYJ3JVA

-- Dumped from database version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)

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
-- Name: dim_customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dim_customer (
    customer_sk integer NOT NULL,
    customer_id character varying(50) NOT NULL,
    customer_name character varying(255) NOT NULL,
    segment_name character varying(100) NOT NULL
);


ALTER TABLE public.dim_customer OWNER TO postgres;

--
-- Name: dim_customer_customer_sk_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_customer_customer_sk_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_customer_customer_sk_seq OWNER TO postgres;

--
-- Name: dim_customer_customer_sk_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_customer_customer_sk_seq OWNED BY public.dim_customer.customer_sk;


--
-- Name: dim_date; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dim_date (
    date_sk integer NOT NULL,
    full_date date NOT NULL,
    year integer NOT NULL,
    quarter integer NOT NULL,
    month integer NOT NULL,
    day integer NOT NULL
);


ALTER TABLE public.dim_date OWNER TO postgres;

--
-- Name: dim_date_date_sk_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_date_date_sk_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_date_date_sk_seq OWNER TO postgres;

--
-- Name: dim_date_date_sk_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_date_date_sk_seq OWNED BY public.dim_date.date_sk;


--
-- Name: dim_location; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dim_location (
    location_sk integer NOT NULL,
    city_name character varying(100) NOT NULL,
    state_name character varying(100) NOT NULL,
    region_name character varying(100) NOT NULL,
    country_name character varying(100) NOT NULL
);


ALTER TABLE public.dim_location OWNER TO postgres;

--
-- Name: dim_location_location_sk_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_location_location_sk_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_location_location_sk_seq OWNER TO postgres;

--
-- Name: dim_location_location_sk_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_location_location_sk_seq OWNED BY public.dim_location.location_sk;


--
-- Name: dim_product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dim_product (
    product_sk integer NOT NULL,
    product_id character varying(50) NOT NULL,
    product_name character varying(255) NOT NULL,
    sub_category_name character varying(100) NOT NULL,
    category_name character varying(100) NOT NULL
);


ALTER TABLE public.dim_product OWNER TO postgres;

--
-- Name: dim_product_product_sk_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_product_product_sk_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_product_product_sk_seq OWNER TO postgres;

--
-- Name: dim_product_product_sk_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_product_product_sk_seq OWNED BY public.dim_product.product_sk;


--
-- Name: dim_ship_mode; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dim_ship_mode (
    ship_mode_sk integer NOT NULL,
    ship_mode_name character varying(50) NOT NULL
);


ALTER TABLE public.dim_ship_mode OWNER TO postgres;

--
-- Name: dim_ship_mode_ship_mode_sk_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_ship_mode_ship_mode_sk_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_ship_mode_ship_mode_sk_seq OWNER TO postgres;

--
-- Name: dim_ship_mode_ship_mode_sk_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_ship_mode_ship_mode_sk_seq OWNED BY public.dim_ship_mode.ship_mode_sk;


--
-- Name: fact_sales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fact_sales (
    sales_fact_sk integer NOT NULL,
    order_id character varying(50) NOT NULL,
    order_date_fk integer NOT NULL,
    ship_date_fk integer NOT NULL,
    customer_fk integer NOT NULL,
    location_fk integer NOT NULL,
    product_fk integer NOT NULL,
    ship_mode_fk integer NOT NULL,
    sales numeric(10,2) NOT NULL,
    quantity integer NOT NULL,
    profit numeric(10,2) NOT NULL,
    CONSTRAINT fact_sales_quantity_check CHECK ((quantity > 0)),
    CONSTRAINT fact_sales_sales_check CHECK ((sales >= (0)::numeric))
);


ALTER TABLE public.fact_sales OWNER TO postgres;

--
-- Name: fact_sales_sales_fact_sk_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fact_sales_sales_fact_sk_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fact_sales_sales_fact_sk_seq OWNER TO postgres;

--
-- Name: fact_sales_sales_fact_sk_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fact_sales_sales_fact_sk_seq OWNED BY public.fact_sales.sales_fact_sk;


--
-- Name: superstore_raw; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.superstore_raw (
    order_id character varying(50),
    order_date date,
    ship_date date,
    ship_mode character varying(50),
    customer_id character varying(50),
    customer_name character varying(255),
    segment character varying(100),
    country character varying(100),
    city character varying(100),
    state character varying(100),
    postal_code character varying(20),
    region character varying(100),
    product_id character varying(50),
    category character varying(100),
    sub_category character varying(100),
    product_name character varying(255),
    sales numeric(10,2),
    quantity integer,
    discount numeric(10,2),
    profit numeric(10,2)
);


ALTER TABLE public.superstore_raw OWNER TO postgres;

--
-- Name: dim_customer customer_sk; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_customer ALTER COLUMN customer_sk SET DEFAULT nextval('public.dim_customer_customer_sk_seq'::regclass);


--
-- Name: dim_date date_sk; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_date ALTER COLUMN date_sk SET DEFAULT nextval('public.dim_date_date_sk_seq'::regclass);


--
-- Name: dim_location location_sk; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_location ALTER COLUMN location_sk SET DEFAULT nextval('public.dim_location_location_sk_seq'::regclass);


--
-- Name: dim_product product_sk; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_product ALTER COLUMN product_sk SET DEFAULT nextval('public.dim_product_product_sk_seq'::regclass);


--
-- Name: dim_ship_mode ship_mode_sk; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_ship_mode ALTER COLUMN ship_mode_sk SET DEFAULT nextval('public.dim_ship_mode_ship_mode_sk_seq'::regclass);


--
-- Name: fact_sales sales_fact_sk; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales ALTER COLUMN sales_fact_sk SET DEFAULT nextval('public.fact_sales_sales_fact_sk_seq'::regclass);


--
-- Data for Name: dim_customer; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: dim_date; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: dim_location; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: dim_product; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: dim_ship_mode; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: fact_sales; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: superstore_raw; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Name: dim_customer_customer_sk_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_customer_customer_sk_seq', 1, false);


--
-- Name: dim_date_date_sk_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_date_date_sk_seq', 1, false);


--
-- Name: dim_location_location_sk_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_location_location_sk_seq', 1, false);


--
-- Name: dim_product_product_sk_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_product_product_sk_seq', 1, false);


--
-- Name: dim_ship_mode_ship_mode_sk_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_ship_mode_ship_mode_sk_seq', 1, false);


--
-- Name: fact_sales_sales_fact_sk_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fact_sales_sales_fact_sk_seq', 1, false);


--
-- Name: dim_customer dim_customer_customer_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_customer
    ADD CONSTRAINT dim_customer_customer_id_key UNIQUE (customer_id);


--
-- Name: dim_customer dim_customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_customer
    ADD CONSTRAINT dim_customer_pkey PRIMARY KEY (customer_sk);


--
-- Name: dim_date dim_date_full_date_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_date
    ADD CONSTRAINT dim_date_full_date_key UNIQUE (full_date);


--
-- Name: dim_date dim_date_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_date
    ADD CONSTRAINT dim_date_pkey PRIMARY KEY (date_sk);


--
-- Name: dim_location dim_location_city_name_state_name_country_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_location
    ADD CONSTRAINT dim_location_city_name_state_name_country_name_key UNIQUE (city_name, state_name, country_name);


--
-- Name: dim_location dim_location_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_location
    ADD CONSTRAINT dim_location_pkey PRIMARY KEY (location_sk);


--
-- Name: dim_product dim_product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_product
    ADD CONSTRAINT dim_product_pkey PRIMARY KEY (product_sk);


--
-- Name: dim_product dim_product_product_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_product
    ADD CONSTRAINT dim_product_product_id_key UNIQUE (product_id);


--
-- Name: dim_ship_mode dim_ship_mode_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_ship_mode
    ADD CONSTRAINT dim_ship_mode_pkey PRIMARY KEY (ship_mode_sk);


--
-- Name: dim_ship_mode dim_ship_mode_ship_mode_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_ship_mode
    ADD CONSTRAINT dim_ship_mode_ship_mode_name_key UNIQUE (ship_mode_name);


--
-- Name: fact_sales fact_sales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_pkey PRIMARY KEY (sales_fact_sk);


--
-- Name: fact_sales fact_sales_customer_fk_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_customer_fk_fkey FOREIGN KEY (customer_fk) REFERENCES public.dim_customer(customer_sk);


--
-- Name: fact_sales fact_sales_location_fk_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_location_fk_fkey FOREIGN KEY (location_fk) REFERENCES public.dim_location(location_sk);


--
-- Name: fact_sales fact_sales_order_date_fk_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_order_date_fk_fkey FOREIGN KEY (order_date_fk) REFERENCES public.dim_date(date_sk);


--
-- Name: fact_sales fact_sales_product_fk_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_product_fk_fkey FOREIGN KEY (product_fk) REFERENCES public.dim_product(product_sk);


--
-- Name: fact_sales fact_sales_ship_date_fk_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_ship_date_fk_fkey FOREIGN KEY (ship_date_fk) REFERENCES public.dim_date(date_sk);


--
-- Name: fact_sales fact_sales_ship_mode_fk_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_ship_mode_fk_fkey FOREIGN KEY (ship_mode_fk) REFERENCES public.dim_ship_mode(ship_mode_sk);


--
-- PostgreSQL database dump complete
--

\unrestrict d6kihkWQ5lctNW5hbC3cBxCQ9cYbvSyjs6Xhh2pE5JzGhACCDeszuVchaYJ3JVA

