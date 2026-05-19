--
-- PostgreSQL database dump
--

\restrict ELzNQEo0nibt3NQazoajCwa3977BFfOEQHZQYB6N3EH2kXJpgBYgctZGndMhOEf

-- Dumped from database version 18.4 (Debian 18.4-1.pgdg13+1)
-- Dumped by pg_dump version 18.4 (Debian 18.4-1.pgdg13+1)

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

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO postgres;

--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA public IS '';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.category (
    category_id integer NOT NULL,
    category_number numeric,
    category_name character varying(255)
);


ALTER TABLE public.category OWNER TO postgres;

--
-- Name: category_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.category ALTER COLUMN category_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.category_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: county; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.county (
    county_id integer NOT NULL,
    county_number integer,
    county character varying(255)
);


ALTER TABLE public.county OWNER TO postgres;

--
-- Name: county_county_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.county ALTER COLUMN county_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.county_county_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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
    date_key integer NOT NULL,
    full_date date NOT NULL,
    year smallint NOT NULL,
    month smallint NOT NULL,
    quarter smallint NOT NULL,
    day_of_week character varying(15) NOT NULL
);


ALTER TABLE public.dim_date OWNER TO postgres;

--
-- Name: dim_date_date_key_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_date_date_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_date_date_key_seq OWNER TO postgres;

--
-- Name: dim_date_date_key_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_date_date_key_seq OWNED BY public.dim_date.date_key;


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
    product_key integer NOT NULL,
    product_id integer NOT NULL,
    item_description character varying(200) NOT NULL,
    bottle_volume_ml smallint NOT NULL,
    pack smallint NOT NULL,
    category_id numeric(10,1),
    category_name character varying(150),
    vendor_id integer,
    vendor_name character varying(150)
);


ALTER TABLE public.dim_product OWNER TO postgres;

--
-- Name: dim_product_product_key_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_product_product_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_product_product_key_seq OWNER TO postgres;

--
-- Name: dim_product_product_key_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_product_product_key_seq OWNED BY public.dim_product.product_key;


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
-- Name: dim_store; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dim_store (
    store_key integer NOT NULL,
    store_id integer NOT NULL,
    store_name character varying(150) NOT NULL,
    address character varying(200),
    zip_code character(5),
    city_name character varying(100),
    county_name character varying(100),
    geo_location character varying(100)
);


ALTER TABLE public.dim_store OWNER TO postgres;

--
-- Name: dim_store_store_key_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_store_store_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_store_store_key_seq OWNER TO postgres;

--
-- Name: dim_store_store_key_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_store_store_key_seq OWNED BY public.dim_store.store_key;


--
-- Name: fact_sales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fact_sales (
    sales_key integer NOT NULL,
    date_key integer NOT NULL,
    store_key integer NOT NULL,
    product_key integer NOT NULL,
    invoice_id character varying(20) NOT NULL,
    line_id integer NOT NULL,
    bottles_sold smallint NOT NULL,
    sale_dollars numeric(10,2) NOT NULL,
    volume_sold_liters numeric(8,3),
    volume_sold_gallons numeric(8,3),
    state_bottle_cost numeric(8,2) NOT NULL,
    state_bottle_retail numeric(8,2) NOT NULL,
    CONSTRAINT fact_sales_bottles_sold_check CHECK ((bottles_sold >= 0)),
    CONSTRAINT fact_sales_sale_dollars_check CHECK ((sale_dollars >= (0)::numeric))
);


ALTER TABLE public.fact_sales OWNER TO postgres;

--
-- Name: fact_sales_sales_key_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fact_sales_sales_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fact_sales_sales_key_seq OWNER TO postgres;

--
-- Name: fact_sales_sales_key_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fact_sales_sales_key_seq OWNED BY public.fact_sales.sales_key;


--
-- Name: item; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.item (
    item_id integer NOT NULL,
    item_number integer,
    item_description character varying(255),
    pack integer,
    bottle_volume_ml integer,
    state_bottle_cost numeric,
    state_bottle_retail numeric,
    category_id integer,
    vendor_id integer
);


ALTER TABLE public.item OWNER TO postgres;

--
-- Name: item_item_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.item ALTER COLUMN item_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.item_item_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: sales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sales (
    sales_id integer NOT NULL,
    invoice_and_item_number character varying(50),
    date date,
    store_id integer,
    item_id integer,
    bottles_sold integer DEFAULT 1,
    sale_dollars numeric,
    volume_sold_liters numeric,
    volume_sold_gallons numeric,
    gallons_from_liters numeric GENERATED ALWAYS AS ((volume_sold_liters * 0.264172)) STORED
);


ALTER TABLE public.sales OWNER TO postgres;

--
-- Name: sales_sales_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.sales ALTER COLUMN sales_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.sales_sales_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: staging_liquor_sales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.staging_liquor_sales (
    invoice_and_item_number character varying(50),
    date date,
    store_number numeric,
    store_name character varying(255),
    address character varying(255),
    city character varying(100),
    zip_code character varying(20),
    store_location character varying(255),
    county_number numeric,
    county character varying(255),
    category numeric,
    category_name character varying(255),
    vendor_number numeric,
    vendor_name character varying(255),
    item_number numeric,
    item_description character varying(255),
    pack numeric,
    bottle_volume_ml numeric,
    state_bottle_cost numeric,
    state_bottle_retail numeric,
    bottles_sold numeric,
    sale_dollars numeric,
    volume_sold_liters numeric,
    volume_sold_gallons numeric
);


ALTER TABLE public.staging_liquor_sales OWNER TO postgres;

--
-- Name: store; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store (
    store_id integer NOT NULL,
    store_number integer,
    store_name character varying(255),
    address character varying(255),
    city character varying(100),
    zip_code character varying(20),
    store_location character varying(255),
    county_id integer
);


ALTER TABLE public.store OWNER TO postgres;

--
-- Name: store_store_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.store ALTER COLUMN store_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.store_store_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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
-- Name: vendor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vendor (
    vendor_id integer NOT NULL,
    vendor_number integer,
    vendor_name character varying(255)
);


ALTER TABLE public.vendor OWNER TO postgres;

--
-- Name: vendor_vendor_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.vendor ALTER COLUMN vendor_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.vendor_vendor_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dim_customer customer_sk; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_customer ALTER COLUMN customer_sk SET DEFAULT nextval('public.dim_customer_customer_sk_seq'::regclass);


--
-- Name: dim_date date_key; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_date ALTER COLUMN date_key SET DEFAULT nextval('public.dim_date_date_key_seq'::regclass);


--
-- Name: dim_location location_sk; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_location ALTER COLUMN location_sk SET DEFAULT nextval('public.dim_location_location_sk_seq'::regclass);


--
-- Name: dim_product product_key; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_product ALTER COLUMN product_key SET DEFAULT nextval('public.dim_product_product_key_seq'::regclass);


--
-- Name: dim_ship_mode ship_mode_sk; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_ship_mode ALTER COLUMN ship_mode_sk SET DEFAULT nextval('public.dim_ship_mode_ship_mode_sk_seq'::regclass);


--
-- Name: dim_store store_key; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_store ALTER COLUMN store_key SET DEFAULT nextval('public.dim_store_store_key_seq'::regclass);


--
-- Name: fact_sales sales_key; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales ALTER COLUMN sales_key SET DEFAULT nextval('public.fact_sales_sales_key_seq'::regclass);


--
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (1, 1031200.0, 'AMERICAN FLAVORED VODKA');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (2, 1011400.0, 'TENNESSEE WHISKIES');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (3, 1011200.0, 'STRAIGHT BOURBON WHISKIES');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (4, 1012100.0, 'CANADIAN WHISKIES');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (5, 1701100.0, 'TEMPORARY & SPECIALTY PACKAGES');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (6, 1012200.0, 'SCOTCH WHISKIES');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (7, 1082000.0, 'IMPORTED CORDIALS & LIQUEURS');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (8, 1032200.0, 'IMPORTED FLAVORED VODKA');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (9, 1041200, 'FLAVORED GIN');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (10, 1082100.0, 'IMPORTED CORDIALS & LIQUEURS');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (11, 1031100, 'AMERICAN VODKAS');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (12, 1032100.0, 'IMPORTED VODKAS');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (13, 1011600.0, 'STRAIGHT RYE WHISKIES');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (14, 1012300.0, 'SINGLE MALT SCOTCH');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (15, 1042100.0, 'IMPORTED DRY GINS');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (16, 1011500.0, 'BOTTLED IN BOND BOURBON');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (17, 1041100.0, 'AMERICAN DRY GINS');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (18, 1011300.0, 'SINGLE BARREL BOURBON WHISKIES');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (19, 1012400.0, 'IRISH WHISKIES');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (20, 1011100.0, 'BLENDED WHISKIES');


--
-- Data for Name: county; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (1, 86, 'TAMA');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (2, 32, 'EMMET');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (3, 28, 'DELAWARE');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (4, 25, 'DALLAS');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (5, 88, 'UNION');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (6, 78, 'POTTAWATTAMIE');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (7, 38, 'GRUNDY');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (8, 83, 'SHELBY');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (9, 75, 'PLYMOUTH');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (10, 7, 'BLACK HAWK');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (11, 33, 'FAYETTE');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (12, 50, 'JASPER');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (13, 85, 'STORY');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (14, 59, 'LUCAS');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (15, 11, 'BUENA VISTA');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (16, 91, 'WARREN');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (17, 30, 'DICKINSON');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (18, 42, 'HARDIN');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (19, 20, 'CLARKE');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (20, 51, 'JEFFERSON');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (21, 69, 'MONTGOMERY');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (22, 55, 'KOSSUTH');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (23, 17, 'CERRO GORDO');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (24, 4, 'APPANOOSE');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (25, 9, 'BREMER');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (26, 15, 'CASS');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (27, 62, 'MAHASKA');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (28, 63, 'MARION');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (29, 29, 'DES MOINES');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (30, 97, 'WOODBURY');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (31, 49, 'JACKSON');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (32, 45, 'HOWARD');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (33, 70, 'MUSCATINE');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (34, 10, 'BUCHANAN');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (35, 24, 'CRAWFORD');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (36, 84, 'SIOUX');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (37, 71, 'O''BRIEN');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (38, 92, 'WASHINGTON');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (39, 19, 'CHICKASAW');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (40, 6, 'BENTON');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (41, 23, 'CLINTON');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (42, 60, 'LYON');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (43, 90, 'WAPELLO');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (44, 73, 'PAGE');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (45, 52, 'JOHNSON');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (46, 47, 'IDA');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (47, 27, 'DECATUR');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (48, 64, 'MARSHALL');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (49, 95, 'WINNEBAGO');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (50, 31, 'DUBUQUE');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (51, 44, 'HENRY');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (52, 14, 'CARROLL');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (53, 48, 'IOWA');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (54, 77, 'POLK');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (55, 46, 'HUMBOLDT');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (56, 8, 'BOONE');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (57, 57, 'LINN');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (58, 56, 'LEE');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (59, 74, 'PALO ALTO');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (60, 5, 'AUDUBON');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (61, 99, 'WRIGHT');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (62, 94, 'WEBSTER');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (63, 58, 'LOUISA');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (64, 53, 'JONES');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (65, 79, 'POWESHIEK');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (66, 36, 'FREMONT');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (67, 40, 'HAMILTON');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (68, 66, 'MITCHELL');
INSERT INTO public.county OVERRIDING SYSTEM VALUE VALUES (69, 82, 'SCOTT');


--
-- Data for Name: dim_customer; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: dim_date; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.dim_date VALUES (1, '2021-11-15', 2021, 11, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (2, '2022-04-19', 2022, 4, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (3, '2020-06-04', 2020, 6, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (4, '2020-09-09', 2020, 9, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (5, '2021-09-09', 2021, 9, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (6, '2020-08-07', 2020, 8, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (7, '2020-11-11', 2020, 11, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (8, '2021-03-03', 2021, 3, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (9, '2019-03-13', 2019, 3, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (10, '2021-12-22', 2021, 12, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (11, '2021-06-15', 2021, 6, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (12, '2021-07-30', 2021, 7, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (13, '2021-01-26', 2021, 1, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (14, '2019-12-18', 2019, 12, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (15, '2023-03-31', 2023, 3, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (16, '2020-06-29', 2020, 6, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (17, '2019-06-21', 2019, 6, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (18, '2019-03-11', 2019, 3, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (19, '2020-08-25', 2020, 8, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (20, '2019-11-29', 2019, 11, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (21, '2023-02-23', 2023, 2, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (22, '2021-10-13', 2021, 10, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (23, '2023-04-04', 2023, 4, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (24, '2021-03-09', 2021, 3, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (25, '2019-06-14', 2019, 6, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (26, '2021-04-29', 2021, 4, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (27, '2022-04-13', 2022, 4, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (28, '2021-04-15', 2021, 4, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (29, '2020-03-10', 2020, 3, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (30, '2021-01-05', 2021, 1, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (31, '2020-09-15', 2020, 9, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (32, '2022-10-05', 2022, 10, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (33, '2021-12-23', 2021, 12, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (34, '2023-06-30', 2023, 6, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (35, '2021-10-18', 2021, 10, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (36, '2020-04-27', 2020, 4, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (37, '2023-04-25', 2023, 4, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (38, '2020-10-09', 2020, 10, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (39, '2023-09-13', 2023, 9, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (40, '2021-12-03', 2021, 12, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (41, '2021-06-17', 2021, 6, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (42, '2019-07-19', 2019, 7, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (43, '2019-05-28', 2019, 5, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (44, '2022-10-24', 2022, 10, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (45, '2020-11-10', 2020, 11, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (46, '2023-02-08', 2023, 2, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (47, '2020-10-21', 2020, 10, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (48, '2021-09-10', 2021, 9, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (49, '2021-06-24', 2021, 6, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (50, '2019-04-25', 2019, 4, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (51, '2018-08-15', 2018, 8, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (52, '2023-07-05', 2023, 7, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (53, '2022-04-27', 2022, 4, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (54, '2021-02-25', 2021, 2, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (55, '2021-07-12', 2021, 7, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (56, '2022-11-11', 2022, 11, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (57, '2019-11-21', 2019, 11, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (58, '2020-12-07', 2020, 12, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (59, '2020-10-08', 2020, 10, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (60, '2019-06-04', 2019, 6, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (61, '2018-11-29', 2018, 11, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (62, '2022-12-06', 2022, 12, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (63, '2022-06-27', 2022, 6, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (64, '2019-11-26', 2019, 11, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (65, '2023-05-03', 2023, 5, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (66, '2020-12-24', 2020, 12, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (67, '2023-05-08', 2023, 5, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (68, '2023-06-03', 2023, 6, 2, 'Saturday ');
INSERT INTO public.dim_date VALUES (69, '2022-12-12', 2022, 12, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (70, '2022-08-22', 2022, 8, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (71, '2022-12-15', 2022, 12, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (72, '2023-01-25', 2023, 1, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (73, '2020-10-16', 2020, 10, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (74, '2019-06-03', 2019, 6, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (75, '2018-08-13', 2018, 8, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (76, '2023-01-04', 2023, 1, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (77, '2022-07-25', 2022, 7, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (78, '2022-08-31', 2022, 8, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (79, '2023-05-02', 2023, 5, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (80, '2022-04-04', 2022, 4, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (81, '2023-04-05', 2023, 4, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (82, '2018-10-11', 2018, 10, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (83, '2021-11-24', 2021, 11, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (84, '2023-02-22', 2023, 2, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (85, '2019-08-01', 2019, 8, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (86, '2021-05-28', 2021, 5, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (87, '2022-04-14', 2022, 4, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (88, '2020-07-09', 2020, 7, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (89, '2021-06-14', 2021, 6, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (90, '2020-05-05', 2020, 5, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (91, '2022-05-26', 2022, 5, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (92, '2020-04-24', 2020, 4, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (93, '2022-07-15', 2022, 7, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (94, '2022-03-18', 2022, 3, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (95, '2020-05-15', 2020, 5, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (96, '2019-06-20', 2019, 6, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (97, '2018-12-21', 2018, 12, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (98, '2021-07-09', 2021, 7, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (99, '2019-03-14', 2019, 3, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (100, '2021-04-21', 2021, 4, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (101, '2021-01-11', 2021, 1, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (102, '2019-06-24', 2019, 6, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (103, '2021-09-22', 2021, 9, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (104, '2022-07-11', 2022, 7, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (105, '2020-03-03', 2020, 3, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (106, '2019-12-10', 2019, 12, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (107, '2019-03-25', 2019, 3, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (108, '2021-11-04', 2021, 11, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (109, '2019-05-15', 2019, 5, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (110, '2022-12-01', 2022, 12, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (111, '2022-12-28', 2022, 12, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (112, '2020-03-11', 2020, 3, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (113, '2023-02-28', 2023, 2, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (114, '2021-08-19', 2021, 8, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (115, '2022-06-30', 2022, 6, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (116, '2021-06-05', 2021, 6, 2, 'Saturday ');
INSERT INTO public.dim_date VALUES (117, '2021-11-16', 2021, 11, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (118, '2021-02-19', 2021, 2, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (119, '2020-07-07', 2020, 7, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (120, '2019-03-06', 2019, 3, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (121, '2022-07-09', 2022, 7, 3, 'Saturday ');
INSERT INTO public.dim_date VALUES (122, '2021-10-25', 2021, 10, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (123, '2020-06-12', 2020, 6, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (124, '2023-03-01', 2023, 3, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (125, '2019-06-13', 2019, 6, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (126, '2022-10-03', 2022, 10, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (127, '2022-01-11', 2022, 1, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (128, '2020-05-08', 2020, 5, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (129, '2020-08-18', 2020, 8, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (130, '2020-08-31', 2020, 8, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (131, '2021-09-21', 2021, 9, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (132, '2023-06-14', 2023, 6, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (133, '2019-08-29', 2019, 8, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (134, '2019-12-16', 2019, 12, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (135, '2022-11-22', 2022, 11, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (136, '2022-05-12', 2022, 5, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (137, '2021-09-01', 2021, 9, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (138, '2021-02-05', 2021, 2, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (139, '2018-09-17', 2018, 9, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (140, '2018-10-10', 2018, 10, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (141, '2018-09-07', 2018, 9, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (142, '2022-10-17', 2022, 10, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (143, '2021-09-15', 2021, 9, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (144, '2020-06-02', 2020, 6, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (145, '2020-03-24', 2020, 3, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (146, '2019-12-13', 2019, 12, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (147, '2023-01-06', 2023, 1, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (148, '2021-09-08', 2021, 9, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (149, '2022-08-19', 2022, 8, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (150, '2020-01-14', 2020, 1, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (151, '2018-12-31', 2018, 12, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (152, '2022-10-06', 2022, 10, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (153, '2022-03-21', 2022, 3, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (154, '2023-07-31', 2023, 7, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (155, '2019-09-30', 2019, 9, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (156, '2018-10-22', 2018, 10, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (157, '2022-11-09', 2022, 11, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (158, '2021-05-07', 2021, 5, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (159, '2021-03-04', 2021, 3, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (160, '2020-08-21', 2020, 8, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (161, '2018-10-05', 2018, 10, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (162, '2021-03-11', 2021, 3, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (163, '2020-02-21', 2020, 2, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (164, '2022-11-21', 2022, 11, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (165, '2022-11-29', 2022, 11, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (166, '2022-10-14', 2022, 10, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (167, '2023-05-26', 2023, 5, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (168, '2019-03-12', 2019, 3, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (169, '2021-07-19', 2021, 7, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (170, '2020-02-19', 2020, 2, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (171, '2018-12-28', 2018, 12, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (172, '2020-01-27', 2020, 1, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (173, '2018-10-23', 2018, 10, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (174, '2019-05-03', 2019, 5, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (175, '2023-08-29', 2023, 8, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (176, '2020-10-29', 2020, 10, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (177, '2021-01-15', 2021, 1, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (178, '2020-07-08', 2020, 7, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (179, '2020-08-11', 2020, 8, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (180, '2020-02-07', 2020, 2, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (181, '2019-10-17', 2019, 10, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (182, '2022-10-31', 2022, 10, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (183, '2019-03-21', 2019, 3, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (184, '2022-11-10', 2022, 11, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (185, '2023-02-15', 2023, 2, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (186, '2020-10-20', 2020, 10, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (187, '2019-08-26', 2019, 8, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (188, '2023-08-17', 2023, 8, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (189, '2019-08-12', 2019, 8, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (190, '2022-12-21', 2022, 12, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (191, '2018-10-18', 2018, 10, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (192, '2020-10-07', 2020, 10, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (193, '2020-10-14', 2020, 10, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (194, '2019-08-14', 2019, 8, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (195, '2021-04-16', 2021, 4, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (196, '2021-01-21', 2021, 1, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (197, '2019-07-26', 2019, 7, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (198, '2020-12-21', 2020, 12, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (199, '2021-07-15', 2021, 7, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (200, '2020-07-30', 2020, 7, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (201, '2021-10-04', 2021, 10, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (202, '2022-11-04', 2022, 11, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (203, '2021-04-27', 2021, 4, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (204, '2021-11-08', 2021, 11, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (205, '2022-11-30', 2022, 11, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (206, '2021-12-16', 2021, 12, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (207, '2021-09-14', 2021, 9, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (208, '2020-11-03', 2020, 11, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (209, '2020-02-06', 2020, 2, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (210, '2023-09-06', 2023, 9, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (211, '2019-06-10', 2019, 6, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (212, '2018-09-26', 2018, 9, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (213, '2021-03-15', 2021, 3, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (214, '2023-03-06', 2023, 3, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (215, '2019-10-11', 2019, 10, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (216, '2019-02-15', 2019, 2, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (217, '2021-12-10', 2021, 12, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (218, '2019-04-16', 2019, 4, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (219, '2018-10-04', 2018, 10, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (220, '2022-08-05', 2022, 8, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (221, '2020-09-04', 2020, 9, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (222, '2019-09-24', 2019, 9, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (223, '2019-02-20', 2019, 2, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (224, '2020-04-07', 2020, 4, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (225, '2020-10-26', 2020, 10, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (226, '2021-12-09', 2021, 12, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (227, '2021-01-19', 2021, 1, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (228, '2022-10-13', 2022, 10, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (229, '2020-03-20', 2020, 3, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (230, '2022-05-05', 2022, 5, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (231, '2022-12-14', 2022, 12, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (232, '2022-11-25', 2022, 11, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (233, '2019-12-03', 2019, 12, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (234, '2020-09-08', 2020, 9, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (235, '2021-06-22', 2021, 6, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (236, '2023-02-06', 2023, 2, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (237, '2019-04-15', 2019, 4, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (238, '2018-09-19', 2018, 9, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (239, '2022-11-16', 2022, 11, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (240, '2019-11-23', 2019, 11, 4, 'Saturday ');
INSERT INTO public.dim_date VALUES (241, '2021-03-31', 2021, 3, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (242, '2021-05-25', 2021, 5, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (243, '2023-01-18', 2023, 1, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (244, '2021-08-26', 2021, 8, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (245, '2020-07-16', 2020, 7, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (246, '2022-02-15', 2022, 2, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (247, '2020-03-12', 2020, 3, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (248, '2019-05-07', 2019, 5, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (249, '2019-10-22', 2019, 10, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (250, '2020-04-15', 2020, 4, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (251, '2020-03-26', 2020, 3, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (252, '2022-06-24', 2022, 6, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (253, '2018-11-12', 2018, 11, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (254, '2022-03-03', 2022, 3, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (255, '2019-03-18', 2019, 3, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (256, '2023-05-05', 2023, 5, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (257, '2020-01-31', 2020, 1, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (258, '2019-12-09', 2019, 12, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (259, '2019-12-17', 2019, 12, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (260, '2023-03-20', 2023, 3, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (261, '2022-10-11', 2022, 10, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (262, '2020-05-19', 2020, 5, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (263, '2021-11-26', 2021, 11, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (264, '2021-08-09', 2021, 8, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (265, '2021-03-23', 2021, 3, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (266, '2020-05-26', 2020, 5, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (267, '2020-02-14', 2020, 2, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (268, '2019-12-26', 2019, 12, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (269, '2018-09-06', 2018, 9, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (270, '2019-09-25', 2019, 9, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (271, '2020-08-19', 2020, 8, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (272, '2019-02-07', 2019, 2, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (273, '2022-09-16', 2022, 9, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (274, '2020-08-03', 2020, 8, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (275, '2023-01-27', 2023, 1, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (276, '2020-10-30', 2020, 10, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (277, '2019-10-08', 2019, 10, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (278, '2019-03-07', 2019, 3, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (279, '2022-02-11', 2022, 2, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (280, '2021-03-25', 2021, 3, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (281, '2022-01-12', 2022, 1, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (282, '2020-03-31', 2020, 3, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (283, '2020-08-26', 2020, 8, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (284, '2019-04-01', 2019, 4, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (285, '2020-08-20', 2020, 8, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (286, '2023-08-11', 2023, 8, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (287, '2021-03-02', 2021, 3, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (288, '2022-05-06', 2022, 5, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (289, '2023-01-17', 2023, 1, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (290, '2023-03-08', 2023, 3, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (291, '2023-02-27', 2023, 2, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (292, '2020-11-27', 2020, 11, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (293, '2023-05-11', 2023, 5, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (294, '2022-08-02', 2022, 8, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (295, '2022-01-27', 2022, 1, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (296, '2021-04-01', 2021, 4, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (297, '2023-06-15', 2023, 6, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (298, '2023-06-12', 2023, 6, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (299, '2023-09-01', 2023, 9, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (300, '2022-07-26', 2022, 7, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (301, '2020-06-11', 2020, 6, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (302, '2020-04-10', 2020, 4, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (303, '2021-02-03', 2021, 2, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (304, '2023-07-17', 2023, 7, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (305, '2020-01-08', 2020, 1, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (306, '2019-07-29', 2019, 7, 3, 'Monday   ');
INSERT INTO public.dim_date VALUES (307, '2022-08-04', 2022, 8, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (308, '2020-10-27', 2020, 10, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (309, '2020-06-23', 2020, 6, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (310, '2019-09-20', 2019, 9, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (311, '2020-07-21', 2020, 7, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (312, '2020-01-21', 2020, 1, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (313, '2018-12-17', 2018, 12, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (314, '2020-06-24', 2020, 6, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (315, '2019-06-11', 2019, 6, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (316, '2018-11-05', 2018, 11, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (317, '2020-02-04', 2020, 2, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (318, '2020-11-04', 2020, 11, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (319, '2020-01-09', 2020, 1, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (320, '2021-06-02', 2021, 6, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (321, '2021-05-20', 2021, 5, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (322, '2020-01-10', 2020, 1, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (323, '2022-02-08', 2022, 2, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (324, '2023-01-16', 2023, 1, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (325, '2022-12-02', 2022, 12, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (326, '2022-10-12', 2022, 10, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (327, '2022-05-11', 2022, 5, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (328, '2022-10-18', 2022, 10, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (329, '2020-02-13', 2020, 2, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (330, '2022-06-16', 2022, 6, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (331, '2020-12-02', 2020, 12, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (332, '2020-07-31', 2020, 7, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (333, '2023-03-02', 2023, 3, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (334, '2019-06-05', 2019, 6, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (335, '2019-05-20', 2019, 5, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (336, '2018-12-13', 2018, 12, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (337, '2019-02-27', 2019, 2, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (338, '2021-09-30', 2021, 9, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (339, '2020-11-12', 2020, 11, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (340, '2021-06-28', 2021, 6, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (341, '2021-10-28', 2021, 10, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (342, '2019-08-22', 2019, 8, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (343, '2020-04-03', 2020, 4, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (344, '2023-06-27', 2023, 6, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (345, '2019-05-31', 2019, 5, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (346, '2019-02-05', 2019, 2, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (347, '2023-05-25', 2023, 5, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (348, '2019-12-06', 2019, 12, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (349, '2022-04-07', 2022, 4, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (350, '2022-04-22', 2022, 4, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (351, '2022-10-07', 2022, 10, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (352, '2021-07-07', 2021, 7, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (353, '2021-03-01', 2021, 3, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (354, '2019-05-24', 2019, 5, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (355, '2019-05-10', 2019, 5, 2, 'Friday   ');
INSERT INTO public.dim_date VALUES (356, '2022-01-13', 2022, 1, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (357, '2023-08-23', 2023, 8, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (358, '2018-08-22', 2018, 8, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (359, '2022-03-31', 2022, 3, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (360, '2018-08-28', 2018, 8, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (361, '2023-06-28', 2023, 6, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (362, '2022-04-06', 2022, 4, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (363, '2020-12-16', 2020, 12, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (364, '2020-10-19', 2020, 10, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (365, '2018-12-20', 2018, 12, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (366, '2020-08-14', 2020, 8, 3, 'Friday   ');
INSERT INTO public.dim_date VALUES (367, '2022-05-17', 2022, 5, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (368, '2020-03-06', 2020, 3, 1, 'Friday   ');
INSERT INTO public.dim_date VALUES (369, '2018-08-02', 2018, 8, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (370, '2019-06-26', 2019, 6, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (371, '2021-02-22', 2021, 2, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (372, '2019-11-04', 2019, 11, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (373, '2019-04-29', 2019, 4, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (374, '2019-02-18', 2019, 2, 1, 'Monday   ');
INSERT INTO public.dim_date VALUES (375, '2023-06-01', 2023, 6, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (376, '2020-05-21', 2020, 5, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (377, '2019-07-03', 2019, 7, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (378, '2022-07-06', 2022, 7, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (379, '2023-09-20', 2023, 9, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (380, '2023-01-24', 2023, 1, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (381, '2019-12-11', 2019, 12, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (382, '2022-08-17', 2022, 8, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (383, '2021-05-06', 2021, 5, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (384, '2018-11-16', 2018, 11, 4, 'Friday   ');
INSERT INTO public.dim_date VALUES (385, '2023-05-16', 2023, 5, 2, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (386, '2023-01-19', 2023, 1, 1, 'Thursday ');
INSERT INTO public.dim_date VALUES (387, '2022-03-30', 2022, 3, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (388, '2023-09-26', 2023, 9, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (389, '2020-05-28', 2020, 5, 2, 'Thursday ');
INSERT INTO public.dim_date VALUES (390, '2018-11-01', 2018, 11, 4, 'Thursday ');
INSERT INTO public.dim_date VALUES (391, '2021-09-02', 2021, 9, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (392, '2020-07-14', 2020, 7, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (393, '2018-11-07', 2018, 11, 4, 'Wednesday');
INSERT INTO public.dim_date VALUES (394, '2018-10-09', 2018, 10, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (395, '2022-08-10', 2022, 8, 3, 'Wednesday');
INSERT INTO public.dim_date VALUES (396, '2023-07-06', 2023, 7, 3, 'Thursday ');
INSERT INTO public.dim_date VALUES (397, '2020-10-06', 2020, 10, 4, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (398, '2019-12-30', 2019, 12, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (399, '2019-03-20', 2019, 3, 1, 'Wednesday');
INSERT INTO public.dim_date VALUES (400, '2022-07-05', 2022, 7, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (401, '2021-07-20', 2021, 7, 3, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (402, '2018-10-15', 2018, 10, 4, 'Monday   ');
INSERT INTO public.dim_date VALUES (403, '2019-04-10', 2019, 4, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (404, '2021-04-26', 2021, 4, 2, 'Monday   ');
INSERT INTO public.dim_date VALUES (405, '2022-06-15', 2022, 6, 2, 'Wednesday');
INSERT INTO public.dim_date VALUES (406, '2019-02-19', 2019, 2, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (407, '2019-01-08', 2019, 1, 1, 'Tuesday  ');
INSERT INTO public.dim_date VALUES (408, '2020-07-15', 2020, 7, 3, 'Wednesday');


--
-- Data for Name: dim_location; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: dim_product; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.dim_product VALUES (1, 20920, 'OLD TUB', 750, 12, 1011500.0, 'BOTTLED IN BOND BOURBON', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (2, 32231, 'SEAGRAMS EXTRA DRY GIN MINI', 500, 12, 1041100.0, 'AMERICAN DRY GINS', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (3, 15818, 'PADDY OLD IRISH WHISKEY', 750, 12, 1012400.0, 'IRISH WHISKIES', 421, 'SAZERAC COMPANY  INC');
INSERT INTO public.dim_product VALUES (4, 33663, 'SVEDKA STRAWBERRY LEMONADE', 750, 12, 1032200.0, 'IMPORTED FLAVORED VODKA', 115, 'CONSTELLATION BRANDS INC');
INSERT INTO public.dim_product VALUES (5, 29710, 'CALIBER GIN', 750, 12, 1041100.0, 'AMERICAN DRY GINS', 55, 'SAZERAC NORTH AMERICA');
INSERT INTO public.dim_product VALUES (6, 17086, 'BULLEIT BOURBON', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (7, 21806, 'VERY OLD BARTON 6YR 100PRF', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 421, 'SAZERAC COMPANY  INC');
INSERT INTO public.dim_product VALUES (8, 28866, 'TANQUERAY GIN', 750, 12, 1042100.0, 'IMPORTED DRY GINS', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (9, 17916, 'ELIJAH CRAIG', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (10, 36305, 'HAWKEYE VODKA', 750, 12, 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC');
INSERT INTO public.dim_product VALUES (11, 36304, 'HAWKEYE VODKA', 375, 24, 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC');
INSERT INTO public.dim_product VALUES (12, 17956, 'EVAN WILLIAMS STR BOURBON', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (13, 35354, 'ABSOLUT MANGO', 750, 12, 1032200.0, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (14, 35916, 'FIVE O''CLOCK VODKA', 750, 12, 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY');
INSERT INTO public.dim_product VALUES (15, 36769, 'ABSOLUT GRAPEFRUIT', 750, 12, 1032200.0, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (16, 35926, 'FIVE O''CLOCK PET VODKA', 750, 12, 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY');
INSERT INTO public.dim_product VALUES (17, 27697, 'BIRD DOG APPLE', 750, 6, 1011100.0, 'BLENDED WHISKIES', 492, 'WESTERN SPIRITS BEVERAGE');
INSERT INTO public.dim_product VALUES (18, 35315, 'BARTON VODKA PET', 750, 12, 1031100.0, 'AMERICAN VODKAS', 421, 'SAZERAC COMPANY  INC');
INSERT INTO public.dim_product VALUES (19, 10803, 'CROWN ROYAL REGAL APPLE MINI', 300, 10, 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (20, 27783, 'JIM BEAM APPLE', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (21, 26555, 'ELIJAH CRAIG RYE', 750, 6, 1011600.0, 'STRAIGHT RYE WHISKIES', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (22, 5486, 'MACALLAN 12 YR SINGLE MALT SCOTCH', 750, 12, 1012300.0, 'SINGLE MALT SCOTCH', 266, 'EDRINGTON GROUP USA LLC');
INSERT INTO public.dim_product VALUES (23, 36618, 'NEW AMSTERDAM RASPBERRY', 750, 12, 1031200.0, 'AMERICAN FLAVORED VODKA', 205, 'E & J GALLO WINERY');
INSERT INTO public.dim_product VALUES (24, 32235, 'SEAGRAMS EXTRA DRY GIN PET', 750, 12, 1041100.0, 'AMERICAN DRY GINS', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (25, 27392, 'JIM BEAM MAPLE', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (26, 35914, 'FIVE O''CLOCK VODKA', 375, 24, 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY');
INSERT INTO public.dim_product VALUES (27, 17207, 'BARREL PROOF BOURBON WHISKEY', 750, 6, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 125, 'CEDAR RIDGE VINEYARDS LL');
INSERT INTO public.dim_product VALUES (28, 34422, 'GREY GOOSE', 1000, 6, 1032100.0, 'IMPORTED VODKAS', 35, 'BACARDI USA INC');
INSERT INTO public.dim_product VALUES (29, 36468, 'EFFEN BLOOD ORANGE', 750, 6, 1032200.0, 'IMPORTED FLAVORED VODKA', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (30, 34162, 'BELVEDERE VODKA', 1000, 6, 1032100.0, 'IMPORTED VODKAS', 420, 'MOET HENNESSY USA');
INSERT INTO public.dim_product VALUES (31, 16676, 'BASIL HAYDEN 8YR', 750, 6, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (32, 27832, 'IOWA DISTILLING COMPANY STRAIGHT BOURBON WHISKEY', 750, 6, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 154, 'DUNKEL CORPORATION / IOWA DISTILLING');
INSERT INTO public.dim_product VALUES (33, 11774, 'BLACK VELVET', 375, 24, 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (34, 34036, 'ABSOLUT PEARS', 750, 12, 1032200.0, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (35, 11294, 'CROWN ROYAL', 375, 24, 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (36, 23826, 'FIVE STAR', 750, 12, 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY');
INSERT INTO public.dim_product VALUES (37, 12863, 'RICH & RARE APPLE', 750, 12, 1012100.0, 'CANADIAN WHISKIES', 421, 'SAZERAC COMPANY  INC');
INSERT INTO public.dim_product VALUES (38, 34006, 'ABSOLUT SWEDISH VODKA 80PRF', 750, 12, 1032100.0, 'IMPORTED VODKAS', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (39, 34870, 'STOLICHNAYA RAZBERI', 750, 12, 1032200.0, 'IMPORTED FLAVORED VODKA', 277, 'STOLI GROUP');
INSERT INTO public.dim_product VALUES (40, 15626, 'JAMESON', 750, 12, 1012400.0, 'IRISH WHISKIES', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (41, 20366, 'OLD FORESTER BOURBON 86PRF', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 85, 'BROWN FORMAN CORP.');
INSERT INTO public.dim_product VALUES (42, 10791, 'CROWN ROYAL VANILLA', 750, 12, 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (43, 2229, 'CHRISTIAN BROS HOLIDAY NOG', 750, 12, 1701100.0, 'TEMPORARY & SPECIALTY PACKAGES', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (44, 34433, 'GREY GOOSE', 750, 12, 1032100.0, 'IMPORTED VODKAS', 35, 'BACARDI USA INC');
INSERT INTO public.dim_product VALUES (45, 25604, 'SEAGRAMS 7 CROWN', 375, 12, 1011100.0, 'BLENDED WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (46, 28043, 'JIM BEAM VANILLA', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (47, 36878, 'FOUNDRY VODKA', 750, 6, 1031100.0, 'AMERICAN VODKAS', 566, 'FOUNDRY DISTILLING COMPANY, LLC');
INSERT INTO public.dim_product VALUES (48, 35416, 'BURNETTS VODKA 80PRF', 750, 12, 1031100.0, 'AMERICAN VODKAS', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (49, 10805, 'CROWN ROYAL REGAL APPLE', 375, 24, 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (50, 33110, 'INDOGGO STRAWBERRY GIN', 750, 12, 1041200.0, 'FLAVORED GIN', 772, 'INTERCONTINENTAL PACKAGING COMPANY/PRESTIGE BEVERAGE GROUP');
INSERT INTO public.dim_product VALUES (51, 27682, 'JIM BEAM KENTUCKY FIRE', 750, 12, 1011100.0, 'BLENDED WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (52, 36886, 'MCCORMICK 80PRF VODKA', 750, 12, 1031100.0, 'AMERICAN VODKAS', 300, 'MCCORMICK DISTILLING CO.');
INSERT INTO public.dim_product VALUES (53, 28279, 'JIM BEAM PEACH', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (54, 19476, 'MAKERS MARK', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (55, 34786, 'STOLICHNAYA BLUEBERI', 750, 12, 1032200.0, 'IMPORTED FLAVORED VODKA', 277, 'STOLI GROUP');
INSERT INTO public.dim_product VALUES (56, 22215, 'WOODFORD RESERVE', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 85, 'BROWN FORMAN CORP.');
INSERT INTO public.dim_product VALUES (57, 27125, 'TEMPLETON 6YR RYE', 750, 6, 1011600.0, 'STRAIGHT RYE WHISKIES', 255, 'INFINIUM SPIRITS');
INSERT INTO public.dim_product VALUES (58, 11346, 'SEAGRAMS VO CANADIAN WHISKEY', 750, 12, 1012100.0, 'CANADIAN WHISKIES', 421, 'SAZERAC COMPANY  INC');
INSERT INTO public.dim_product VALUES (59, 23824, 'FIVE STAR', 375, 24, 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY');
INSERT INTO public.dim_product VALUES (60, 34014, 'ABSOLUT APEACH', 750, 12, 1032200.0, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (61, 11296, 'CROWN ROYAL', 750, 12, 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (62, 10784, 'CROWN ROYAL SALTED CARAMEL', 750, 12, 1701100.0, 'TEMPORARY & SPECIALTY PACKAGES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (63, 36873, 'BLUE OX VODKA', 750, 12, 1031100.0, 'AMERICAN VODKAS', 626, 'JDSO INC / RED BOOT DISTILLERY');
INSERT INTO public.dim_product VALUES (64, 24156, 'HAWKEYE BLENDED WHISKEY', 750, 12, 1011100.0, 'BLENDED WHISKIES', 434, 'LUXCO INC');
INSERT INTO public.dim_product VALUES (65, 16679, 'BASIL HAYDEN 10YR', 750, 6, 1701100.0, 'TEMPORARY & SPECIALTY PACKAGES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (66, 22784, 'BEAM''S 8 STAR BL WHISKEY', 375, 24, 1011100.0, 'BLENDED WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (67, 18116, 'EVAN WILLIAMS BLACK PET', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (68, 28858, 'TANQUERAY SEVILLA ORANGE', 750, 12, 1042100.0, 'IMPORTED DRY GINS', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (69, 100794, 'RUMCHATA MINICHATAS SUMMER TUMBLER VAP', 25, 12, 1701100.0, 'TEMPORARY & SPECIALTY PACKAGES', 305, 'MHW LTD');
INSERT INTO public.dim_product VALUES (70, 14490, 'REVEL STOKE ROOT BEER', 750, 12, 1012100.0, 'CANADIAN WHISKIES', 380, 'PHILLIPS BEVERAGE');
INSERT INTO public.dim_product VALUES (71, 5036, 'GLENLIVET 12YR', 750, 12, 1012300.0, 'SINGLE MALT SCOTCH', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (72, 28627, 'HENDRICK''S GIN', 1000, 6, 1042100.0, 'IMPORTED DRY GINS', 240, 'WILLIAM GRANT & SONS INC');
INSERT INTO public.dim_product VALUES (73, 32234, 'SEAGRAMS EXTRA DRY GIN', 375, 24, 1041100.0, 'AMERICAN DRY GINS', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (74, 28778, 'ROKU GIN', 750, 6, 1042100.0, 'IMPORTED DRY GINS', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (75, 24706, 'MCCORMICK BLEND WHISKEY', 750, 12, 1011100.0, 'BLENDED WHISKIES', 300, 'MCCORMICK DISTILLING CO.');
INSERT INTO public.dim_product VALUES (76, 16096, 'EVAN WILLIAMS BOTTLED IN BOND', 750, 12, 1011500.0, 'BOTTLED IN BOND BOURBON', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (77, 27464, 'CEDAR RIDGE WHEAT WHISKEY', 750, 6, 1011100.0, 'BLENDED WHISKIES', 125, 'CEDAR RIDGE VINEYARDS LL');
INSERT INTO public.dim_product VALUES (78, 26474, 'CEDAR RIDGE QUINTESSENTIAL AMERICAN SINGLE MALT', 750, 6, 1012300.0, 'SINGLE MALT SCOTCH', 125, 'CEDAR RIDGE VINEYARDS LL');
INSERT INTO public.dim_product VALUES (79, 12404, 'CANADIAN LTD WHISKY', 375, 24, 1012100.0, 'CANADIAN WHISKIES', 55, 'SAZERAC NORTH AMERICA');
INSERT INTO public.dim_product VALUES (80, 34546, 'PEARL 80PRF', 750, 12, 1032100.0, 'IMPORTED VODKAS', 434, 'LUXCO INC');
INSERT INTO public.dim_product VALUES (81, 26826, 'JACK DANIELS OLD #7 BLACK LABEL', 750, 12, 1011400.0, 'TENNESSEE WHISKIES', 85, 'BROWN FORMAN CORP.');
INSERT INTO public.dim_product VALUES (82, 22156, 'WILD TURKEY 101', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 619, 'CAMPARI AMERICA');
INSERT INTO public.dim_product VALUES (83, 17206, 'CEDAR RIDGE BOURBON', 750, 6, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 125, 'CEDAR RIDGE VINEYARDS LL');
INSERT INTO public.dim_product VALUES (84, 36606, 'DEEP EDDY ORANGE', 750, 12, 1031200.0, 'AMERICAN FLAVORED VODKA', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (85, 35109, 'RUSSIAN STANDARD', 750, 12, 1032100.0, 'IMPORTED VODKAS', 239, 'RUSSIAN STANDARD VODKA');
INSERT INTO public.dim_product VALUES (86, 34188, 'EFFEN VODKA', 750, 6, 1032100.0, 'IMPORTED VODKAS', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (87, 27677, 'CODY ROAD SINGLE BARREL', 750, 6, 1011300.0, 'SINGLE BARREL BOURBON WHISKIES', 306, 'MISSISSIPPI RIVER DISTIL');
INSERT INTO public.dim_product VALUES (88, 35944, 'FLEISCHMANNS 80PRF VODKA', 375, 24, 1031100.0, 'AMERICAN VODKAS', 421, 'SAZERAC COMPANY  INC');
INSERT INTO public.dim_product VALUES (89, 27025, 'BULLEIT 95 RYE', 750, 12, 1011600.0, 'STRAIGHT RYE WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (90, 11936, 'CANADIAN LTD WHISKY PET', 750, 12, 1012100.0, 'CANADIAN WHISKIES', 421, 'SAZERAC COMPANY  INC');
INSERT INTO public.dim_product VALUES (91, 18350, 'FOUR ROSES SINGLE BARREL', 750, 6, 1011300.0, 'SINGLE BARREL BOURBON WHISKIES', 184, 'FOUR ROSES DISTILLERY');
INSERT INTO public.dim_product VALUES (92, 36648, 'CALIBER VODKA', 750, 12, 1031100.0, 'AMERICAN VODKAS', 421, 'SAZERAC COMPANY  INC');
INSERT INTO public.dim_product VALUES (93, 27056, 'JIM BEAM RYE', 750, 12, 1011600.0, 'STRAIGHT RYE WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (94, 34820, 'SVEDKA 80PRF', 750, 12, 1031100.0, 'AMERICAN VODKAS', 115, 'CONSTELLATION BRANDS INC');
INSERT INTO public.dim_product VALUES (95, 33658, 'SVEDKA MANGO PINEAPPLE', 750, 12, 1032200.0, 'IMPORTED FLAVORED VODKA', 115, 'CONSTELLATION BRANDS INC');
INSERT INTO public.dim_product VALUES (96, 16396, 'OLD FORESTER SIGNATURE 100PRF BOURBON', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 85, 'BROWN FORMAN CORP.');
INSERT INTO public.dim_product VALUES (97, 35316, 'BARTON VODKA', 750, 12, 1031100.0, 'AMERICAN VODKAS', 55, 'SAZERAC NORTH AMERICA');
INSERT INTO public.dim_product VALUES (98, 36306, 'HAWKEYE VODKA', 750, 12, 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC');
INSERT INTO public.dim_product VALUES (99, 15644, 'JAMESON', 375, 24, 1012400.0, 'IRISH WHISKIES', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (100, 65259, 'JAGERMEISTER LIQUEUR MINI MEISTERS', 20, 12, 1082000.0, 'IMPORTED CORDIALS & LIQUEURS', 192, 'MAST-JAGERMEISTER US, INC');
INSERT INTO public.dim_product VALUES (101, 36122, 'DEEP EDDY 80PRF', 750, 12, 1031100.0, 'AMERICAN VODKAS', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (102, 27629, 'PRAIRIE FIRE', 750, 12, 1011100.0, 'BLENDED WHISKIES', 154, 'DUNKEL CORPORATION / IOWA DISTILLING');
INSERT INTO public.dim_product VALUES (103, 11776, 'BLACK VELVET', 750, 12, 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (104, 33466, 'ABSOLUT LIME MINI', 600, 10, 1032200.0, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (105, 18096, 'EVAN WILLIAMS 1783', 750, 12, 1011600.0, 'STRAIGHT RYE WHISKIES', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (106, 5153, 'GLENLIVET FOUNDERS RESERVE', 750, 12, 1012300.0, 'SINGLE MALT SCOTCH', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (107, 4626, 'BUCHANAN DELUXE 12YR', 750, 12, 1012200.0, 'SCOTCH WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (108, 20536, 'KENTUCKY TAVERN', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 55, 'SAZERAC NORTH AMERICA');
INSERT INTO public.dim_product VALUES (109, 15658, 'JAMESON CASKMATES STOUT', 750, 12, 1012400.0, 'IRISH WHISKIES', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (110, 11786, 'BLACK VELVET PET', 750, 12, 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (111, 19096, 'JIM BEAM PET', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (112, 5346, 'JOHNNIE WALKER RED', 750, 12, 1012200.0, 'SCOTCH WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (113, 14536, 'REVEL STOKE SMOREGASM TOASTED SMORES WHISKY', 750, 12, 1012100.0, 'CANADIAN WHISKIES', 380, 'PHILLIPS BEVERAGE');
INSERT INTO public.dim_product VALUES (114, 34702, 'PEARL POMEGRANATE', 750, 12, 1031200.0, 'AMERICAN FLAVORED VODKA', 434, 'LUXCO INC');
INSERT INTO public.dim_product VALUES (115, 10550, 'BLACK VELVET TOASTED CARAMEL', 750, 12, 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.dim_product VALUES (116, 26820, 'JACK DANIELS OLD #7 BLACK LABEL FLAT', 375, 24, 1011400.0, 'TENNESSEE WHISKIES', 85, 'BROWN FORMAN CORP.');
INSERT INTO public.dim_product VALUES (117, 26656, 'GEORGE DICKEL #12', 750, 12, 1011400.0, 'TENNESSEE WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (118, 28350, 'BROKERS GIN', 750, 12, 1042100.0, 'IMPORTED DRY GINS', 300, 'MCCORMICK DISTILLING CO.');
INSERT INTO public.dim_product VALUES (119, 18348, 'FOUR ROSES SMALL BATCH', 750, 6, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 184, 'FOUR ROSES DISTILLERY');
INSERT INTO public.dim_product VALUES (120, 34856, 'TANQUERAY STERLING VODKA', 750, 12, 1032100.0, 'IMPORTED VODKAS', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (121, 27066, 'OLD OVERHOLT RYE', 750, 12, 1011600.0, 'STRAIGHT RYE WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (122, 10802, 'CROWN ROYAL PEACH', 750, 12, 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (123, 34030, 'ABSOLUT CITRON', 750, 12, 1032200.0, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (124, 21215, 'REBEL YELL KSBW 100PRF', 750, 6, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 434, 'LUXCO INC');
INSERT INTO public.dim_product VALUES (125, 19064, 'JIM BEAM', 375, 24, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (126, 19026, 'JIM BEAM BLACK', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (127, 34449, 'KETEL ONE CITROEN', 750, 12, 1032200.0, 'IMPORTED FLAVORED VODKA', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (128, 28465, 'DRUMSHANBO GUNPOWDER GIN', 750, 6, 1042100.0, 'IMPORTED DRY GINS', 357, 'PALM BAY INTERNATIONAL');
INSERT INTO public.dim_product VALUES (129, 10807, 'CROWN ROYAL REGAL APPLE', 750, 12, 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS');
INSERT INTO public.dim_product VALUES (130, 23626, 'FIVE STAR PET', 750, 12, 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY');
INSERT INTO public.dim_product VALUES (131, 22244, 'YELLOWSTONE SELECT', 750, 6, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 434, 'LUXCO INC');
INSERT INTO public.dim_product VALUES (132, 34116, 'ABSOLUT MANDRIN', 750, 12, 1032200.0, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA');
INSERT INTO public.dim_product VALUES (133, 28236, 'BOMBAY SAPPHIRE GIN', 750, 12, 1042100.0, 'IMPORTED DRY GINS', 35, 'BACARDI USA INC');
INSERT INTO public.dim_product VALUES (134, 15830, 'PROPER NO. TWELVE', 750, 12, 1012400.0, 'IRISH WHISKIES', 395, 'PROXIMO');
INSERT INTO public.dim_product VALUES (135, 19066, 'JIM BEAM', 750, 12, 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS');
INSERT INTO public.dim_product VALUES (136, 15582, 'FINAGRENS IRISH WHISKEY', 750, 12, 1012400.0, 'IRISH WHISKIES', 380, 'PHILLIPS BEVERAGE');
INSERT INTO public.dim_product VALUES (137, 643, 'JOSE CUERVO ESPECIAL SILVER W/1L CLASSIC MARGARITA MIX', 750, 6, 1701100.0, 'TEMPORARY & SPECIALTY PACKAGES', 395, 'PROXIMO');


--
-- Data for Name: dim_ship_mode; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: dim_store; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.dim_store VALUES (1, 3731, 'WAL-MART 1241 / DAVENPORT', '5811 ELMORE AVE', '52807', 'DAVENPORT', 'SCOTT', 'POINT(-90.525525 41.580212)');
INSERT INTO public.dim_store VALUES (2, 2201, 'HAPPY''S WINE & SPIRITS WHOLESALE', '5925 UNIVERSITY AVE', '50613', 'CEDAR FALLS', NULL, 'POINT(-92.42851 42.51302)');
INSERT INTO public.dim_store VALUES (3, 3859, 'WAL-MART 0750 / INDEPENDENCE', '302 ENTERPRISE DR SW', '50644', 'INDEPENDENCE', 'BUCHANAN', 'POINT(-91.892924 42.450709)');
INSERT INTO public.dim_store VALUES (4, 3622, 'WAL-MART 1415 / SPIRIT LAKE', '2600 HWY 71', '51360', 'SPIRIT LAKE', NULL, 'POINT(-95.126499925 43.415723503)');
INSERT INTO public.dim_store VALUES (5, 4254, 'FAREWAY STORES #849 / EMMETSBURG', '2008  12TH ST', '50536', 'EMMETSBURG', 'PALO ALTO', NULL);
INSERT INTO public.dim_store VALUES (6, 2644, 'HY-VEE FORT DODGE WINE AND SPIRITS', '1511 2ND AVE NORTH', '50501', 'FORT DODGE', NULL, 'POINT(-94.1775684149999 42.5082341500001)');
INSERT INTO public.dim_store VALUES (7, 4910, 'PRIME MART #3 / WATERLOO', '1008 LAPORTE RD', '50702', 'WATERLOO', 'BLACK HAWK', 'POINT(-92.322988 42.47658)');
INSERT INTO public.dim_store VALUES (8, 5935, 'CASEY''S GENERAL STORE #2364 / URBANDALE', '3935 NW URBANDALE DR', '50322', 'URBANDALE', 'POLK', 'POINT(-93.756964 41.632801)');
INSERT INTO public.dim_store VALUES (9, 6053, 'CASEY''S GENERAL STORE #2307 / MELCHER-DALLAS', '101B SW A STREET', '50163', 'MELCHER-DALLAS', NULL, NULL);
INSERT INTO public.dim_store VALUES (10, 5845, 'CASEY''S GENERAL STORE #3827- ANKENY', '3605 NW IRVINEDALE DRIVE', '50023', 'ANKENY', NULL, 'POINT(-93.63896 41.7601)');
INSERT INTO public.dim_store VALUES (11, 4334, 'FAREWAY STORES #114 / DUBUQUE', '2050 JOHN F KENNEDY RD', '52001', 'DUBUQUE', 'DUBUQUE', NULL);
INSERT INTO public.dim_store VALUES (12, 4509, 'AJ''S LIQUOR II', '2515 CHAMBERLAIN', '50010', 'AMES', NULL, 'POINT(-93.65084 42.02144)');
INSERT INTO public.dim_store VALUES (13, 6229, 'BEER THIRTY STORM LAKE / STORM LAKE', '205 E 7TH STREET', '50588', 'STORM LAKE', 'BUENA VISTA', 'POINT(-95.198584 42.646794)');
INSERT INTO public.dim_store VALUES (14, 4678, 'FAREWAY STORES #124 / ADEL', '804 NILE KINNICK DR', '50003', 'ADEL', NULL, 'POINT(-94.016796 41.61025)');
INSERT INTO public.dim_store VALUES (15, 5102, 'WILKIE LIQUORS', '724 1ST  ST  SE', '52314', 'MOUNT VERNON', 'LINN', 'POINT(-91.410401 41.918328)');
INSERT INTO public.dim_store VALUES (16, 2558, 'HY-VEE FOOD STORE / MOUNT PLEASANT', '1700 E WASHINGTON', '52641', 'MOUNT PLEASANT', 'HENRY', 'POINT(-91.52888 40.962331)');
INSERT INTO public.dim_store VALUES (17, 4591, 'CASEY''S GENERAL STORE #3052 / CLARION', '222, CENTRAL AVE', '50525', 'CLARION', 'WRIGHT', 'POINT(-94.194823 42.504085)');
INSERT INTO public.dim_store VALUES (18, 4136, 'FAREWAY STORES #983 / GRIMES', '351 GATEWAY DR', '50111', 'GRIMES', 'POLK', NULL);
INSERT INTO public.dim_store VALUES (19, 5877, 'CASEY''S GENERAL STORE #1659 / ANKENY', '302 S ANKENY BLVD', '50023', 'ANKENY', NULL, 'POINT(-93.60078 41.72912)');
INSERT INTO public.dim_store VALUES (20, 5176, 'SMOKIN'' JOE''S #15 TOBACCO AND LIQUOR OUTLET', '455 EDGEWOOD RD NW', '52405', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.715903 41.97805)');
INSERT INTO public.dim_store VALUES (21, 4517, 'CASEY''S GENERAL STORE #2767 / CEDAR RAPIDS', '3434 1ST AVE NE', '52402', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.635028 42.013063)');
INSERT INTO public.dim_store VALUES (22, 2623, 'HY-VEE FOOD STORE #4 / SIOUX CITY', '2827 HAMILTON BLVD', '51104', 'SIOUX CITY', 'WOODBURY', 'POINT(-96.417783 42.519886)');
INSERT INTO public.dim_store VALUES (23, 2658, 'HY-VEE FOOD STORE / MOUNT AYR', '201 N FILLMORE ST', '50854', 'MOUNT AYR', NULL, 'POINT(-94.238795 40.715937)');
INSERT INTO public.dim_store VALUES (24, 3592, 'WAL-MART 0886 / FORT DODGE', '3036 1ST AVE SOUTH', '50501', 'FORT DODGE', 'HARDIN', 'POINT(-94.153456 42.505334)');
INSERT INTO public.dim_store VALUES (25, 5040, 'WILTON EXPRESS', '1300 NICOLAUS ST', '52778', 'WILTON', 'MUSCATINE', 'POINT(-91.034817 41.589962)');
INSERT INTO public.dim_store VALUES (26, 4129, 'CYCLONE LIQUORS', '626 LINCOLN WAY', '50010', 'AMES', 'STORY', 'POINT(-93.618911 42.022854)');
INSERT INTO public.dim_store VALUES (27, 5916, 'ANOTHER ROUND / DEWITT', '622 S 6TH AVE', '52742', 'DEWITT', 'CLINTON', 'POINT(-90.539095 41.808535)');
INSERT INTO public.dim_store VALUES (28, 5597, 'LIQUOR TOBACCO & GAS', '1401 CENTRAL AVE', '52001', 'DUBUQUE', 'DUBUQUE', 'POINT(-90.66784 42.50649)');
INSERT INTO public.dim_store VALUES (29, 4369, 'KUM & GO #28 / NORWALK', '2992 SUNSET DR', '50211', 'NORWALK', 'WARREN', 'POINT(-93.674051 41.494857)');
INSERT INTO public.dim_store VALUES (30, 2675, 'HY-VEE #2 / CORALVILLE', '3285 CROSSPARK RD', '52241', 'CORALVILLE', NULL, 'POINT(-91.604094893 41.72215222)');
INSERT INTO public.dim_store VALUES (31, 2642, 'HY-VEE WINE AND SPIRITS / PELLA', '512 E OSKALOOSA', '50219', 'PELLA', 'MARION', 'POINT(-92.899277 41.396961)');
INSERT INTO public.dim_store VALUES (32, 2130, 'SYCAMORE CONVENIENCE', '617 SYCAMORE', '50703', 'WATERLOO', 'BLACK HAWK', 'POINT(-92.335358 42.497854)');
INSERT INTO public.dim_store VALUES (33, 3889, 'WAL-MART 1005 / WAVERLY', '700  29 ST SW', '50677', 'WAVERLY', 'BREMER', 'POINT(-92.478899 42.700321)');
INSERT INTO public.dim_store VALUES (34, 5397, 'CASEY''S GENERAL STORE # 2774/AMANA', '617 42ND AVE', '52203', 'AMANA', 'IOWA', 'POINT(-91.874686 41.801173)');
INSERT INTO public.dim_store VALUES (35, 3789, 'WAL-MART 1393 / OSKALOOSA', '2203 A AVENUE WEST', '52577', 'OSKALOOSA', 'MAHASKA', 'POINT(-92.669924 41.298516)');
INSERT INTO public.dim_store VALUES (36, 4730, 'WALGREENS #05944 / JOHNSTON', '6200 MERLE HAY RD', '50131', 'JOHNSTON', 'POLK', 'POINT(-93.697684 41.673355)');
INSERT INTO public.dim_store VALUES (37, 4937, 'ROCSTOP', '1310 W SHERIDAN AVE', '51601', 'SHENANDOAH', 'PAGE', 'POINT(-95.38464 40.765869)');
INSERT INTO public.dim_store VALUES (38, 5302, 'YESWAY STORE # 10034/ BELMOND', '112 RIVER AVE S', '50421', 'BELMOND', 'WRIGHT', 'POINT(-93.616821 42.84535)');
INSERT INTO public.dim_store VALUES (39, 4182, 'FAREWAY STORES #008 / DYERSVILLE', '1207  12TH AVE SE', '52040', 'DYERSVILLE', 'DUBUQUE', 'POINT(-91.111904 42.475277)');
INSERT INTO public.dim_store VALUES (40, 3742, 'WAL-MART 1625 / LEMARS', '1111 HOLTON DR', '51031', 'LE MARS', 'PLYMOUTH', 'POINT(-96.185499 42.780675)');
INSERT INTO public.dim_store VALUES (41, 2651, 'HY-VEE / WAVERLY', '1311 4 STREET SW', '50677', 'WAVERLY', 'BREMER', 'POINT(-92.475403 42.712263)');
INSERT INTO public.dim_store VALUES (42, 2594, 'HY-VEE FOOD STORE / SIOUX CITY', '4500 SERGEANT ROAD', '51106', 'SIOUX CITY', 'WOODBURY', 'POINT(-96.346969 42.447396)');
INSERT INTO public.dim_store VALUES (43, 3385, 'SAM''S CLUB 8162 / CEDAR RAPIDS', '2605 BLAIRS FERRY RD NE', '52402', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.67969 42.031819)');
INSERT INTO public.dim_store VALUES (44, 3811, 'WAL-MART 1431 / KEOKUK', '300 NORTH PARK DR', '52632', 'KEOKUK', 'LEE', 'POINT(-91.407263 40.418589)');
INSERT INTO public.dim_store VALUES (45, 2665, 'HY-VEE / WAUKEE', '1005 E HICKMAN RD', '50263', 'WAUKEE', NULL, 'POINT(-93.85433 41.61507)');
INSERT INTO public.dim_store VALUES (46, 3757, 'WAL-MART 3590 / SIOUX CITY', '3101 FLOYD BLVD', '51108', 'SIOUX CITY', 'WOODBURY', 'POINT(-96.37287 42.530454)');
INSERT INTO public.dim_store VALUES (47, 2603, 'HY-VEE WINE AND SPIRITS / BETTENDORF', '2890 DEVILS GLEN ROAD', '52722', 'BETTENDORF', 'SCOTT', 'POINT(-90.483753 41.552389)');
INSERT INTO public.dim_store VALUES (48, 5327, 'MEGA SAVER', '3540 W BROADWAY', '51501', 'COUNCIL BLUFFS', 'POTTAWATTAMIE', 'POINT(-95.903766 41.261908)');
INSERT INTO public.dim_store VALUES (49, 2502, 'HY-VEE WINE AND SPIRITS (1022) / ANKENY', '410 NORTH ANKENY BLVD', '50021', 'ANKENY', NULL, 'POINT(-93.60044 41.73464)');
INSERT INTO public.dim_store VALUES (50, 2643, 'HY-VEE WINE AND SPIRITS / WATERLOO', '2126 KIMBALL AVE', '50701', 'WATERLOO', 'BLACK HAWK', NULL);
INSERT INTO public.dim_store VALUES (51, 3632, 'WAL-MART 2004 / DUBUQUE', '4200 DODGE ST', '52003', 'DUBUQUE', NULL, 'POINT(-90.73647 42.489179)');
INSERT INTO public.dim_store VALUES (52, 5428, 'CASEY''S GENERAL STORE # 2789/ CEDAR RAPIDS', '888 VERNON VALLEY DRIVE SE', '52403', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.553516 41.977177)');
INSERT INTO public.dim_store VALUES (53, 4857, 'WESTLAND FAST BREAK', '1108 W AGENCY RD', '52655', 'WEST BURLINGTON', 'DES MOINES', 'POINT(-91.169516 40.811817)');
INSERT INTO public.dim_store VALUES (54, 4674, 'KUM & GO #227 / AMES', '2108 ISAAC NEWTON DR', '50010', 'AMES', 'STORY', 'POINT(-93.585891 42.009586)');
INSERT INTO public.dim_store VALUES (55, 2549, 'HY-VEE FOOD STORE / INDIANOLA', '910 N JEFFERSON', '50125', 'INDIANOLA', NULL, NULL);
INSERT INTO public.dim_store VALUES (56, 5858, 'TAYLOR QUIK PIK - SHELBY', '12 EAST STREET', '51570', 'SHELBY', NULL, 'POINT(-95.45117 41.501)');
INSERT INTO public.dim_store VALUES (57, 2568, 'HY-VEE FOOD STORE #4 / CEDAR RAPIDS', '1556 FIRST AVENUE NE', '52402', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.650755 41.988967)');
INSERT INTO public.dim_store VALUES (58, 3833, 'WAL-MART 3394 / ATLANTIC', '1905 EAST 7TH ST', '50022', 'ATLANTIC', 'CASS', 'POINT(-94.98571 41.403853)');
INSERT INTO public.dim_store VALUES (59, 5301, 'YESWAY STORE # 10012/ OTTUMWA', '2508 COURT ST N', '52501', 'OTTUMWA', 'WAPELLO', 'POINT(-92.409169 41.051858)');
INSERT INTO public.dim_store VALUES (60, 2635, 'HY-VEE #4 / DAVENPORT', '4064 E 53RD ST', '52807', 'DAVENPORT', 'SCOTT', 'POINT(-90.513769 41.574973)');
INSERT INTO public.dim_store VALUES (61, 2614, 'HY-VEE #3 FOOD & DRUGSTORE / DAVENPORT', '1823 E KIMBERLY RD', '52807', 'DAVENPORT', 'SCOTT', 'POINT(-90.548919 41.556781)');
INSERT INTO public.dim_store VALUES (244, 2478, 'PRAIRIE MEADOWS', 'ONE PRAIRIE MEADOWS DRIVE', '50009', 'ALTOONA', 'POLK', NULL);
INSERT INTO public.dim_store VALUES (62, 4657, 'CASEY''S GENERAL STORE #2526 / WELLSBURG', '308 N WASHINGTON', '50680', 'WELLSBURG', 'GRUNDY', 'POINT(-92.925287 42.43855)');
INSERT INTO public.dim_store VALUES (63, 4491, 'CASEY''S GENERAL STORE #2772 / CEDAR RAPIDS', '3349 MT VERNON RD SE', '52403', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.619027 41.976807)');
INSERT INTO public.dim_store VALUES (64, 2285, 'JOHN''S GROCERY', '401 EAST MARKET ST', '52240', 'IOWA CITY', NULL, 'POINT(-91.52984 41.6636)');
INSERT INTO public.dim_store VALUES (65, 3949, 'WAL-MART 0751 / PELLA', '1650 WASHINGTON ST', '50219', 'PELLA', NULL, 'POINT(-92.933577976 41.412726008)');
INSERT INTO public.dim_store VALUES (66, 5057, 'KUM & GO #535 / DES MOINES', '4960 E BROADWAY AVE', '50317', 'DES MOINES', 'POLK', NULL);
INSERT INTO public.dim_store VALUES (67, 3990, 'CORK AND BOTTLE / OSKALOOSA', '309 A AVE WEST', '52577', 'OSKALOOSA', 'MAHASKA', 'POINT(-92.648153 41.296228)');
INSERT INTO public.dim_store VALUES (68, 5444, 'MARSHALL BEER WINE SPIRITS', '11 N 3RD AVE', '50158', 'MARSHALLTOWN', 'MARSHALL', 'POINT(-92.908013 42.050021)');
INSERT INTO public.dim_store VALUES (69, 5620, 'CASEY''S GENERAL STORE #2874 / RICEVILLE', '208 W MAIN ST', '50466', 'RICEVILLE', NULL, 'POINT(-92.55645 43.36381)');
INSERT INTO public.dim_store VALUES (70, 2626, 'HY-VEE DRUGSTORE / UNIVERSITY / DSM', '4100 UNIVERSITY AVE', '50311', 'DES MOINES', 'POLK', 'POINT(-93.673222 41.600361)');
INSERT INTO public.dim_store VALUES (71, 5246, 'CASEY''S GENERAL STORE #3476 / FOREST', '1132 HWY  69 SOUTH', '50436', 'FOREST CITY', NULL, 'POINT(-93.63441 43.25574)');
INSERT INTO public.dim_store VALUES (72, 4805, 'LIQUOR TOBACCO & GROCERY / FORT DODGE', '902 1ST AVE N', '50501', 'FORT DODGE', 'WEBSTER', 'POINT(-94.186138 42.506332)');
INSERT INTO public.dim_store VALUES (73, 2548, 'HY-VEE FOOD STORE / ALTOONA', '100 8TH STREET SW', '50009', 'ALTOONA', 'POLK', 'POINT(-93.465301 41.644041)');
INSERT INTO public.dim_store VALUES (74, 4503, 'CASEY''S GENERAL STORE #38 / TREYNOR', '102 W MAIN ST', '51575', 'TREYNOR', 'POTTAWATTAMIE', 'POINT(-95.617322 41.232472)');
INSERT INTO public.dim_store VALUES (75, 4566, 'KUM & GO #508 / CEDAR RAPIDS', '30 FOUR OAKS DR SW', '52404', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.658073 41.923446)');
INSERT INTO public.dim_store VALUES (76, 3942, 'TWIN TOWN LIQUOR', '104 HIGHWAY 30 WEST', '52342', 'TOLEDO', 'TAMA', 'POINT(-92.579446 41.985985)');
INSERT INTO public.dim_store VALUES (77, 2535, 'HY-VEE FOOD STORE #1 / WDM', '1700 VALLEY WEST DR', '50265', 'WEST DES MOINES', 'POLK', NULL);
INSERT INTO public.dim_store VALUES (78, 5339, 'PRIME STAR', '395 WESTERN AVENUE', '52301', 'MARENGO', 'IOWA', 'POINT(-92.074374 41.792953)');
INSERT INTO public.dim_store VALUES (79, 2618, 'HY-VEE DRUGSTORE #6 / CEDAR RAPIDS', '505 BOYSON RD NE', '52402', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.63913 42.04671)');
INSERT INTO public.dim_store VALUES (80, 2518, 'HY-VEE WINE AND SPIRITS / RED OAK', '1607 NORTH BROADWAY', '51566', 'RED OAK', 'MONTGOMERY', 'POINT(-95.83539 41.279189)');
INSERT INTO public.dim_store VALUES (81, 2566, 'HY-VEE FOOD STORE / KNOXVILLE', '813 N LINCOLN STE 1', '50138', 'KNOXVILLE', 'MARION', NULL);
INSERT INTO public.dim_store VALUES (82, 4993, 'SITE FOOD MART', '1301, MAIN ST', '52632', 'KEOKUK', NULL, 'POINT(-91.390063 40.402224)');
INSERT INTO public.dim_store VALUES (83, 4236, 'FAREWAY STORES #551 / EAGLE GROVE', '205 NW  1ST ST', '50533', 'EAGLE GROVE', 'WRIGHT', 'POINT(-93.903801 42.665165)');
INSERT INTO public.dim_store VALUES (84, 3805, 'WASHINGTON STREET MINI MART', '1601 WASHINGTON ST', '52804', 'DAVENPORT', 'SCOTT', 'POINT(-90.596253 41.535982)');
INSERT INTO public.dim_store VALUES (85, 3877, 'TARGET STORE T-2041 / DES MOINES', '5901 DOUGLAS AVE', '50322', 'DES MOINES', 'POLK', 'POINT(-93.699818 41.62953)');
INSERT INTO public.dim_store VALUES (86, 5359, 'FAREWAY STORES #168/ PEOSTA', '8400 NICC DRIVE', '52068', 'PEOSTA', 'DUBUQUE', NULL);
INSERT INTO public.dim_store VALUES (87, 2527, 'HY-VEE FOOD STORE #5 / DES MOINES', '1107 SE ARMY POST RD', '50315', 'DES MOINES', 'POLK', 'POINT(-93.602372 41.526289)');
INSERT INTO public.dim_store VALUES (88, 4575, 'CASEY''S GENERAL STORE #2304 / SLATER', '200 6TH AVE', '50244', 'SLATER', NULL, 'POINT(-93.679675 41.877859)');
INSERT INTO public.dim_store VALUES (89, 2590, 'HY-VEE FOOD STORE #5 / CEDAR RAPIDS', '3235 OAKLAND ROAD NE', '52402', 'CEDAR RAPIDS', NULL, 'POINT(-91.658111 42.010962)');
INSERT INTO public.dim_store VALUES (90, 2553, 'HY-VEE FOOD STORE / CRESTON', '600 SHELDON', '50801', 'CRESTON', 'UNION', 'POINT(-94.372552 41.051462)');
INSERT INTO public.dim_store VALUES (91, 5737, 'SUPER STOP & SHOP / BALDWIN', '5358 HWY 64', '52207', 'BALDWIN', 'JACKSON', 'POINT(-90.834314 42.073361)');
INSERT INTO public.dim_store VALUES (92, 5530, 'YESWAY #1148 / MARSHALLTOWN', '1701 IOWA AVE E', '50158', 'MARSHALLTOWN', 'MARSHALL', 'POINT(-92.88592 42.006852)');
INSERT INTO public.dim_store VALUES (93, 5988, 'CASEY''S GENERAL STORE #1527 / GRINNELL', '312 WEST ST', '50112', 'GRINNELL', 'POWESHIEK', 'POINT(-92.727347 41.73523)');
INSERT INTO public.dim_store VALUES (94, 5421, 'YESWAY # 1009/ HARLAN', '618 DURANT STREET', '51537', 'HARLAN', NULL, 'POINT(-95.318509971 41.657070011)');
INSERT INTO public.dim_store VALUES (95, 5096, 'WALGREENS #11710 / NORTH LIBERTY', '625 PACHA PARKWAY', '52317', 'NORTH LIBERTY', 'JOHNSON', 'POINT(-91.606273 41.752793)');
INSERT INTO public.dim_store VALUES (96, 4004, 'WAL-MART 4256 / AMES', '534 S DUFF AVE', '50010', 'AMES', 'STORY', 'POINT(-93.610343 42.017115)');
INSERT INTO public.dim_store VALUES (97, 5353, 'NEW STAR / PELLA', '977 198TH PL.', '50219', 'PELLA', 'MARION', 'POINT(-92.953534 41.381055)');
INSERT INTO public.dim_store VALUES (98, 2629, 'HY-VEE FOOD STORE #2 / COUNCIL BLUFFS', '1745 MADISON AVE', '51503', 'COUNCIL BLUFFS', 'POTTAWATTAMIE', 'POINT(-95.825137 41.242732)');
INSERT INTO public.dim_store VALUES (99, 2572, 'HY-VEE FOOD STORE / CEDAR FALLS', '6301 UNIVERSITY', '50613', 'CEDAR FALLS', 'BLACK HAWK', 'POINT(-92.435236 42.512789)');
INSERT INTO public.dim_store VALUES (100, 3562, 'WAL-MART 0797 / W BURLINGTON', '324 WEST AGENCY RD', '52655', 'WEST BURLINGTON', 'DES MOINES', 'POINT(-91.158407 40.813125)');
INSERT INTO public.dim_store VALUES (101, 4255, 'FAREWAY STORES #058 / ORANGE CITY', '512  8TH SE', '51041', 'ORANGE CITY', 'SIOUX', NULL);
INSERT INTO public.dim_store VALUES (102, 3663, 'WAL-MART 1496 / WATERLOO', '1334 FLAMMANG DR', '50702', 'WATERLOO', 'BLACK HAWK', 'POINT(-92.330801 42.460238)');
INSERT INTO public.dim_store VALUES (103, 2595, 'HY-VEE WINE AND SPIRITS / DENISON', '1620  4TH AVE, SOUTH', '51442', 'DENISON', 'CRAWFORD', 'POINT(-95.348601 42.012395)');
INSERT INTO public.dim_store VALUES (104, 4944, 'JIFFY EXPRESS / MARTENSDALE', '290, HWY 28', '50160', 'MARTENSDALE', 'MARSHALL', 'POINT(-93.737459 41.373366)');
INSERT INTO public.dim_store VALUES (105, 3888, 'WAL-MART 0647 / GRINNELL', '415 INDUSTRIAL AVE', '50112', 'GRINNELL', 'POWESHIEK', 'POINT(-92.730259 41.720919)');
INSERT INTO public.dim_store VALUES (106, 4728, 'WALGREENS #05077 / IOWA CITY', '2214 MUSCATINE AVE', '52240', 'IOWA CITY', 'JOHNSON', 'POINT(-91.502717 41.649538)');
INSERT INTO public.dim_store VALUES (107, 5073, 'WILLIAMS BOULEVARD SERVICE, INC.', '2601, WILLIAMS BLVD SW', '52404', 'CEDAR RAPIDS', NULL, 'POINT(-91.7069 41.96458)');
INSERT INTO public.dim_store VALUES (108, 5816, 'CASEY''S GENERAL STORE #2916 / ALTOONA', '170 36TH AVE SW', '50009', 'ALTOONA', NULL, 'POINT(-93.50931 41.64919)');
INSERT INTO public.dim_store VALUES (109, 3831, 'THE MARKET OF MADRID', '301 ANNEX RD', '50156', 'MADRID', 'BOONE', 'POINT(-93.815365 41.87894)');
INSERT INTO public.dim_store VALUES (110, 4660, 'HILL BROTHERS JIFFY MART / CEDAR RAPIDS', '1904, MT VERNON RD SE', '52403', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.642557 41.977226)');
INSERT INTO public.dim_store VALUES (111, 4505, 'CASEY''S GENERAL STORE #2816 / JOHNSTON', '6417 NORTHGLEN DR', '50131', 'JOHNSTON', NULL, 'POINT(-93.70535596 41.688044999)');
INSERT INTO public.dim_store VALUES (112, 5934, 'CITY LIQUOR / IOWA CITY', '425 S GILBERT ST', '52240', 'IOWA CITY', 'JOHNSON', 'POINT(-91.530225 41.656031)');
INSERT INTO public.dim_store VALUES (113, 4774, 'CASEY''S GENERAL STORE #3034 / ESTHERVILLE', '1615, CENTRAL AVE', '51334', 'ESTHERVILLE', 'EMMET', 'POINT(-94.822033 43.402229)');
INSERT INTO public.dim_store VALUES (114, 2587, 'HY-VEE FOOD STORE / JOHNSTON', '5750 MERLE HAY ROAD', '50131', 'JOHNSTON', 'POLK', 'POINT(-93.697731 41.665172)');
INSERT INTO public.dim_store VALUES (115, 10097, 'CASEY''S #6127 / COUNCIL BLUFFS', '2711 SOUTH 24TH STREET', '51501', 'COUNCIL BLUFFS', NULL, 'POINT(-95.878434012 41.234538984)');
INSERT INTO public.dim_store VALUES (116, 4131, 'FAREWAY STORES #933 / URBANDALE', '8450 MEREDITH DR', '50322', 'URBANDALE', 'POLK', 'POINT(-93.734312 41.643829)');
INSERT INTO public.dim_store VALUES (117, 2677, 'HY-VEE FAST & FRESH EXPRESS / CENTERVILLE', '607 N 18TH ST', '52544', 'CENTERVILLE', NULL, 'POINT(-92.867967 40.737617)');
INSERT INTO public.dim_store VALUES (118, 4373, 'KUM & GO #74 / WEST DES MOINES', '141 S JORDAN CREEK PKWY', '50266', 'WEST DES MOINES', 'POLK', 'POINT(-93.809458 41.567246)');
INSERT INTO public.dim_store VALUES (119, 4315, 'FAREWAY STORES #554 / WASHINGTON', '301 NORTH MARION AVE', '52353', 'WASHINGTON', 'WASHINGTON', 'POINT(-91.692985 41.301967)');
INSERT INTO public.dim_store VALUES (120, 6242, 'WALL TO WALL WINE AND SPIRITS / WEST DES MOINES', '375 SOUTH JORDAN CREEK PARKWAY', '50266', 'WEST DES MOINES', NULL, 'POINT(-93.80947 41.56317)');
INSERT INTO public.dim_store VALUES (121, 2696, 'HY-VEE C-STORE / SE ARMY POST', '1113 SE ARMY POST RD', '50315', 'DES MOINES', 'POLK', 'POINT(-93.600993 41.526276)');
INSERT INTO public.dim_store VALUES (122, 5028, 'MIDTOWN LIQUOR', '1100 E 5TH ST', '50588', 'STORM LAKE', NULL, 'POINT(-95.186938 42.644563)');
INSERT INTO public.dim_store VALUES (123, 4197, 'FAREWAY STORES #014 / SERGEANT BLUFF', '700  1ST ST', '51054', 'SERGEANT BLUFF', 'WOODBURY', 'POINT(-96.353078 42.400504)');
INSERT INTO public.dim_store VALUES (124, 4752, 'GASLAND / BURLINGTON', '1003 SUMMER ST', '52655', 'BURLINGTON', 'DES MOINES', NULL);
INSERT INTO public.dim_store VALUES (125, 2573, 'HY-VEE FOOD STORE / MUSCATINE', '2400 2ND AVE', '52761', 'MUSCATINE', 'MUSCATINE', 'POINT(-91.035301 41.450849)');
INSERT INTO public.dim_store VALUES (126, 2507, 'HY-VEE FOOD STORE #1 / BURLINGTON', '939 ANGULAR', '52601', 'BURLINGTON', 'DES MOINES', 'POINT(-91.110752 40.801889)');
INSERT INTO public.dim_store VALUES (127, 5691, 'LOGAN AVE CONVENIENCE STORE / WATERLOO', '735 LOGAN AVE', '50703', 'WATERLOO', 'BLACK HAWK', 'POINT(-92.337744 42.510453)');
INSERT INTO public.dim_store VALUES (128, 4573, 'CASEY''S GENERAL STORE #1330 / HAMBURG', '1211 WASHINGTON ST', '51640', 'HAMBURG', 'FREMONT', 'POINT(-95.654604 40.605217)');
INSERT INTO public.dim_store VALUES (129, 2689, 'HY-VEE C-STORE - DOUGLAS', '8607 DOUGLAS AVE', '50322', 'URBANDALE', NULL, 'POINT(-93.736831 41.629333)');
INSERT INTO public.dim_store VALUES (130, 3871, 'TARGET STORE T-0069 / WDM', '1800  35TH ST', '50266', 'WEST DES MOINES', 'POLK', 'POINT(-93.751998 41.598813)');
INSERT INTO public.dim_store VALUES (131, 6328, 'BEST DEALS / RAYMOND', '101 COMMERCIAL STREET', '50667', 'RAYMOND', NULL, 'POINT(-92.219401 42.466286)');
INSERT INTO public.dim_store VALUES (132, 4982, 'KIMMES COUNTRY STORE ALTA 05', '101 E  HWY 7', '51002', 'ALTA', 'BUENA VISTA', 'POINT(-95.303734 42.675619)');
INSERT INTO public.dim_store VALUES (133, 4854, 'CASEY''S GENERAL STORE #3029 / ARMSTRONG', '307, S 4TH AVE', '50514', 'ARMSTRONG', NULL, 'POINT(-94.48294 43.39274)');
INSERT INTO public.dim_store VALUES (134, 5849, 'SUPER QUICK STOP - COUNCIL BLUFFS', '2800 TWIN CITY DR. SUITE 10', '51501', 'COUNCIL BLUFFS', 'POTTAWATTAMIE', 'POINT(-95.889605 41.216413)');
INSERT INTO public.dim_store VALUES (135, 5780, 'CASEY''S GENERAL STORE #2630 / CEDAR FALLS', '5226 UNIVERSITY AVE', '50613', 'CEDAR FALLS', 'BLACK HAWK', 'POINT(-92.420894 42.509791)');
INSERT INTO public.dim_store VALUES (136, 9001, 'CEDAR RIDGE VINEYARDS', '1441 MARAK RD NW', '52338', 'SWISHER', NULL, 'POINT(-91.67744 41.83213)');
INSERT INTO public.dim_store VALUES (137, 6190, 'HAWKS LIQUOR & TOBACCO / CORALVILLE', '2425 2ND STREET', '52241', 'CORALVILLE', NULL, 'POINT(-91.600443903 41.684719562)');
INSERT INTO public.dim_store VALUES (138, 5126, 'PRICE CHOPPER  /  MERLE HAY #1315', '4343 MERLE HAY RD', '50310', 'DES MOINES', 'POLK', 'POINT(-93.697647 41.637408)');
INSERT INTO public.dim_store VALUES (139, 3629, 'WAL-MART 1965 / COUNCIL BLUFFS', '3200 MANAWA DR', '51503', 'COUNCIL BLUFFS', 'POTTAWATTAMIE', NULL);
INSERT INTO public.dim_store VALUES (140, 2517, 'HY-VEE FOOD STORE #1 (1449) / NEWTON', '1501 FIRST AVENUE EAST', '50208', 'NEWTON', NULL, 'POINT(-93.033984961 41.696758993)');
INSERT INTO public.dim_store VALUES (141, 5269, 'LEFTY''S CONVENIENCE STORE INC', '105 S MAIN AVE', '52202', 'ALBURNETT', NULL, 'POINT(-91.618537 42.148)');
INSERT INTO public.dim_store VALUES (142, 4524, 'CASEY''S GENERAL STORE #1139 / NORA SPRINGS', '14 E CONGRESS', '50458', 'NORA SPRINGS', NULL, 'POINT(-93.005225 43.142731)');
INSERT INTO public.dim_store VALUES (143, 4137, 'FAREWAY STORES #989 / WAUKEE', '200 SE LAUREL ST', '50263', 'WAUKEE', 'DALLAS', 'POINT(-93.86786 41.614033)');
INSERT INTO public.dim_store VALUES (144, 5415, 'PRIME MART 7 / WATERLOO', '1309 LAFAYETTE ST', '50703', 'WATERLOO', 'BLACK HAWK', 'POINT(-92.3272 42.494092)');
INSERT INTO public.dim_store VALUES (145, 3456, 'QUICK SHOP / CLEAR LAKE', '904 N 8TH ST', '50428', 'CLEARLAKE', 'CERRO GORDO', 'POINT(-93.378772 43.142868)');
INSERT INTO public.dim_store VALUES (146, 2190, 'CENTRAL CITY LIQUOR, INC.', '1460 2ND AVE', '50314', 'DES MOINES', 'POLK', 'POINT(-93.619788 41.605706)');
INSERT INTO public.dim_store VALUES (147, 6031, 'CASEY''S GENERAL STORE #2846 / MAQUOKETA', '104 WESTGATE DR', '52060', 'MAQUOKETA', NULL, 'POINT(-90.681439969 42.068018002)');
INSERT INTO public.dim_store VALUES (148, 5726, 'EHLINGER''S VINTON EXPRESS', '310 K AVENUE SOUTH', '52349', 'VINTON', 'BENTON', 'POINT(-92.037532 42.168297)');
INSERT INTO public.dim_store VALUES (149, 4203, 'LIQUOR AND TOBACCO OUTLET /', '620 W BREMER AVE', '50677', 'WAVERLY', 'BREMER', 'POINT(-92.47898 42.725694)');
INSERT INTO public.dim_store VALUES (150, 2524, 'HY-VEE FOOD STORE / DUBUQUE', '3500 DODGE ST', '52001', 'DUBUQUE', 'DUBUQUE', NULL);
INSERT INTO public.dim_store VALUES (151, 4715, 'WALGREENS #06678 / WEST DES MOINES', '1999 GRAND AVE', '50265', 'WEST DES MOINES', 'POLK', 'POINT(-93.731469 41.571398)');
INSERT INTO public.dim_store VALUES (152, 4819, 'SUPER STOP 2 / ALTOONA', '2635 ADVENTURELAND DR', '50009', 'ALTOONA', 'POLK', 'POINT(-93.494642 41.65854)');
INSERT INTO public.dim_store VALUES (153, 5624, 'CASEY''S GENERAL STORE #1065 / ASBURY', '5505 ASBURY RD', '52002', 'DUBUQUE', 'DUBUQUE', 'POINT(-90.758554 42.510488)');
INSERT INTO public.dim_store VALUES (154, 2501, 'HY-VEE  #2 (1018) / AMES', '640 LINCOLNWAY', '50010', 'AMES', NULL, 'POINT(-93.619668015 42.020044011)');
INSERT INTO public.dim_store VALUES (155, 5445, 'CASEY''S GENERAL STORE # 2781/ IOWA CITY', '1410 WILLOW CREEK DR.', '52246', 'IOWA CITY', NULL, 'POINT(-91.560034161 41.641961337)');
INSERT INTO public.dim_store VALUES (156, 2597, 'HY-VEE FOOD STORE / CHEROKEE', '1300 N. SECOND', '51012', 'CHEROKEE', NULL, 'POINT(-95.55262 42.76552)');
INSERT INTO public.dim_store VALUES (157, 2506, 'HY-VEE #1044 / BURLINGTON', '3140 AGENCY', '52601', 'BURLINGTON', 'DES MOINES', 'POINT(-91.136655 40.814666)');
INSERT INTO public.dim_store VALUES (158, 2561, 'HY-VEE FOOD STORE (1148) / FLEUR / DSM', '4605 FLEUR DRIVE', '50321', 'DES MOINES', NULL, 'POINT(-93.64495 41.54275)');
INSERT INTO public.dim_store VALUES (159, 2505, 'HY-VEE WINE AND SPIRITS / BOONE', '1111  8TH ST', '50036', 'BOONE', 'BOONE', 'POINT(-93.876107 42.063831)');
INSERT INTO public.dim_store VALUES (160, 5280, 'YESWAY STORE # 10011/ MASON CITY', '1920 FEDERAL AVE S', '50401', 'MASON CITY', 'CERRO GORDO', 'POINT(-93.201072 43.133204)');
INSERT INTO public.dim_store VALUES (161, 4501, 'KUM & GO #134 / FAIRFIELD', '1601 W BURLINGTON AVE', '52556', 'FAIRFIELD', 'JEFFERSON', 'POINT(-91.981752 41.006447)');
INSERT INTO public.dim_store VALUES (162, 2528, 'HY-VEE FOOD STORE #3 / DES MOINES', '3221 SE 14TH ST', '50315', 'DES MOINES', 'POLK', NULL);
INSERT INTO public.dim_store VALUES (163, 6283, 'KIMMES CARROLL COUNTRY STORE 1 / CARROLL', '1511 US 71', '51401', 'CARROLL', 'CARROLL', 'POINT(-94.87861 42.075224)');
INSERT INTO public.dim_store VALUES (164, 4091, 'FAREWAY STORES #705 / CLEAR LAKE', '910 HWY 18 W', '50428', 'CLEAR LAKE', 'CERRO GORDO', 'POINT(-93.613385 43.105949)');
INSERT INTO public.dim_store VALUES (165, 3651, 'WAL-MART 1491 / INDIANOLA', '1500 NORTH JEFFERSON', '50125', 'INDIANOLA', 'WARREN', NULL);
INSERT INTO public.dim_store VALUES (166, 4382, 'KUM & GO #8 / 8TH ST / WDM', '1293 8TH ST.', '50265', 'WEST DES MOINES', 'POLK', 'POINT(-93.71325 41.590709)');
INSERT INTO public.dim_store VALUES (167, 4001, 'WAL-MART 1787 / CARROLL', '2014 KITTY HAWK AVE', '51401', 'CARROLL', 'CARROLL', 'POINT(-94.893501 42.081312)');
INSERT INTO public.dim_store VALUES (168, 5296, 'YESWAY STORE # 10021/ WEBSTER CITY', '1102 2ND ST', '50595', 'WEBSTER CITY', 'HAMILTON', 'POINT(-93.831461 42.469524)');
INSERT INTO public.dim_store VALUES (169, 5153, 'OAK STREET STATION LLC', '2403 US HWY 18', '51240', 'INWOOD', 'LYON', NULL);
INSERT INTO public.dim_store VALUES (170, 6027, 'EDDYVILLE TRAVEL PLAZA BP', '500 S MERINO AVE', '52553', 'EDDYVILLE', 'WAPELLO', 'POINT(-92.628767 41.154584)');
INSERT INTO public.dim_store VALUES (171, 4157, 'FAREWAY STORES #993 / NORTH LIBERTY', '615 WESTWOOD DR   P.O BOX 96', '52317', 'NORTH LIBERTY', 'JOHNSON', 'POINT(-91.608385 41.741097)');
INSERT INTO public.dim_store VALUES (172, 4781, 'CASEY''S GENERAL STORE #3079 / EARLY', '2245, US HWY 71', '50535', 'EARLY', NULL, 'POINT(-95.14876 42.47362)');
INSERT INTO public.dim_store VALUES (173, 5489, 'CASEY''S GENERAL STORE #1550 / WINFIELD', '201 N LOCUST', '52659', 'WINFIELD', NULL, 'POINT(-91.43792 41.12993)');
INSERT INTO public.dim_store VALUES (174, 5725, 'EXPRESS LANE GAS & FOOD MART #79', '17948 GREAT RIVER RD', '52767', 'PLEASANT VALLEY', NULL, 'POINT(-90.42779 41.56774)');
INSERT INTO public.dim_store VALUES (175, 5698, 'CASEY''S #3746 / GRIMES', '1650 NE BEAVER BROOKE BLVD', '50111', 'GRIMES', 'POLK', NULL);
INSERT INTO public.dim_store VALUES (176, 5605, 'CASEY''S GENERAL STORE #1416 / NEW HAMPTON', '615 N LINN AVE', '50659', 'NEW HAMPTON', 'CHICKASAW', 'POINT(-92.317835 43.065235)');
INSERT INTO public.dim_store VALUES (177, 5431, 'BREW COFFEE WINE SPIRIT AND CIGARS', '346 PLYMOUTH ST SW', '51031', 'LE MARS', 'PLYMOUTH', 'POINT(-96.171858 42.793075)');
INSERT INTO public.dim_store VALUES (178, 3707, 'TARGET STORE T-1768 / CEDAR RAPIDS', '1030 BLAIRS FERRY RD', '52402', 'CEDAR RAPIDS', NULL, 'POINT(-91.65109 42.03521)');
INSERT INTO public.dim_store VALUES (179, 5129, 'CASH SAVER  /  FLEUR', '4121 FLEUR DR', '50321', 'DES MOINES', 'POLK', 'POINT(-93.64492 41.546838)');
INSERT INTO public.dim_store VALUES (180, 5230, 'POINT LIQUOR & TOBACCO', '3221, CENTER POINT RD NE', '52402', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.663629 42.01133)');
INSERT INTO public.dim_store VALUES (181, 4876, 'QUICK MART / HIAWATHA', '655, ROBBINS RD', '52233', 'HIAWATHA', 'LINN', 'POINT(-91.672961 42.044452)');
INSERT INTO public.dim_store VALUES (182, 5761, 'CASEY''S GENERAL STORE #1315 / ARNOLDS PARK', '357 HWY 71 S', '51331', 'ARNOLDS PARK', NULL, 'POINT(-95.13854 43.36305)');
INSERT INTO public.dim_store VALUES (183, 5513, 'RICHMOND & FERRY BP', '720 RICHMOND AVE', '52501', 'OTTUMWA', 'WAPELLO', 'POINT(-92.432517 41.007272)');
INSERT INTO public.dim_store VALUES (184, 2536, 'HY-VEE / PLEASANT HILL', '4815 MAPLE DRIVE', '50317', 'PLEASANT HILL', 'POLK', 'POINT(-93.519187 41.598109)');
INSERT INTO public.dim_store VALUES (185, 5378, 'CASEY''S GENERAL STORE # 2543/ ALBION', '201 S MAIN ST.', '50005', 'ALBION', 'MARSHALL', 'POINT(-92.990038 42.110344)');
INSERT INTO public.dim_store VALUES (186, 5859, 'LIQUOR TOBACCO & GROCERY - MASON CITY', '18 NORTH MONROE AVENUE', '50401', 'MASON CITY', 'CERRO GORDO', 'POINT(-93.208614 43.152301)');
INSERT INTO public.dim_store VALUES (187, 2606, 'HY-VEE WINE AND SPIRITS / HUMBOLDT', '1011  13TH ST NORTH', '50548', 'HUMBOLDT', 'HUMBOLDT', 'POINT(-94.227116 42.733221)');
INSERT INTO public.dim_store VALUES (188, 4795, 'WALGREENS #00359 / DES MOINES', '2545 E EUCLID AVE', '50317', 'DES MOINES', 'POLK', 'POINT(-93.568668 41.627702)');
INSERT INTO public.dim_store VALUES (189, 4726, 'WALGREENS #07454 / ANKENY', '901 N ANKENY BLVD', '50021', 'ANKENY', 'POLK', NULL);
INSERT INTO public.dim_store VALUES (190, 6116, 'TOBACCO OUTLET PLUS #561 / CEDAR FALLS', '4116 UNIVERSITY AVE  STE 104-105', '50613', 'CEDAR FALLS', 'BLACK HAWK', 'POINT(-92.407111 42.505909)');
INSERT INTO public.dim_store VALUES (191, 5446, 'PUMP N PAK', '1004 MAIN ST.', '51247', 'ROCK VALLEY', 'SIOUX', 'POINT(-96.294824 43.200164)');
INSERT INTO public.dim_store VALUES (192, 5646, 'IOWA SMOKE AND LIQUOR', '70 KIRKWOOD COURT SW', '52404', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.655473 41.921351)');
INSERT INTO public.dim_store VALUES (193, 4338, 'RANDHAWA''S TRAVEL CENTER', '1659D MARSHALLTOWN BLVD', '50162', 'MELBOURNE', 'MARSHALL', 'POINT(-93.100117 41.953843)');
INSERT INTO public.dim_store VALUES (194, 4291, 'FAREWAY STORES #597 / CRESTON', '105 E ADAMS ST', '50801', 'CRESTON', 'UNION', 'POINT(-94.237509 40.715722)');
INSERT INTO public.dim_store VALUES (195, 3830, 'WAL-MART 1435 / CRESTON', '806 LAUREL ST', '50801', 'CRESTON', 'UNION', 'POINT(-94.372786 41.047714)');
INSERT INTO public.dim_store VALUES (196, 2532, 'HY-VEE FOOD STORE #2 (1138) / DES MOINES', '2540 E EUCLID', '50317', 'DES MOINES', NULL, 'POINT(-93.56944 41.62835)');
INSERT INTO public.dim_store VALUES (197, 5077, 'WAL-MART 3150 / COUNCIL BLUFFS', '1800 N 16TH ST', '51501', 'COUNCIL BLUFFS', 'POTTAWATTAMIE', 'POINT(-95.867459 41.27737)');
INSERT INTO public.dim_store VALUES (198, 2544, 'HY-VEE FOOD STORE / MARSHALLTOWN', '802 SOUTH CENTER', '50158', 'MARSHALLTOWN', 'MARSHALL', 'POINT(-92.912817 42.039205)');
INSERT INTO public.dim_store VALUES (199, 4027, 'WAL-MART 1621 / CENTERVILLE', '23148 HWY 5', '52544', 'CENTERVILLE', 'APPANOOSE', 'POINT(-92.867849 40.70856)');
INSERT INTO public.dim_store VALUES (200, 4988, 'HAPPY''S WINE & SPIRITS', '5925 UNIVERSITY AVE', '50613', 'CEDAR FALLS', 'BLACK HAWK', 'POINT(-92.429331 42.512766)');
INSERT INTO public.dim_store VALUES (201, 5462, '7STAR LIQUOR & TOBACCO OUTLET', '502 E AVE NW', '52405', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.680323 41.977958)');
INSERT INTO public.dim_store VALUES (202, 2633, 'HY-VEE #3 / BDI / DES MOINES', '3221 SE 14TH ST', '50320', 'DES MOINES', 'POLK', 'POINT(-93.596754 41.554101)');
INSERT INTO public.dim_store VALUES (203, 5745, 'CASEY''S GENERAL STORE #3292', '1906 3RD AVE SE', '50644', 'INDEPENDENCE', NULL, 'POINT(-91.89032 42.45416)');
INSERT INTO public.dim_store VALUES (204, 2560, 'HY-VEE FOOD STORE / MARION', '3600 BUSINESS HWY 151 EAST', '52302', 'MARION', 'LINN', NULL);
INSERT INTO public.dim_store VALUES (205, 4200, 'FAREWAY STORES #019 / SIOUX CITY', '4016 INDIAN HILLS DR', '51108', 'SIOUX CITY', 'WOODBURY', 'POINT(-96.373252 42.538578)');
INSERT INTO public.dim_store VALUES (206, 4192, 'FAREWAY STORES #044 / BETTENDORF', '3800 BELMONT RD', '52722', 'BETTENDORF', 'SCOTT', NULL);
INSERT INTO public.dim_store VALUES (207, 2106, 'HILLSTREET NEWS AND TOBACCO', '2217 COLLEGE', '50613', 'CEDAR FALLS', 'BLACK HAWK', 'POINT(-92.455796 42.517182)');
INSERT INTO public.dim_store VALUES (208, 3790, 'WAL-MART 0784 / MT PLEASAN', '1045 N GRAND AVE', '52641', 'MT PLEASANT', 'HENRY', 'POINT(-91.539034 40.978416)');
INSERT INTO public.dim_store VALUES (209, 3670, 'WAL-MART 2827 / CORALVILLE', '2801 COMMERCE DR', '52241', 'CORALVILLE', 'JOHNSON', 'POINT(-91.610774 41.695806)');
INSERT INTO public.dim_store VALUES (210, 4929, 'CASEY''S GENERAL STORE #1680 / ADEL', '816 GREENE ST', '50003', 'ADEL', 'DALLAS', 'POINT(-94.018348 41.614408)');
INSERT INTO public.dim_store VALUES (211, 5075, 'PRONTO MARKET  / NEW SHARON', '202, S MAIN ST', '50207', 'NEW SHARON', 'MAHASKA', 'POINT(-92.651525 41.468516)');
INSERT INTO public.dim_store VALUES (212, 3980, 'WAL-MART 1721 / IOWA CITY', '919 HWY 1 WEST', '52246', 'IOWA CITY', NULL, 'POINT(-91.551315641 41.644087616)');
INSERT INTO public.dim_store VALUES (213, 5572, 'CASEY''S GENERAL STORE #2790 / CEDAR RAPIDS', '588 BOYSON RD NE #110', '52402', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.641223 42.046733)');
INSERT INTO public.dim_store VALUES (214, 5926, 'GOPUFF / IOWA CITY', '1907 STEVENS DR  UNITS C-E', '52240', 'IOWA CITY', 'JOHNSON', 'POINT(-91.534512 41.641762)');
INSERT INTO public.dim_store VALUES (215, 5581, 'CASEY''S GENERAL STORE #2488 / N ENGLISH', '504 S MAIN ST', '52316', 'NORTH ENGLISH', 'IOWA', 'POINT(-92.076463 41.51122)');
INSERT INTO public.dim_store VALUES (216, 2575, 'HY-VEE FOOD STORE #1 / WATERLOO', '2834 ANSBOROUGH AVE', '50702', 'WATERLOO', 'BLACK HAWK', 'POINT(-92.376624 42.471767)');
INSERT INTO public.dim_store VALUES (217, 6147, 'BANI''S / CEDAR FALLS', '2128 COLLEGE ST', '50613', 'CEDAR FALLS', 'BLACK HAWK', NULL);
INSERT INTO public.dim_store VALUES (218, 5831, 'CASEY''S GENERAL STORE #1828 / WEBSTER CITY', '1300 2ND ST', '50595', 'WEBSTER CITY', NULL, 'POINT(-93.835808967 42.469290007)');
INSERT INTO public.dim_store VALUES (219, 4077, 'XO FOOD AND LIQUOR', '428 FRANKLIN ST', '50703', 'WATERLOO', 'BLACK HAWK', 'POINT(-92.334641 42.501602)');
INSERT INTO public.dim_store VALUES (220, 2709, 'HY-VEE FAST AND FRESH - DUBUQUE', '2435 NW ARTERIAL', '52002', 'DUBUQUE', NULL, 'POINT(-90.742075998 42.517432013)');
INSERT INTO public.dim_store VALUES (221, 4405, 'KUM & GO #92 / ANKENY', '1025 E  1ST ST', '50021', 'ANKENY', 'POLK', 'POINT(-93.58166 41.731869)');
INSERT INTO public.dim_store VALUES (222, 5539, 'CASEY''S GENERAL STORE #1901 / DES MOINES', '2541 NW 66TH AVE', '50313', 'DES MOINES', 'POLK', 'POINT(-93.652641 41.680392)');
INSERT INTO public.dim_store VALUES (223, 10125, 'BREW #54 / CEDAR RAPIDS', '3301 J STREET SOUTHWEST', '52404', 'CEDAR RAPIDS', NULL, 'POINT(-91.666314179 41.94469594)');
INSERT INTO public.dim_store VALUES (224, 5582, 'CASEY''S GENERAL STORE #1398 / ROLAND', '201 E MAPLE', '50236', 'ROLAND', NULL, 'POINT(-93.500045 42.166382)');
INSERT INTO public.dim_store VALUES (225, 4180, 'SMOKIN'' JOE''S #10 TOBACCO AND LIQUOR OUTLET', '480 7TH AVE', '52302', 'MARION', 'LINN', 'POINT(-91.605094 42.033366)');
INSERT INTO public.dim_store VALUES (226, 4183, 'FAREWAY STORES #589 / DECORAH', '103 E MAIN', '52101', 'DECORAH', NULL, 'POINT(-91.78528 43.30329)');
INSERT INTO public.dim_store VALUES (227, 3952, 'LOT-A-SPIRITS', '3780 STATE ST', '52722', 'BETTENDORF', 'SCOTT', 'POINT(-90.48065 41.529655)');
INSERT INTO public.dim_store VALUES (228, 3773, 'BENZ DISTRIBUTING', '501 7TH AVE SE', '52401', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.659875 41.97574)');
INSERT INTO public.dim_store VALUES (229, 5612, 'CASEY''S GENERAL STORE #66 / LAPORTE CITY', '402 HWY 218 N', '50651', 'LA PORTE CITY', NULL, 'POINT(-92.196899965 42.318655011)');
INSERT INTO public.dim_store VALUES (230, 4823, 'CASEY''S GENERAL STORE #3223 / CRESTON', '903 N SUMNER AVE', '50801', 'CRESTON', 'UNION', 'POINT(-94.372568 41.066824)');
INSERT INTO public.dim_store VALUES (231, 5519, 'CASEY''S GENERAL STORE #3648 / AKRON', '80 SOUTH ST', '51001', 'AKRON', NULL, 'POINT(-96.56297 42.82309)');
INSERT INTO public.dim_store VALUES (232, 5135, 'FAREWAY STORES #155 / HUXLEY', '911 HWY 69', '50124', 'HUXLEY', 'STORY', NULL);
INSERT INTO public.dim_store VALUES (233, 3899, 'WAL-MART 3762 / WDM', '6365 STAGECOACH DR', '50266', 'WEST DES MOINES', 'POLK', 'POINT(-93.795512 41.558107)');
INSERT INTO public.dim_store VALUES (234, 3868, 'WAL-MART 3630 / MARION', '5491 BUSINESS HWY 151', '52302', 'MARION', 'LINN', NULL);
INSERT INTO public.dim_store VALUES (235, 4605, 'KUM & GO #509 / MARION', '1203 BLAIRS FERRY RD', '52302', 'MARION', 'LINN', 'POINT(-91.624929 42.032437)');
INSERT INTO public.dim_store VALUES (236, 5226, 'KC BROTHERS', '214 MYRTLE ST', '52802', 'DAVENPORT', 'SCOTT', 'POINT(-90.589149 41.521586)');
INSERT INTO public.dim_store VALUES (237, 4767, 'CASEY''S GENERAL STORE #3075 / ANKENY', '6981 NE 14TH ST', '50023', 'ANKENY', 'POLK', 'POINT(-93.600659 41.687793)');
INSERT INTO public.dim_store VALUES (238, 5783, 'CASEY''S GENERAL STORE #2319 / FT MADISON', '1428 38TH ST', '52627', 'FORT MADISON', 'LEE', 'POINT(-91.361802 40.624094)');
INSERT INTO public.dim_store VALUES (239, 2521, 'HY-VEE FOOD AND DRUG / GRAND / WDM', '1990 GRAND AVENUE', '50265', 'WEST DES MOINES', 'POLK', 'POINT(-93.73162 41.571127)');
INSERT INTO public.dim_store VALUES (240, 4558, 'KUM & GO #226 / SIOUX CITY', '1373 PIERCE ST', '51105', 'SIOUX CITY', 'WOODBURY', 'POINT(-96.405013 42.504732)');
INSERT INTO public.dim_store VALUES (241, 6285, 'CASEY''S #3954 / NEWTON', '4343 SOUTH 15TH AVE EAST', '50208', 'NEWTON', 'JASPER', NULL);
INSERT INTO public.dim_store VALUES (242, 4884, 'TOBACCO HUT #11 / SIOUX CITY', '4523, MORNINGSIDE AVE', '51106', 'SIOUX CITY', 'WOODBURY', 'POINT(-96.348659 42.470479)');
INSERT INTO public.dim_store VALUES (243, 5443, '1ST STOP BEVERAGE SHOP', '2839 EAST UNIVERSITY AVE.', '50317', 'DES MOINES', NULL, 'POINT(-93.561474976 41.600294016)');
INSERT INTO public.dim_store VALUES (245, 2550, 'HY-VEE FOOD STORE / OSCEOLA', '510 WEST MCLANE', '50213', 'OSCEOLA', 'CLARKE', 'POINT(-93.77321 41.030569)');
INSERT INTO public.dim_store VALUES (246, 5557, 'CASEY''S GENERAL STORE #2014 / FORT DODGE', '2206 2ND AVE N', '50501', 'FORT DODGE', NULL, 'POINT(-94.16753 42.5084)');
INSERT INTO public.dim_store VALUES (247, 10089, 'CASEY''S #4306 / FAIRFIELD', '1601 WEST BURLINGTON AVENUE', '52556', 'FAIRFIELD', NULL, 'POINT(-91.98309 41.00646)');
INSERT INTO public.dim_store VALUES (248, 4523, 'CASEY''S GENERAL STORE #2563 / EXIRA', '312 W WASHINGTON ST', '50076', 'EXIRA', 'AUDUBON', 'POINT(-94.879847 41.591142)');
INSERT INTO public.dim_store VALUES (249, 2619, 'HY-VEE WINE AND SPIRITS / WDM', '1725  74TH ST', '50266', 'WEST DES MOINES', 'POLK', 'POINT(-93.808855 41.598515)');
INSERT INTO public.dim_store VALUES (250, 5374, 'IOWA LIQUOR & TOBACCO', '1021 EAST MAIN STREET', '52501', 'OTTUMWA', NULL, 'POINT(-92.400693 41.010401)');
INSERT INTO public.dim_store VALUES (251, 2621, 'HY-VEE FOOD STORE #3 / SIOUX CITY', '3301 GORDON DR', '51105', 'SIOUX CITY', NULL, 'POINT(-96.362866022 42.488984001)');
INSERT INTO public.dim_store VALUES (252, 3494, 'SAM''S CLUB 6514 / WATERLOO', '210 EAST TOWER PARK DR', '50702', 'WATERLOO', 'BLACK HAWK', 'POINT(-92.353103 42.456374)');
INSERT INTO public.dim_store VALUES (253, 4228, 'FAREWAY STORES #462 / VINTON', '501 A AVE', '52349', 'VINTON', 'BENTON', 'POINT(-92.025603 42.166166)');
INSERT INTO public.dim_store VALUES (254, 2585, 'HY-VEE WINE AND SPIRITS / ALGONA', '1502 HIGHWAY 169 N SUITE 1', '50511', 'ALGONA', 'KOSSUTH', 'POINT(-94.235955 43.08091)');
INSERT INTO public.dim_store VALUES (255, 5151, 'BREW IDA GROVE', '500, HWY 175', '51445', 'IDA GROVE', 'IDA', NULL);
INSERT INTO public.dim_store VALUES (256, 4736, 'WALGREENS #03876 / MARION', '1225 7TH AVE', '52302', 'MARION', 'LINN', 'POINT(-91.596312 42.033295)');
INSERT INTO public.dim_store VALUES (257, 3390, 'OKOBOJI AVENUE LIQUOR', '1610 OKOBOJI AVENUE', '51351', 'MILFORD', 'DICKINSON', 'POINT(-95.149955 43.331525)');
INSERT INTO public.dim_store VALUES (258, 5198, 'RIVERSIDE LIQUOR', '826 E RIVER DR', '52803', 'DAVENPORT', 'SCOTT', 'POINT(-90.561741 41.524926)');
INSERT INTO public.dim_store VALUES (259, 4588, 'SAM''S MINI MART / SIOUX CITY', '923 W 7TH ST', '51103', 'SIOUX CITY', 'WOODBURY', 'POINT(-96.419074 42.503495)');
INSERT INTO public.dim_store VALUES (260, 5870, 'KEYSTONE LIQUOR', '517 2ND ST', '52241', 'CORALVILLE', 'JOHNSON', 'POINT(-91.574095 41.671543)');
INSERT INTO public.dim_store VALUES (261, 2624, 'HY-VEE #2 / DUBUQUE', '2395 NW ARTERIAL RD', '52002', 'DUBUQUE', NULL, 'POINT(-90.744462996 42.516845992)');
INSERT INTO public.dim_store VALUES (262, 4738, 'CASEY''S GENERAL STORE #2284 / COUNCIL BLUFFS', '1030, VETERAN MEMORIAL HWY', '51501', 'COUNCIL BLUFFS', 'POTTAWATTAMIE', 'POINT(-95.860337 41.219703)');
INSERT INTO public.dim_store VALUES (263, 4161, 'FAREWAY STORES #950 / IOWA CITY', '2530 WESTWINDS DR', '52246', 'IOWA CITY', 'JOHNSON', 'POINT(-91.575636 41.650842)');
INSERT INTO public.dim_store VALUES (264, 5389, 'CASEY''S GENERAL STORE # 2511/ CRESCO', '601 2ND AVE. S.W.', '52136', 'CRESCO', 'HOWARD', 'POINT(-92.125702 43.371147)');
INSERT INTO public.dim_store VALUES (265, 4453, 'SID''S GAS AND GROCERIES', '1116, HWY 69 SOUTH', '50436', 'FOREST CITY', 'WINNEBAGO', 'POINT(-93.637202 43.248981)');
INSERT INTO public.dim_store VALUES (266, 3944, 'SAM''S CLUB 4973 / DUBUQUE', '4400 ASBURY RD', '52002', 'DUBUQUE', 'DUBUQUE', 'POINT(-90.737821 42.515289)');
INSERT INTO public.dim_store VALUES (267, 3625, 'WAL-MART 0892 / ANKENY', '1002 SE NATIONAL DR', '50021', 'ANKENY', 'POLK', 'POINT(-93.582348 41.704864)');
INSERT INTO public.dim_store VALUES (268, 5035, 'CASEY''S GENERAL STORE #3205 / COUNCI', '19900 VIRGINIA HILLS RD', '51503', 'COUNCIL BLUFFS', NULL, 'POINT(-95.80528 41.23195)');
INSERT INTO public.dim_store VALUES (269, 5041, 'CASEY''S GENERAL STORE #3309 / MONTEZ', '106 N FRONT ST', '50171', 'MONTEZUMA', 'POWESHIEK', 'POINT(-92.52723 41.58587)');
INSERT INTO public.dim_store VALUES (270, 3354, 'SAM''S CLUB 8238 / DAVENPORT', '3845 ELMORE AVE.', '52807', 'DAVENPORT', 'SCOTT', 'POINT(-90.527081 41.559731)');
INSERT INTO public.dim_store VALUES (271, 5964, 'CASEY''S GENERAL STORE #3032 / CHARITON', '335 N MAIN ST', '50049', 'CHARITON', 'LUCAS', 'POINT(-93.308367 41.017872)');
INSERT INTO public.dim_store VALUES (272, 4777, 'CASEY''S GENERAL STORE #1365 / PAULLINA', '319 E GRAND AVE', '51046', 'PAULLINA', 'O''BRIEN', 'POINT(-95.68472 42.982805)');
INSERT INTO public.dim_store VALUES (273, 4604, 'PIT STOP LIQUORS / NEWTON', '1324, 1ST AVE E', '50208', 'NEWTON', 'JASPER', 'POINT(-93.035654 41.699173)');
INSERT INTO public.dim_store VALUES (274, 5190, 'GUPPY''S ON THE GO / WALFORD', '200 HWY 151 E', '52351', 'WALFORD', 'LINN', 'POINT(-91.828571 41.881821)');
INSERT INTO public.dim_store VALUES (275, 4500, 'CASEY''S GENERAL STORE #2788 / NORTH LIBERTY', '595 N KANSAS AVE', '52317', 'NORTH LIBERTY', 'JOHNSON', 'POINT(-91.636952 41.751925)');
INSERT INTO public.dim_store VALUES (276, 4472, 'QUICK SHOP FOODS / CENTERVILLE', '1023 SOUTH MAIN', '52544', 'CENTERVILLE', 'APPANOOSE', 'POINT(-92.874182 40.724175)');
INSERT INTO public.dim_store VALUES (277, 2512, 'HY-VEE WINE AND SPIRITS / IOWA CITY', '1720 WATERFRONT DR', '52240', 'IOWA CITY', NULL, 'POINT(-91.530439 41.642724)');
INSERT INTO public.dim_store VALUES (278, 5326, 'ALS LIQUOR', '215 W. MILWAUKEE AVE', '50588', 'STORM LAKE', 'BUENA VISTA', 'POINT(-95.202405 42.647492)');
INSERT INTO public.dim_store VALUES (279, 2555, 'HY-VEE FOOD STORE / KEOKUK', '3111 MAIN', '52632', 'KEOKUK', 'LEE', 'POINT(-91.403673 40.415303)');
INSERT INTO public.dim_store VALUES (280, 3420, 'SAM''S CLUB 6344 / WINDSOR HEIGHTS', '1101  73RD ST', '50311', 'WINDSOR HEIGHTS', 'POLK', 'POINT(-93.718027 41.599172)');
INSERT INTO public.dim_store VALUES (281, 2625, 'HY-VEE WINE & SPIRITS #2 / DAVENPORT', '3301 W KIMBERLY RD', '52804', 'DAVENPORT', NULL, 'POINT(-90.62426399 41.557819979)');
INSERT INTO public.dim_store VALUES (282, 2513, 'HY-VEE FOOD STORE #2 / IOWA CITY', '812 S 1ST AVE', '52240', 'IOWA CITY', 'JOHNSON', NULL);
INSERT INTO public.dim_store VALUES (283, 5633, 'HOME TOWN WINE & SPIRITS', '1202 A AVE E', '52577', 'OSKALOOSA', 'MAHASKA', 'POINT(-92.631487 41.296286)');
INSERT INTO public.dim_store VALUES (284, 2647, 'HY-VEE #7 / CEDAR RAPIDS', '5050 EDGEWOOD RD', '52411', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.701581 42.030129)');
INSERT INTO public.dim_store VALUES (285, 5610, 'CASEY''S GENERAL STORE #2690 / ANAMOSA', '500 E MAIN ST', '52205', 'ANAMOSA', NULL, 'POINT(-91.280185967 42.10851898)');
INSERT INTO public.dim_store VALUES (286, 5186, 'CASEY''S GENERAL STORE #3452 / WEST U', '102, E  BRADFORD ST', '52175', 'WEST UNION', 'FAYETTE', 'POINT(-91.806405 42.964219)');
INSERT INTO public.dim_store VALUES (287, 5171, 'GARY''S LIQUOR & WINE LTD', '110, E JEFFERSON ST', '52036', 'DELAWARE', 'DELAWARE', 'POINT(-91.344117 42.473764)');
INSERT INTO public.dim_store VALUES (288, 4720, 'CHARITON BP', '107, EAST GRACE', '50049', 'CHARITON', 'LUCAS', 'POINT(-93.293312 41.005258)');
INSERT INTO public.dim_store VALUES (289, 5300, 'YESWAY STORE # 10013/ OTTUMWA', '534 CHURCH ST', '52501', 'OTTUMWA', 'WAPELLO', 'POINT(-92.418553 41.009435)');
INSERT INTO public.dim_store VALUES (290, 2673, 'HY-VEE # 6/ DES MOINES', '420 COURT AVE', '50309', 'DES MOINES', 'POLK', 'POINT(-93.622454 41.584842)');
INSERT INTO public.dim_store VALUES (291, 5482, 'IOWA MINI MART', '234 W 3RD ST', '52801', 'DAVENPORT', 'SCOTT', 'POINT(-90.576054 41.522413)');
INSERT INTO public.dim_store VALUES (292, 3769, 'WAL-MART 0753 / CEDAR FALL', '525 BRANDILYNN BLVD', '50613', 'CEDAR FALLS', 'BLACK HAWK', 'POINT(-92.440394 42.485042)');
INSERT INTO public.dim_store VALUES (293, 5393, 'CASEY''S GENERAL STORE # 1799/ OSAGE', '309 MAIN ST.', '50461', 'OSAGE', 'MITCHELL', 'POINT(-92.817696 43.28407)');
INSERT INTO public.dim_store VALUES (294, 2663, 'HY-VEE FOOD STORE / URBANDALE', '8701 DOUGLAS', '50322', 'URBANDALE', 'POLK', 'POINT(-93.739105 41.629364)');
INSERT INTO public.dim_store VALUES (295, 5716, 'BIG 10 MART #69', '2480 EAST 53RD', '52722', 'BETTENDORF', 'SCOTT', 'POINT(-90.498167 41.575178)');
INSERT INTO public.dim_store VALUES (296, 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', '50314', 'DES MOINES', 'POLK', 'POINT(-93.613739 41.60572)');
INSERT INTO public.dim_store VALUES (297, 5351, 'DOWNTOWN LIQUOR', '1203 5TH ST.', '51101', 'SIOUX CITY', NULL, 'POINT(-96.39468 42.49535)');
INSERT INTO public.dim_store VALUES (298, 5619, 'CASEY''S GENERAL STORE #3041 / ELK RUN HEIGHTS', '5202 LAFAYETTE RD', '50707', 'EVANSDALE', 'BLACK HAWK', 'POINT(-92.257902 42.469069)');
INSERT INTO public.dim_store VALUES (299, 2593, 'HY-VEE FOOD STORE / CARROLL', '905 US HIGHWAY 30 WEST', '51401', 'CARROLL', 'CARROLL', 'POINT(-94.853591 42.064155)');
INSERT INTO public.dim_store VALUES (300, 5607, 'CASEY''S GENERAL STORE #3294 / URBANA', '5350 31ST AVE', '52345', 'URBANA', NULL, 'POINT(-91.889529038 42.2465789840001)');
INSERT INTO public.dim_store VALUES (301, 2620, 'HY-VEE / WINDSOR HEIGHTS', '7101 UNIVERSITY AVE', '50311', 'WINDSOR HEIGHTS', 'POLK', NULL);
INSERT INTO public.dim_store VALUES (302, 2650, 'HY-VEE WINE AND SPIRITS / HARLAN', '1808 23RD ST', '51537', 'HARLAN', 'SHELBY', 'POINT(-95.339881 41.650658)');
INSERT INTO public.dim_store VALUES (303, 5636, 'BIG DISCOUNT LIQUOR', '5427  CENTER POINT RD', '52402', 'CEDAR RAPIDS', NULL, 'POINT(-91.66808 42.03348)');
INSERT INTO public.dim_store VALUES (304, 4196, 'FAREWAY STORES #987 / DAVENPORT', '1635 WEST 53RD ST', '52806', 'DAVENPORT', NULL, 'POINT(-90.598528027 41.573777991)');
INSERT INTO public.dim_store VALUES (305, 6008, 'TARGET STORE T-3374 / IOWA CITY', '113 E WASHINGTON ST', '52240', 'IOWA CITY', NULL, 'POINT(-91.53395 41.66008)');
INSERT INTO public.dim_store VALUES (306, 2191, 'KEOKUK SPIRITS', '1013 MAIN', '52632', 'KEOKUK', NULL, 'POINT(-91.38774 40.40001)');
INSERT INTO public.dim_store VALUES (307, 2666, 'HY-VEE FOOD STORE #2 / STATE ANKENY', '2510 SW STATE ST', '50023', 'ANKENY', 'POLK', 'POINT(-93.621824 41.705188)');
INSERT INTO public.dim_store VALUES (308, 5458, 'R&L FOODS', '213 MAIN ST.', '51235', 'DOON', 'LYON', 'POINT(-96.234214 43.279316)');
INSERT INTO public.dim_store VALUES (309, 5350, 'CASEY''S GENERAL STORE # 3562/ MARION', '680 LINDALE DR.', '52302', 'MARION', 'LINN', 'POINT(-91.621476 42.033645)');
INSERT INTO public.dim_store VALUES (310, 3443, 'SUPER SAVER IV', '1141 N BROADWAY', '51503', 'COUNCIL BLUFFS', 'POTTAWATTAMIE', 'POINT(-95.836515 41.270824)');
INSERT INTO public.dim_store VALUES (311, 4782, 'CASEY''S GENERAL STORE #2529 / LAMONI', '406 E MAIN ST', '50140', 'LAMONI', 'DECATUR', 'POINT(-93.92909 40.62366)');
INSERT INTO public.dim_store VALUES (312, 5583, 'CASEY''S GENERAL STORE #2498 / WAPELLO', '710 HWY 61 N', '52653', 'WAPELLO', 'LOUISA', 'POINT(-91.195863 41.185676)');
INSERT INTO public.dim_store VALUES (313, 2622, 'HY-VEE FOOD STORE / IOWA CITY', '1125 N DODGE ST', '52240', 'IOWA CITY', NULL, 'POINT(-91.518868 41.676095)');
INSERT INTO public.dim_store VALUES (314, 5740, 'NEW STAR / KNOXVILLE', '901 WEST PLEASANT ST', '50138', 'KNOXVILLE', 'MARION', 'POINT(-93.107862 41.320744)');
INSERT INTO public.dim_store VALUES (315, 4312, 'I-80 LIQUOR / COUNCIL BLUFFS', '2411 S 24TH ST #1', '51501', 'COUNCIL BLUFFS', 'POTTAWATTAMIE', 'POINT(-95.8792 41.238092)');
INSERT INTO public.dim_store VALUES (316, 2648, 'HY-VEE #4 / WDM', '555 S 51ST ST', '50265', 'WEST DES MOINES', 'POLK', 'POINT(-93.77358 41.561217)');
INSERT INTO public.dim_store VALUES (317, 4968, 'CASEY''S GENERAL STORE #3042 / BROOKLYN', '106, W 2ND ST', '52211', 'BROOKLYN', 'POWESHIEK', 'POINT(-92.445853 41.7301)');
INSERT INTO public.dim_store VALUES (318, 4664, 'CASEY''S GENERAL STORE #24 / BOONE', '1127 STORY', '50036', 'BOONE', 'BOONE', 'POINT(-93.880068 42.067645)');
INSERT INTO public.dim_store VALUES (319, 4997, 'DOWNTOWN PANTRY', '218, 6TH AVE #101', '50309', 'DES MOINES', 'POLK', 'POINT(-93.62452 41.585651)');
INSERT INTO public.dim_store VALUES (320, 4938, 'PRONTO MARKET', '201 S MAIN ST', '50641', 'HAZLETON', 'BUCHANAN', 'POINT(-91.905522 42.615596)');
INSERT INTO public.dim_store VALUES (321, 3618, 'WAL-MART 2716 / CEDAR RAPIDS', '3601 29TH AVE SW', '52404', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.718042 41.949215)');
INSERT INTO public.dim_store VALUES (322, 4828, 'CASEY''S GENERAL STORE #3228 / MARSHALLTOWN', '916 E MAIN ST', '50158', 'MARSHALLTOWN', 'MARSHALL', 'POINT(-92.896215 42.049237)');
INSERT INTO public.dim_store VALUES (323, 3997, 'WAL-MART 4606 / OSCEOLA', '2400 COLLEGE DR', '50213', 'OSCEOLA', 'CLARKE', 'POINT(-93.800214 41.024891)');
INSERT INTO public.dim_store VALUES (324, 4971, 'FAREWAY STORES #138 / PLEASANT HILL', '5500, E UNIVERSITY AVE', '50327', 'PLEASANT HILL', 'POLK', 'POINT(-93.505732 41.599274)');
INSERT INTO public.dim_store VALUES (325, 9002, 'MISSISSIPPI RIVER DISTILLERY', '303 N CODY RD', '52753', 'LECLAIRE', 'SCOTT', 'POINT(-90.343594 41.599733)');
INSERT INTO public.dim_store VALUES (326, 2611, 'HY-VEE DRUGSTORE / OTTUMWA', '1140 NORTH JEFFERSON ST', '52501', 'OTTUMWA', 'WAPELLO', 'POINT(-92.401538 41.026754)');
INSERT INTO public.dim_store VALUES (327, 2601, 'HY-VEE FOOD STORE / FAIRFIELD', '1300 WEST BURLINGTON AVE', '52556', 'FAIRFIELD', 'JEFFERSON', 'POINT(-91.978702 41.006456)');
INSERT INTO public.dim_store VALUES (328, 2515, 'HY-VEE FOOD STORE #1 / MASON CITY', '2400 4TH ST SW', '50401', 'MASON CITY', NULL, 'POINT(-93.235588 43.148451)');
INSERT INTO public.dim_store VALUES (329, 4817, 'CASEY''S GENERAL STORE #3217 / KNOXVILLE', '1201, E MAIN ST', '50138', 'KNOXVILLE', 'MARION', 'POINT(-93.086255 41.318981)');
INSERT INTO public.dim_store VALUES (330, 5807, 'CASEY''S GENERAL STORE #1028 / MIDDLETOWN', '75 MAIN ST', '52638', 'MIDDLETOWN', 'DES MOINES', NULL);
INSERT INTO public.dim_store VALUES (331, 5722, 'PETRO STOP - NEWTON', '404 SOUTH 11TH AVENUE WEST', '50208', 'NEWTON', 'JASPER', 'POINT(-93.058352 41.690355)');
INSERT INTO public.dim_store VALUES (332, 5251, 'NORTHSIDE LIQUOR', '1303 NORTH FEDERAL', '50401', 'MASON CITY', 'CERRO GORDO', 'POINT(-93.201061 43.163663)');
INSERT INTO public.dim_store VALUES (333, 5236, 'GIGGLE JUICE LIQUOR STATION, LLC', '600 W MAIN ST', '52205', 'ANAMOSA', 'JONES', 'POINT(-91.290834 42.108203)');
INSERT INTO public.dim_store VALUES (334, 2552, 'HY-VEE FOOD STORE #3 / CEDAR RAPIDS', '20 WILSON AVENUE WEST', '52404', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.658576 41.955859)');
INSERT INTO public.dim_store VALUES (335, 5660, 'NORTH SIDE LIQUOR & TOBACCO / DUBUQUE', '2013 CENTRAL AVE', '52001', 'DUBUQUE', 'DUBUQUE', 'POINT(-90.670151 42.5116)');
INSERT INTO public.dim_store VALUES (336, 4907, 'PRIME MART / CEDAR FALLS', '2323 MAIN ST', '50613', 'CEDAR FALLS', 'BLACK HAWK', 'POINT(-92.44586 42.516198)');
INSERT INTO public.dim_store VALUES (337, 2509, 'HY-VEE / DRUGTOWN #1 / CEDAR RAPIDS', '1520 6TH ST SW', '52404', 'CEDAR RAPIDS', 'LINN', 'POINT(-91.67706 41.962419)');
INSERT INTO public.dim_store VALUES (338, 2613, 'HY-VEE FOOD STORE #1 / COUNCIL BLUFFS', '2323 W BROADWAY', '51501', 'COUNCIL BLUFFS', 'POTTAWATTAMIE', 'POINT(-95.879662 41.261925)');


--
-- Data for Name: fact_sales; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.fact_sales VALUES (1, 369, 18, 98, 'INV-13605000007', 1, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (2, 369, 332, 94, 'INV-13613400005', 2, 24, 297.12, 18.000, 4.750, 8.00, 12.00);
INSERT INTO public.fact_sales VALUES (3, 75, 98, 61, 'INV-13814000011', 3, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (4, 51, 228, 55, 'INV-13872300019', 4, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (5, 358, 54, 103, 'INV-13995300015', 5, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (6, 360, 122, 26, 'INV-14107200002', 6, 48, 139.20, 18.000, 4.750, 1.93, 2.90);
INSERT INTO public.fact_sales VALUES (7, 269, 221, 98, 'INV-14277600002', 7, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (8, 141, 168, 103, 'INV-14306700001', 8, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (9, 139, 338, 29, 'INV-14484200130', 9, 24, 450.00, 18.000, 4.750, 12.50, 18.75);
INSERT INTO public.fact_sales VALUES (10, 238, 113, 16, 'INV-14527200013', 10, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (11, 212, 325, 87, 'INV-14689700001', 11, 24, 900.00, 18.000, 4.750, 25.00, 37.50);
INSERT INTO public.fact_sales VALUES (12, 219, 202, 83, 'INV-14851300029', 12, 24, 651.60, 18.000, 4.750, 18.10, 27.15);
INSERT INTO public.fact_sales VALUES (13, 161, 262, 103, 'INV-14878100004', 13, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (14, 394, 45, 106, 'INV-14931100058', 14, 24, 719.28, 18.000, 4.750, 19.98, 29.97);
INSERT INTO public.fact_sales VALUES (15, 140, 184, 38, 'INV-14962200003', 15, 24, 413.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (16, 82, 109, 110, 'INV-15005400002', 16, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (17, 402, 293, 103, 'INV-15030700001', 17, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (18, 191, 296, 72, 'INV-15135300028', 18, 18, 571.68, 18.000, 4.750, 21.17, 31.76);
INSERT INTO public.fact_sales VALUES (19, 156, 216, 81, 'INV-15180200008', 19, 24, 560.64, 18.000, 4.750, 15.57, 23.36);
INSERT INTO public.fact_sales VALUES (20, 173, 99, 86, 'INV-15231300026', 20, 24, 450.00, 18.000, 4.750, 12.50, 18.75);
INSERT INTO public.fact_sales VALUES (21, 390, 332, 33, 'INV-15426200023', 21, 48, 221.28, 18.000, 4.750, 3.07, 4.61);
INSERT INTO public.fact_sales VALUES (22, 316, 290, 40, 'INV-15468400013', 22, 24, 575.76, 18.000, 4.750, 15.99, 23.99);
INSERT INTO public.fact_sales VALUES (23, 393, 72, 98, 'INV-15549700016', 23, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (24, 253, 208, 12, 'INV-15651600006', 24, 24, 278.64, 18.000, 4.750, 7.74, 11.61);
INSERT INTO public.fact_sales VALUES (25, 384, 320, 10, 'INV-15760100004', 25, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (26, 61, 239, 47, 'INV-15986000068', 26, 24, 285.60, 18.000, 4.750, 7.93, 11.90);
INSERT INTO public.fact_sales VALUES (27, 336, 299, 40, 'INV-16308200087', 27, 24, 575.76, 18.000, 4.750, 15.99, 23.99);
INSERT INTO public.fact_sales VALUES (28, 313, 84, 2, 'INV-16364300024', 28, 36, 178.20, 18.000, 4.750, 3.30, 4.95);
INSERT INTO public.fact_sales VALUES (29, 365, 296, 120, 'INV-16461500007', 29, 24, 252.00, 18.000, 4.750, 7.00, 10.50);
INSERT INTO public.fact_sales VALUES (30, 97, 90, 98, 'INV-16500100045', 30, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (31, 97, 258, 52, 'INV-16530400019', 31, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (32, 171, 103, 111, 'INV-16624200010', 32, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (33, 151, 234, 92, 'INV-16651600051', 33, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (34, 407, 127, 73, 'INV-16816400007', 34, 48, 244.32, 18.000, 4.750, 3.39, 5.09);
INSERT INTO public.fact_sales VALUES (35, 346, 144, 73, 'INV-17358600026', 35, 48, 244.32, 18.000, 4.750, 3.39, 5.09);
INSERT INTO public.fact_sales VALUES (36, 346, 272, 16, 'INV-17363400002', 36, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (37, 272, 118, 98, 'INV-17420300004', 37, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (38, 216, 29, 10, 'INV-17579700034', 38, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (39, 374, 327, 16, 'INV-17617800019', 39, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (40, 406, 267, 129, 'INV-17652600027', 40, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (41, 223, 277, 104, 'INV-17665700125', 41, 30, 264.60, 18.000, 4.750, 5.88, 8.82);
INSERT INTO public.fact_sales VALUES (42, 337, 61, 64, 'INV-17818500150', 42, 24, 126.00, 18.000, 4.750, 3.50, 5.25);
INSERT INTO public.fact_sales VALUES (43, 120, 329, 11, 'INV-17945500004', 43, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (44, 120, 96, 92, 'INV-17958200036', 44, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (45, 278, 92, 35, 'INV-17995600027', 45, 48, 576.00, 18.000, 4.750, 8.00, 12.00);
INSERT INTO public.fact_sales VALUES (46, 18, 33, 103, 'INV-18049200019', 46, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (47, 168, 87, 103, 'INV-18075800067', 47, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (48, 9, 259, 98, 'INV-18116300029', 48, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (49, 9, 240, 79, 'INV-18116500016', 49, 48, 147.84, 18.000, 4.750, 2.05, 3.08);
INSERT INTO public.fact_sales VALUES (50, 99, 207, 129, 'INV-18133700004', 50, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (51, 99, 193, 16, 'INV-18146900005', 51, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (52, 255, 25, 16, 'INV-18197400003', 52, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (53, 399, 187, 16, 'INV-18241500041', 53, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (54, 183, 280, 28, 'INV-18272200055', 54, 18, 607.50, 18.000, 4.750, 19.00, 28.50);
INSERT INTO public.fact_sales VALUES (55, 107, 256, 10, 'INV-18316800002', 55, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (56, 284, 126, 14, 'INV-18474600013', 56, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (57, 403, 24, 98, 'INV-18685700024', 57, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (58, 237, 291, 59, 'INV-18773600030', 58, 48, 150.72, 18.000, 4.750, 2.09, 3.14);
INSERT INTO public.fact_sales VALUES (59, 218, 273, 10, 'INV-18800300018', 59, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (60, 50, 36, 110, 'INV-18980300017', 60, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (61, 373, 236, 14, 'INV-19038800008', 61, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (62, 174, 24, 98, 'INV-19148500031', 62, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (63, 248, 259, 14, 'INV-19222000020', 63, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (64, 355, 234, 92, 'INV-19277400054', 64, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (65, 355, 309, 103, 'INV-19278200002', 65, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (66, 109, 154, 48, 'INV-19370800061', 66, 24, 161.28, 18.000, 4.750, 4.48, 6.72);
INSERT INTO public.fact_sales VALUES (67, 335, 57, 36, 'INV-19453700012', 67, 24, 126.00, 18.000, 4.750, 3.50, 5.25);
INSERT INTO public.fact_sales VALUES (68, 354, 37, 16, 'INV-19586800007', 68, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (69, 43, 34, 103, 'INV-19631200002', 69, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (70, 345, 164, 129, 'INV-19707800004', 70, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (71, 345, 319, 66, 'INV-19711900018', 71, 48, 150.72, 18.000, 4.750, 2.09, 3.14);
INSERT INTO public.fact_sales VALUES (72, 345, 195, 92, 'INV-19725100049', 72, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (73, 345, 58, 19, 'INV-19732200091', 73, 60, 661.80, 18.000, 4.750, 7.35, 11.03);
INSERT INTO public.fact_sales VALUES (74, 74, 296, 85, 'INV-19744200043', 74, 24, 339.60, 18.000, 4.750, 9.43, 14.15);
INSERT INTO public.fact_sales VALUES (75, 60, 116, 98, 'INV-19773700011', 75, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (76, 334, 74, 14, 'INV-19822700011', 76, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (77, 211, 162, 63, 'INV-19885800026', 77, 24, 115.20, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (78, 315, 205, 54, 'INV-19934200021', 78, 24, 630.00, 18.000, 4.750, 17.50, 26.25);
INSERT INTO public.fact_sales VALUES (79, 315, 95, 10, 'INV-19941500012', 79, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (80, 125, 294, 127, 'INV-19968500019', 80, 24, 450.00, 18.000, 4.750, 11.33, 17.00);
INSERT INTO public.fact_sales VALUES (81, 25, 270, 30, 'INV-19993100072', 81, 18, 556.74, 18.000, 4.750, 20.62, 30.93);
INSERT INTO public.fact_sales VALUES (82, 96, 114, 16, 'INV-20113000005', 82, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (83, 17, 314, 95, 'INV-20151400014', 83, 24, 297.12, 18.000, 4.750, 8.25, 12.38);
INSERT INTO public.fact_sales VALUES (84, 102, 57, 103, 'INV-20161800007', 84, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (85, 370, 277, 11, 'INV-20235600082', 85, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (86, 377, 290, 97, 'INV-20383300045', 86, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (87, 42, 225, 10, 'INV-20726300073', 87, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (88, 197, 225, 130, 'INV-20870100058', 88, 24, 126.00, 18.000, 4.750, 3.50, 5.25);
INSERT INTO public.fact_sales VALUES (89, 306, 75, 11, 'INV-20913100027', 89, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (90, 85, 43, 89, 'INV-20976100041', 90, 24, 594.00, 18.000, 4.750, 16.50, 24.75);
INSERT INTO public.fact_sales VALUES (91, 189, 61, 10, 'INV-21165800063', 91, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (92, 194, 59, 98, 'INV-21235700004', 92, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (93, 342, 296, 120, 'INV-21413900110', 93, 24, 252.00, 18.000, 4.750, 7.00, 10.50);
INSERT INTO public.fact_sales VALUES (94, 187, 249, 22, 'INV-21464900121', 94, 24, 1259.76, 18.000, 4.750, 34.99, 52.49);
INSERT INTO public.fact_sales VALUES (95, 133, 32, 130, 'INV-21587400015', 95, 24, 126.00, 18.000, 4.750, 3.50, 5.25);
INSERT INTO public.fact_sales VALUES (96, 310, 235, 11, 'INV-22040400019', 96, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (97, 222, 45, 135, 'INV-22088200083', 97, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (98, 270, 189, 10, 'INV-22127900022', 98, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (99, 270, 283, 16, 'INV-22139900035', 99, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (100, 155, 317, 98, 'INV-22215800010', 100, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (101, 277, 302, 135, 'INV-22387800016', 101, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (102, 277, 240, 33, 'INV-22402600010', 102, 48, 221.28, 18.000, 4.750, 3.07, 4.61);
INSERT INTO public.fact_sales VALUES (103, 277, 99, 13, 'INV-22404900006', 103, 24, 413.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (104, 215, 318, 14, 'INV-22456400001', 104, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (105, 181, 30, 112, 'INV-22606500019', 105, 24, 486.00, 18.000, 4.750, 13.50, 20.25);
INSERT INTO public.fact_sales VALUES (106, 249, 152, 10, 'INV-22734600019', 106, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (107, 372, 78, 11, 'INV-22997000004', 107, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (108, 372, 167, 92, 'INV-23000600036', 108, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (109, 57, 184, 15, 'INV-23390500005', 109, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (110, 240, 126, 14, 'INV-23410800036', 110, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (111, 64, 298, 103, 'INV-23510000011', 111, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (112, 20, 124, 26, 'INV-23574300006', 112, 48, 139.20, 18.000, 4.750, 1.93, 2.90);
INSERT INTO public.fact_sales VALUES (113, 233, 240, 11, 'INV-23654100012', 113, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (114, 348, 165, 20, 'INV-23729000038', 114, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (115, 258, 192, 11, 'INV-23768600002', 115, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (116, 106, 33, 8, 'INV-23795800009', 116, 24, 486.00, 18.000, 4.750, 13.50, 20.25);
INSERT INTO public.fact_sales VALUES (117, 381, 239, 10, 'INV-23828400051', 117, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (118, 381, 44, 92, 'INV-23851300043', 118, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (119, 146, 91, 16, 'INV-23917300003', 119, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (120, 134, 321, 103, 'INV-23956000048', 120, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (121, 259, 259, 11, 'INV-23995000020', 121, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (122, 259, 287, 33, 'INV-23997000010', 122, 48, 221.28, 18.000, 4.750, 3.07, 4.61);
INSERT INTO public.fact_sales VALUES (123, 14, 97, 49, 'INV-24020900011', 123, 48, 576.00, 18.000, 4.750, 8.00, 12.00);
INSERT INTO public.fact_sales VALUES (124, 268, 38, 10, 'INV-24163000002', 124, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (125, 398, 57, 98, 'INV-24252800018', 125, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (126, 305, 316, 71, 'INV-24422600097', 126, 24, 881.28, 18.000, 4.750, 24.48, 36.72);
INSERT INTO public.fact_sales VALUES (127, 319, 66, 100, 'INV-24462000007', 127, 1, 7.40, 0.020, 0.000, 4.93, 7.40);
INSERT INTO public.fact_sales VALUES (128, 322, 104, 129, 'INV-24489000007', 128, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (129, 150, 41, 82, 'INV-24544100021', 129, 24, 504.00, 18.000, 4.750, 14.00, 21.00);
INSERT INTO public.fact_sales VALUES (130, 312, 169, 69, 'INV-24705500018', 130, 1, 7.50, 0.020, 0.000, 5.00, 7.50);
INSERT INTO public.fact_sales VALUES (131, 312, 259, 103, 'INV-24719000025', 131, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (132, 172, 87, 129, 'INV-24803800103', 132, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (133, 257, 181, 130, 'INV-24945400016', 133, 24, 126.00, 18.000, 4.750, 3.50, 5.25);
INSERT INTO public.fact_sales VALUES (134, 257, 199, 92, 'INV-24956000021', 134, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (135, 317, 22, 93, 'INV-25022500055', 135, 24, 486.00, 18.000, 4.750, 13.50, 20.25);
INSERT INTO public.fact_sales VALUES (136, 209, 188, 75, 'INV-25065700013', 136, 24, 147.36, 18.000, 4.750, 4.09, 6.14);
INSERT INTO public.fact_sales VALUES (137, 180, 197, 135, 'INV-25094600019', 137, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (138, 329, 70, 63, 'INV-25213500019', 138, 24, 115.20, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (139, 329, 32, 115, 'INV-25218500014', 139, 24, 243.12, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (140, 267, 204, 130, 'INV-25239300126', 140, 24, 126.00, 18.000, 4.750, 3.50, 5.25);
INSERT INTO public.fact_sales VALUES (141, 170, 301, 82, 'INV-25323400015', 141, 24, 504.00, 18.000, 4.750, 14.00, 21.00);
INSERT INTO public.fact_sales VALUES (142, 170, 180, 133, 'INV-25325300002', 142, 24, 486.00, 18.000, 4.750, 13.50, 20.25);
INSERT INTO public.fact_sales VALUES (143, 163, 330, 38, 'INV-25379600014', 143, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (144, 105, 252, 57, 'INV-25590700050', 144, 24, 819.12, 18.000, 4.750, 22.75, 34.13);
INSERT INTO public.fact_sales VALUES (145, 368, 230, 11, 'INV-25677300001', 145, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (146, 29, 40, 61, 'INV-25741300003', 146, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (147, 29, 216, 40, 'INV-25755700002', 147, 24, 593.76, 18.000, 4.750, 15.99, 23.99);
INSERT INTO public.fact_sales VALUES (148, 29, 176, 98, 'INV-25773900019', 148, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (149, 112, 254, 110, 'INV-25798600030', 149, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (150, 247, 186, 33, 'INV-25838800008', 150, 48, 221.28, 18.000, 4.750, 3.07, 4.61);
INSERT INTO public.fact_sales VALUES (151, 229, 330, 38, 'INV-26024500019', 151, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (152, 229, 126, 103, 'INV-26025700036', 152, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (153, 229, 81, 115, 'INV-26034000006', 153, 24, 243.12, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (154, 145, 3, 92, 'INV-26091200035', 154, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (155, 145, 171, 98, 'INV-26099300019', 155, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (156, 251, 162, 129, 'INV-26131000001', 156, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (157, 282, 308, 70, 'INV-26220600005', 157, 24, 300.24, 18.000, 4.750, 8.34, 12.51);
INSERT INTO public.fact_sales VALUES (158, 343, 329, 11, 'INV-26312500002', 158, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (159, 224, 185, 103, 'INV-26354800005', 159, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (160, 224, 275, 16, 'INV-26377800006', 160, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (161, 302, 121, 10, 'INV-26438900011', 161, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (162, 250, 233, 95, 'INV-26574500065', 162, 24, 315.12, 18.000, 4.750, 8.25, 12.38);
INSERT INTO public.fact_sales VALUES (163, 92, 335, 26, 'INV-26796400022', 163, 48, 139.20, 18.000, 4.750, 1.93, 2.90);
INSERT INTO public.fact_sales VALUES (164, 36, 125, 20, 'INV-26860700047', 164, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (165, 90, 76, 16, 'INV-27020000001', 165, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (166, 90, 41, 8, 'INV-27027100072', 166, 24, 486.00, 18.000, 4.750, 13.50, 20.25);
INSERT INTO public.fact_sales VALUES (167, 128, 331, 94, 'INV-27098300020', 167, 24, 297.12, 18.000, 4.750, 8.00, 12.00);
INSERT INTO public.fact_sales VALUES (168, 95, 100, 92, 'INV-27267300070', 168, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (169, 262, 94, 33, 'INV-27352000016', 169, 48, 221.28, 18.000, 4.750, 3.07, 4.61);
INSERT INTO public.fact_sales VALUES (170, 262, 298, 48, 'INV-27359100002', 170, 24, 162.00, 18.000, 4.750, 4.48, 6.72);
INSERT INTO public.fact_sales VALUES (171, 376, 188, 75, 'INV-27406100007', 171, 24, 147.36, 18.000, 4.750, 4.09, 6.14);
INSERT INTO public.fact_sales VALUES (172, 266, 148, 103, 'INV-27480600005', 172, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (173, 389, 280, 9, 'INV-27538200054', 173, 24, 540.00, 18.000, 4.750, 15.00, 22.50);
INSERT INTO public.fact_sales VALUES (174, 389, 310, 135, 'INV-27543600087', 174, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (175, 389, 260, 11, 'INV-27555300035', 175, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (176, 144, 135, 10, 'INV-27665900005', 176, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (177, 3, 232, 44, 'INV-27712600009', 177, 24, 665.76, 18.000, 4.750, 18.49, 27.74);
INSERT INTO public.fact_sales VALUES (178, 3, 219, 11, 'INV-27720500019', 178, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (179, 301, 26, 1, 'INV-27908000019', 179, 24, 396.00, 18.000, 4.750, 11.00, 16.50);
INSERT INTO public.fact_sales VALUES (180, 123, 60, 40, 'INV-27933900114', 180, 24, 593.76, 18.000, 4.750, 15.99, 23.99);
INSERT INTO public.fact_sales VALUES (181, 123, 153, 18, 'INV-27958000002', 181, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (182, 309, 102, 6, 'INV-28206000001', 182, 24, 594.00, 18.000, 4.750, 16.50, 24.75);
INSERT INTO public.fact_sales VALUES (183, 314, 280, 31, 'INV-28234000010', 183, 24, 756.00, 18.000, 4.750, 21.00, 31.50);
INSERT INTO public.fact_sales VALUES (184, 314, 183, 110, 'INV-28250400012', 184, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (185, 16, 167, 103, 'INV-28337000017', 185, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (186, 119, 105, 92, 'INV-28537100020', 186, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (187, 178, 228, 91, 'INV-28565500015', 187, 24, 762.24, 18.000, 4.750, 21.17, 31.76);
INSERT INTO public.fact_sales VALUES (188, 88, 45, 94, 'INV-28590200071', 188, 24, 297.12, 18.000, 4.750, 8.00, 12.00);
INSERT INTO public.fact_sales VALUES (189, 392, 45, 61, 'INV-28692200011', 189, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (190, 408, 35, 92, 'INV-28728600020', 190, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (191, 245, 207, 80, 'INV-28771400048', 191, 24, 252.00, 18.000, 4.750, 7.00, 10.50);
INSERT INTO public.fact_sales VALUES (192, 311, 242, 115, 'INV-28890400005', 192, 24, 243.12, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (193, 200, 43, 6, 'INV-29111400029', 193, 24, 594.00, 18.000, 4.750, 16.50, 24.75);
INSERT INTO public.fact_sales VALUES (194, 332, 80, 110, 'INV-29135900020', 194, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (195, 274, 296, 121, 'INV-29165300047', 195, 24, 415.44, 18.000, 4.750, 11.54, 17.31);
INSERT INTO public.fact_sales VALUES (196, 6, 8, 11, 'INV-29296100001', 196, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (197, 6, 18, 103, 'INV-29297200005', 197, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (198, 6, 312, 10, 'INV-29313400010', 198, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (199, 179, 101, 58, 'INV-29382600024', 199, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (200, 179, 191, 16, 'INV-29384600010', 200, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (201, 179, 149, 137, 'INV-29396200023', 201, 24, 398.64, 18.000, 4.750, 11.07, 16.61);
INSERT INTO public.fact_sales VALUES (202, 179, 273, 10, 'INV-29408900009', 202, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (203, 366, 266, 28, 'INV-29485000046', 203, 18, 614.34, 18.000, 4.750, 19.00, 28.50);
INSERT INTO public.fact_sales VALUES (204, 129, 294, 15, 'INV-29538600043', 204, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (205, 129, 41, 53, 'INV-29556000137', 205, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (206, 271, 301, 63, 'INV-29601900042', 206, 24, 118.80, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (207, 285, 332, 99, 'INV-29624000057', 207, 48, 511.20, 18.000, 4.750, 7.10, 10.65);
INSERT INTO public.fact_sales VALUES (208, 160, 16, 81, 'INV-29640500093', 208, 24, 560.64, 18.000, 4.750, 15.57, 23.36);
INSERT INTO public.fact_sales VALUES (209, 19, 264, 98, 'INV-29727700018', 209, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (210, 283, 237, 10, 'INV-29751300015', 210, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (211, 283, 289, 103, 'INV-29767500004', 211, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (212, 130, 227, 101, 'INV-29857300001', 212, 24, 306.00, 18.000, 4.750, 8.50, 12.75);
INSERT INTO public.fact_sales VALUES (213, 221, 295, 10, 'INV-29980400012', 213, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (214, 234, 278, 33, 'INV-30032300024', 214, 48, 221.28, 18.000, 4.750, 3.07, 4.61);
INSERT INTO public.fact_sales VALUES (215, 4, 77, 96, 'INV-30056200007', 215, 24, 424.80, 18.000, 4.750, 11.80, 17.70);
INSERT INTO public.fact_sales VALUES (216, 4, 123, 129, 'INV-30074800005', 216, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (217, 31, 307, 119, 'INV-30226000034', 217, 24, 582.24, 18.000, 4.750, 16.17, 24.26);
INSERT INTO public.fact_sales VALUES (218, 397, 248, 103, 'INV-30806900016', 218, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (219, 192, 133, 110, 'INV-30833000006', 219, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (220, 59, 209, 5, 'INV-30854500032', 220, 24, 115.68, 18.000, 4.750, 3.21, 4.82);
INSERT INTO public.fact_sales VALUES (221, 38, 296, 20, 'INV-30877100007', 221, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (222, 193, 31, 102, 'INV-31017500102', 222, 24, 327.36, 18.000, 4.750, 9.09, 13.64);
INSERT INTO public.fact_sales VALUES (223, 193, 161, 10, 'INV-31019600006', 223, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (224, 73, 159, 53, 'INV-31067400088', 224, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (225, 73, 256, 10, 'INV-31092700012', 225, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (226, 73, 333, 37, 'INV-31093600025', 226, 24, 180.00, 18.000, 4.750, 5.00, 7.50);
INSERT INTO public.fact_sales VALUES (227, 73, 288, 117, 'INV-31113400012', 227, 24, 486.00, 18.000, 4.750, 13.50, 20.25);
INSERT INTO public.fact_sales VALUES (228, 364, 162, 42, 'INV-31117800010', 228, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (229, 186, 93, 11, 'INV-31185200008', 229, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (230, 47, 35, 61, 'INV-31222000003', 230, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (231, 47, 211, 16, 'INV-31227400010', 231, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (232, 225, 39, 61, 'INV-31372800003', 232, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (233, 308, 62, 16, 'INV-31405800007', 233, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (234, 308, 42, 61, 'INV-31412600122', 234, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (235, 176, 73, 42, 'INV-31484400023', 235, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (236, 176, 336, 129, 'INV-31499100010', 236, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (237, 276, 194, 61, 'INV-31540800007', 237, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (238, 208, 7, 10, 'INV-31641200006', 238, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (239, 318, 4, 61, 'INV-31655800003', 239, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (240, 318, 134, 18, 'INV-31680900013', 240, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (241, 45, 287, 61, 'INV-31821100006', 241, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (242, 45, 259, 52, 'INV-31830100003', 242, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (243, 45, 112, 95, 'INV-31833000001', 243, 24, 315.12, 18.000, 4.750, 8.25, 12.38);
INSERT INTO public.fact_sales VALUES (244, 7, 281, 43, 'INV-31862800085', 244, 24, 161.04, 18.000, 4.750, 4.47, 6.71);
INSERT INTO public.fact_sales VALUES (245, 339, 73, 63, 'INV-31883100002', 245, 24, 118.80, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (246, 339, 52, 11, 'INV-31888700002', 246, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (247, 292, 210, 14, 'INV-32253500001', 247, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (248, 331, 67, 16, 'INV-32376200001', 248, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (249, 58, 150, 25, 'INV-32486700005', 249, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (250, 363, 284, 10, 'INV-32793400073', 250, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (251, 198, 79, 124, 'INV-32871200015', 251, 24, 360.00, 18.000, 4.750, 10.00, 15.00);
INSERT INTO public.fact_sales VALUES (252, 198, 253, 98, 'INV-32879600037', 252, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (253, 66, 47, 31, 'INV-32992000128', 253, 24, 756.00, 18.000, 4.750, 21.00, 31.50);
INSERT INTO public.fact_sales VALUES (254, 30, 68, 52, 'INV-33208600014', 254, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (255, 101, 284, 129, 'INV-33336900008', 255, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (256, 177, 179, 103, 'INV-33481700033', 256, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (257, 227, 307, 6, 'INV-33570100022', 257, 24, 594.00, 18.000, 4.750, 16.50, 24.75);
INSERT INTO public.fact_sales VALUES (258, 227, 1, 61, 'INV-33570700002', 258, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (259, 196, 207, 108, 'INV-33653800015', 259, 24, 153.12, 18.000, 4.750, 4.25, 6.38);
INSERT INTO public.fact_sales VALUES (260, 13, 50, 126, 'INV-33794900002', 260, 24, 486.00, 18.000, 4.750, 13.50, 20.25);
INSERT INTO public.fact_sales VALUES (261, 303, 326, 63, 'INV-34011300050', 261, 24, 118.80, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (262, 303, 140, 82, 'INV-34022400087', 262, 24, 504.00, 18.000, 4.750, 14.00, 21.00);
INSERT INTO public.fact_sales VALUES (263, 138, 266, 134, 'INV-34062800045', 263, 24, 504.00, 18.000, 4.750, 14.00, 21.00);
INSERT INTO public.fact_sales VALUES (264, 118, 58, 129, 'INV-34468800009', 264, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (265, 371, 277, 105, 'INV-34497300134', 265, 24, 395.76, 18.000, 4.750, 10.99, 16.49);
INSERT INTO public.fact_sales VALUES (266, 54, 46, 81, 'INV-34600800011', 266, 24, 560.64, 18.000, 4.750, 15.57, 23.36);
INSERT INTO public.fact_sales VALUES (267, 353, 20, 16, 'INV-34665500011', 267, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (268, 287, 177, 24, 'INV-34695900025', 268, 24, 251.76, 18.000, 4.750, 6.99, 10.49);
INSERT INTO public.fact_sales VALUES (269, 8, 315, 115, 'INV-34736200034', 269, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (270, 159, 15, 115, 'INV-34763600004', 270, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (271, 24, 41, 111, 'INV-34873200088', 271, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (272, 24, 144, 73, 'INV-34889000020', 272, 48, 244.32, 18.000, 4.750, 3.39, 5.09);
INSERT INTO public.fact_sales VALUES (273, 162, 119, 103, 'INV-34931300007', 273, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (274, 213, 296, 9, 'INV-35006500075', 274, 24, 540.00, 18.000, 4.750, 15.00, 22.50);
INSERT INTO public.fact_sales VALUES (275, 213, 274, 110, 'INV-35037000008', 275, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (276, 265, 294, 118, 'INV-35234100010', 276, 24, 414.00, 18.000, 4.750, 11.50, 17.25);
INSERT INTO public.fact_sales VALUES (277, 280, 32, 28, 'INV-35310300027', 277, 18, 614.34, 18.000, 4.750, 19.00, 28.50);
INSERT INTO public.fact_sales VALUES (278, 280, 184, 129, 'INV-35327600033', 278, 24, 561.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (279, 241, 239, 10, 'INV-35481200090', 279, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (280, 296, 324, 32, 'INV-35501300001', 280, 24, 718.32, 18.000, 4.750, 19.95, 29.93);
INSERT INTO public.fact_sales VALUES (281, 28, 238, 11, 'INV-35826900002', 281, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (282, 195, 37, 33, 'INV-35883700001', 282, 48, 221.28, 18.000, 4.750, 3.07, 4.61);
INSERT INTO public.fact_sales VALUES (283, 100, 239, 10, 'INV-35994800017', 283, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (284, 404, 296, 34, 'INV-36099500061', 284, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (285, 203, 104, 66, 'INV-36142800007', 285, 48, 150.72, 18.000, 4.750, 2.09, 3.14);
INSERT INTO public.fact_sales VALUES (286, 26, 200, 28, 'INV-36216900061', 286, 18, 614.34, 18.000, 4.750, 19.00, 28.50);
INSERT INTO public.fact_sales VALUES (287, 383, 70, 6, 'INV-36404500072', 287, 24, 594.00, 18.000, 4.750, 16.50, 24.75);
INSERT INTO public.fact_sales VALUES (288, 158, 24, 14, 'INV-36462000027', 288, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (289, 321, 251, 115, 'INV-36806800008', 289, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (290, 321, 70, 63, 'INV-36807300061', 290, 24, 120.00, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (291, 242, 105, 92, 'INV-36949800014', 291, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (292, 86, 183, 10, 'INV-37042500001', 292, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (293, 320, 198, 56, 'INV-37111700127', 293, 24, 809.76, 18.000, 4.750, 22.49, 33.74);
INSERT INTO public.fact_sales VALUES (294, 116, 213, 11, 'INV-37220800003', 294, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (295, 89, 296, 127, 'INV-37450700091', 295, 24, 408.00, 18.000, 4.750, 11.33, 17.00);
INSERT INTO public.fact_sales VALUES (296, 11, 307, 111, 'INV-37500500041', 296, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (297, 41, 160, 10, 'INV-37600400009', 297, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (298, 235, 45, 119, 'INV-37698600076', 298, 24, 630.00, 18.000, 4.750, 16.17, 24.26);
INSERT INTO public.fact_sales VALUES (299, 49, 139, 14, 'INV-37767400017', 299, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (300, 340, 201, 116, 'INV-37852500001', 300, 48, 540.00, 18.000, 4.750, 7.50, 11.25);
INSERT INTO public.fact_sales VALUES (301, 340, 34, 115, 'INV-37877300003', 301, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (302, 352, 315, 20, 'INV-38130700007', 302, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (303, 98, 276, 115, 'INV-38217000009', 303, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (304, 55, 337, 130, 'INV-38240500009', 304, 24, 126.00, 18.000, 4.750, 3.50, 5.25);
INSERT INTO public.fact_sales VALUES (305, 199, 42, 129, 'INV-38362800034', 305, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (306, 199, 145, 129, 'INV-38383500018', 306, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (307, 169, 61, 54, 'INV-38444900083', 307, 24, 630.00, 18.000, 4.750, 17.50, 26.25);
INSERT INTO public.fact_sales VALUES (308, 401, 45, 63, 'INV-38493300104', 308, 24, 121.68, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (309, 12, 138, 10, 'INV-38794400036', 309, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (310, 12, 311, 103, 'INV-38813800005', 310, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (311, 264, 143, 112, 'INV-39028600022', 311, 24, 486.00, 18.000, 4.750, 13.50, 20.25);
INSERT INTO public.fact_sales VALUES (312, 114, 102, 103, 'INV-39354900018', 312, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (313, 244, 63, 10, 'INV-39572700002', 313, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (314, 137, 27, 129, 'INV-39741900013', 314, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (315, 391, 45, 68, 'INV-39761000081', 315, 24, 486.00, 18.000, 4.750, 13.50, 20.25);
INSERT INTO public.fact_sales VALUES (316, 148, 35, 61, 'INV-39896400020', 316, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (317, 5, 263, 135, 'INV-39918600020', 317, 24, 378.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (318, 48, 292, 61, 'INV-39939700024', 318, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (319, 207, 47, 61, 'INV-40056200074', 319, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (320, 143, 83, 81, 'INV-40121000019', 320, 24, 560.64, 18.000, 4.750, 15.57, 23.36);
INSERT INTO public.fact_sales VALUES (321, 131, 323, 129, 'INV-40262300007', 321, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (322, 131, 255, 129, 'INV-40276100001', 322, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (323, 103, 284, 39, 'INV-40313800002', 323, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (324, 338, 138, 10, 'INV-40587500037', 324, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (325, 201, 151, 10, 'INV-40648400016', 325, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (326, 22, 306, 81, 'INV-40944700012', 326, 24, 560.64, 18.000, 4.750, 15.57, 23.36);
INSERT INTO public.fact_sales VALUES (327, 35, 13, 35, 'INV-41070000034', 327, 48, 576.00, 18.000, 4.750, 8.00, 12.00);
INSERT INTO public.fact_sales VALUES (328, 122, 132, 10, 'INV-41315600003', 328, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (329, 341, 114, 74, 'INV-41451100015', 329, 24, 594.00, 18.000, 4.750, 16.50, 24.75);
INSERT INTO public.fact_sales VALUES (330, 108, 217, 90, 'INV-41635600012', 330, 24, 138.00, 18.000, 4.750, 4.34, 6.51);
INSERT INTO public.fact_sales VALUES (331, 204, 130, 42, 'INV-41741600008', 331, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (332, 1, 120, 109, 'INV-41974000258', 332, 24, 593.76, 18.000, 4.750, 16.49, 24.74);
INSERT INTO public.fact_sales VALUES (333, 1, 28, 88, 'INV-41999200005', 333, 48, 125.28, 18.000, 4.750, 1.74, 2.61);
INSERT INTO public.fact_sales VALUES (334, 117, 206, 129, 'INV-42030900014', 334, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (335, 83, 5, 61, 'INV-42329500004', 335, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (336, 263, 175, 63, 'INV-42363900003', 336, 24, 122.88, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (337, 263, 150, 115, 'INV-42371900008', 337, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (338, 40, 296, 31, 'INV-42549200024', 338, 24, 810.00, 18.000, 4.750, 21.00, 31.50);
INSERT INTO public.fact_sales VALUES (339, 40, 194, 4, 'INV-42572100110', 339, 24, 288.00, 18.000, 4.750, 8.00, 12.00);
INSERT INTO public.fact_sales VALUES (340, 226, 328, 94, 'INV-42745700003', 340, 24, 288.00, 18.000, 4.750, 8.00, 12.00);
INSERT INTO public.fact_sales VALUES (341, 217, 126, 14, 'INV-42783300009', 341, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (342, 206, 15, 28, 'INV-42987400019', 342, 18, 513.00, 18.000, 4.750, 19.00, 28.50);
INSERT INTO public.fact_sales VALUES (343, 10, 65, 92, 'INV-43188900020', 343, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (344, 33, 279, 61, 'INV-43202000119', 344, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (345, 127, 146, 3, 'INV-43673900001', 345, 24, 360.00, 18.000, 4.750, 10.00, 15.00);
INSERT INTO public.fact_sales VALUES (346, 281, 315, 8, 'INV-43739100001', 346, 24, 486.00, 18.000, 4.750, 13.50, 20.25);
INSERT INTO public.fact_sales VALUES (347, 356, 32, 130, 'INV-43754900017', 347, 24, 126.00, 18.000, 4.750, 3.50, 5.25);
INSERT INTO public.fact_sales VALUES (348, 356, 73, 63, 'INV-43775000099', 348, 24, 122.88, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (349, 295, 110, 45, 'INV-44181200006', 349, 48, 252.00, 18.000, 4.750, 3.50, 5.25);
INSERT INTO public.fact_sales VALUES (350, 323, 286, 98, 'INV-44535900029', 350, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (351, 279, 11, 9, 'INV-44657000007', 351, 24, 576.00, 18.000, 4.750, 15.00, 22.50);
INSERT INTO public.fact_sales VALUES (352, 246, 214, 48, 'INV-44762300004', 352, 24, 162.00, 18.000, 4.750, 4.48, 6.72);
INSERT INTO public.fact_sales VALUES (353, 77, 122, 103, 'INV-45221200004', 353, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (354, 300, 224, 10, 'INV-45249300018', 354, 24, 120.72, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (355, 254, 85, 40, 'INV-45259800013', 355, 24, 611.76, 18.000, 4.750, 15.99, 23.99);
INSERT INTO public.fact_sales VALUES (356, 294, 249, 23, 'INV-45422400058', 356, 24, 270.00, 18.000, 4.750, 7.50, 11.25);
INSERT INTO public.fact_sales VALUES (357, 94, 159, 110, 'INV-45697000023', 357, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (358, 94, 269, 98, 'INV-45713700030', 358, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (359, 153, 86, 41, 'INV-45769000001', 359, 24, 393.12, 18.000, 4.750, 11.50, 17.25);
INSERT INTO public.fact_sales VALUES (360, 387, 241, 103, 'INV-46024300061', 360, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (361, 387, 282, 76, 'INV-46060300006', 361, 24, 360.00, 18.000, 4.750, 10.00, 15.00);
INSERT INTO public.fact_sales VALUES (362, 359, 32, 115, 'INV-46063500002', 362, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (363, 359, 244, 129, 'INV-46077300008', 363, 24, 597.36, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (364, 80, 163, 110, 'INV-46171300005', 364, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (365, 362, 301, 111, 'INV-46238300024', 365, 24, 396.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (366, 349, 184, 61, 'INV-46285000016', 366, 24, 629.76, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (367, 27, 17, 10, 'INV-46450500009', 367, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (368, 87, 21, 11, 'INV-46483600023', 368, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (369, 2, 47, 135, 'INV-46617100120', 369, 24, 396.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (370, 350, 215, 110, 'INV-46776900019', 370, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (371, 53, 170, 18, 'INV-46914500010', 371, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (372, 230, 265, 11, 'INV-47125500011', 372, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (373, 230, 307, 17, 'INV-47136400013', 373, 24, 414.00, 18.000, 4.750, 11.50, 17.25);
INSERT INTO public.fact_sales VALUES (374, 288, 128, 103, 'INV-47179400012', 374, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (375, 288, 48, 73, 'INV-47185500016', 375, 48, 244.32, 18.000, 4.750, 3.39, 5.09);
INSERT INTO public.fact_sales VALUES (376, 327, 277, 38, 'INV-47324700004', 376, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (377, 136, 200, 114, 'INV-47374800146', 377, 24, 252.00, 18.000, 4.750, 7.00, 10.50);
INSERT INTO public.fact_sales VALUES (378, 367, 106, 10, 'INV-47508600032', 378, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (379, 367, 322, 103, 'INV-47522800002', 379, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (380, 91, 307, 129, 'INV-47801900002', 380, 24, 629.76, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (381, 405, 257, 103, 'INV-48373400008', 381, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (382, 330, 190, 10, 'INV-48407800022', 382, 24, 120.24, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (383, 330, 222, 11, 'INV-48410500005', 383, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (384, 252, 157, 61, 'INV-48657600082', 384, 24, 629.76, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (385, 252, 271, 63, 'INV-48678000024', 385, 24, 122.88, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (386, 63, 125, 113, 'INV-48691800022', 386, 24, 324.72, 18.000, 4.750, 9.02, 13.53);
INSERT INTO public.fact_sales VALUES (387, 115, 166, 63, 'INV-48829000021', 387, 24, 122.88, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (388, 400, 334, 18, 'INV-48893000092', 388, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (389, 378, 245, 61, 'INV-48949100046', 389, 24, 629.76, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (390, 121, 53, 100, 'INV-49060000007', 390, 1, 8.45, 0.020, 0.000, 4.93, 7.40);
INSERT INTO public.fact_sales VALUES (391, 104, 316, 38, 'INV-49076200094', 391, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (392, 93, 296, 56, 'INV-49233800023', 392, 24, 828.00, 18.000, 4.750, 22.49, 33.74);
INSERT INTO public.fact_sales VALUES (393, 307, 328, 46, 'INV-50074100003', 393, 24, 396.00, 18.000, 4.750, 11.00, 16.50);
INSERT INTO public.fact_sales VALUES (394, 220, 14, 98, 'INV-50083200070', 394, 24, 120.72, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (395, 220, 51, 92, 'INV-50084300030', 395, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (396, 395, 277, 9, 'INV-50205000019', 396, 24, 594.00, 18.000, 4.750, 15.00, 22.50);
INSERT INTO public.fact_sales VALUES (397, 382, 131, 36, 'INV-50390800007', 397, 24, 143.76, 18.000, 4.750, 3.50, 5.25);
INSERT INTO public.fact_sales VALUES (398, 149, 141, 103, 'INV-50513400004', 398, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (399, 70, 249, 60, 'INV-50530800062', 399, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (400, 78, 82, 130, 'INV-50844700001', 400, 24, 143.76, 18.000, 4.750, 3.50, 5.25);
INSERT INTO public.fact_sales VALUES (401, 273, 88, 103, 'INV-51273500011', 401, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (402, 126, 120, 38, 'INV-51729800050', 402, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (403, 32, 89, 8, 'INV-51816900026', 403, 24, 503.76, 18.000, 4.750, 13.50, 20.25);
INSERT INTO public.fact_sales VALUES (404, 32, 313, 136, 'INV-51821100087', 404, 24, 362.64, 18.000, 4.750, 10.07, 15.11);
INSERT INTO public.fact_sales VALUES (405, 152, 99, 51, 'INV-51849700005', 405, 24, 396.00, 18.000, 4.750, 11.00, 16.50);
INSERT INTO public.fact_sales VALUES (406, 351, 23, 122, 'INV-51909100004', 406, 24, 629.76, 18.000, 4.750, 17.49, 26.24);
INSERT INTO public.fact_sales VALUES (407, 261, 55, 51, 'INV-51976600097', 407, 24, 396.00, 18.000, 4.750, 11.00, 16.50);
INSERT INTO public.fact_sales VALUES (408, 261, 142, 10, 'INV-51986100009', 408, 24, 120.72, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (409, 326, 250, 59, 'INV-52050200033', 409, 48, 150.72, 18.000, 4.750, 2.09, 3.14);
INSERT INTO public.fact_sales VALUES (410, 228, 120, 128, 'INV-52080200044', 410, 24, 750.24, 18.000, 4.750, 20.84, 31.26);
INSERT INTO public.fact_sales VALUES (411, 166, 117, 38, 'INV-52120700005', 411, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (412, 142, 129, 11, 'INV-52141800012', 412, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (413, 328, 77, 18, 'INV-52191300038', 413, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (414, 44, 228, 34, 'INV-52364000027', 414, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (415, 182, 172, 67, 'INV-52601000052', 415, 24, 306.00, 18.000, 4.750, 8.50, 12.75);
INSERT INTO public.fact_sales VALUES (416, 202, 187, 129, 'INV-52783500017', 416, 24, 629.76, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (417, 157, 89, 10, 'INV-52892900062', 417, 24, 120.72, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (418, 184, 70, 10, 'INV-52923000052', 418, 24, 120.72, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (419, 184, 12, 48, 'INV-52933800062', 419, 24, 162.00, 18.000, 4.750, 4.48, 6.72);
INSERT INTO public.fact_sales VALUES (420, 56, 296, 50, 'INV-52939900025', 420, 24, 540.00, 18.000, 4.750, 15.00, 22.50);
INSERT INTO public.fact_sales VALUES (421, 239, 228, 41, 'INV-53080700037', 421, 24, 414.00, 18.000, 4.750, 11.50, 17.25);
INSERT INTO public.fact_sales VALUES (422, 164, 60, 132, 'INV-53216800007', 422, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (423, 135, 224, 11, 'INV-53276400001', 423, 48, 133.92, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (424, 232, 108, 33, 'INV-53370200014', 424, 48, 221.28, 18.000, 4.750, 3.07, 4.61);
INSERT INTO public.fact_sales VALUES (425, 165, 1, 92, 'INV-53475000048', 425, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (426, 205, 184, 89, 'INV-53506500040', 426, 24, 629.76, 18.000, 4.750, 16.50, 24.75);
INSERT INTO public.fact_sales VALUES (427, 110, 2, 84, 'INV-53551600062', 427, 24, 306.00, 18.000, 4.750, 9.00, 13.50);
INSERT INTO public.fact_sales VALUES (428, 325, 226, 110, 'INV-53610600015', 428, 24, 188.40, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (429, 62, 136, 78, 'INV-53693800007', 429, 24, 1074.24, 18.000, 4.750, 29.84, 44.76);
INSERT INTO public.fact_sales VALUES (430, 69, 69, 63, 'INV-53895000004', 430, 24, 131.76, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (431, 231, 19, 10, 'INV-53983200009', 431, 24, 120.72, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (432, 231, 10, 10, 'INV-53983700003', 432, 24, 120.72, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (433, 231, 178, 54, 'INV-53993300012', 433, 24, 648.00, 18.000, 4.750, 17.50, 26.25);
INSERT INTO public.fact_sales VALUES (434, 71, 173, 98, 'INV-54022200022', 434, 24, 120.72, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (435, 190, 89, 61, 'INV-54239700015', 435, 24, 629.76, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (436, 111, 306, 56, 'INV-54431600009', 436, 24, 828.00, 18.000, 4.750, 22.49, 33.74);
INSERT INTO public.fact_sales VALUES (437, 76, 305, 81, 'INV-54617200006', 437, 24, 572.88, 18.000, 4.750, 15.57, 23.36);
INSERT INTO public.fact_sales VALUES (438, 76, 297, 107, 'INV-54620900053', 438, 24, 755.76, 18.000, 4.750, 20.99, 31.49);
INSERT INTO public.fact_sales VALUES (439, 147, 56, 98, 'INV-54702200004', 439, 24, 126.00, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (440, 324, 120, 21, 'INV-54966200005', 440, 24, 630.00, 18.000, 4.750, 17.50, 26.25);
INSERT INTO public.fact_sales VALUES (441, 289, 45, 136, 'INV-55001100088', 441, 24, 362.64, 18.000, 4.750, 10.07, 15.11);
INSERT INTO public.fact_sales VALUES (442, 289, 203, 125, 'INV-55033100005', 442, 48, 403.20, 18.000, 4.750, 5.60, 8.40);
INSERT INTO public.fact_sales VALUES (443, 243, 247, 98, 'INV-55066700036', 443, 24, 126.00, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (444, 243, 71, 10, 'INV-55072800004', 444, 24, 126.00, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (445, 386, 107, 11, 'INV-55099000002', 445, 48, 144.00, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (446, 380, 22, 122, 'INV-55253600010', 446, 24, 629.76, 18.000, 4.750, 17.49, 26.24);
INSERT INTO public.fact_sales VALUES (447, 72, 64, 41, 'INV-55278600027', 447, 24, 414.00, 18.000, 4.750, 11.50, 17.25);
INSERT INTO public.fact_sales VALUES (448, 275, 9, 11, 'INV-55375100003', 448, 48, 144.00, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (449, 236, 158, 131, 'INV-55580100009', 449, 24, 720.00, 18.000, 4.750, 20.00, 30.00);
INSERT INTO public.fact_sales VALUES (450, 46, 49, 18, 'INV-55669300096', 450, 24, 121.44, 18.000, 4.750, 3.37, 5.06);
INSERT INTO public.fact_sales VALUES (451, 185, 182, 98, 'INV-55893100015', 451, 24, 126.00, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (452, 84, 303, 59, 'INV-56091000021', 452, 48, 150.72, 18.000, 4.750, 2.09, 3.14);
INSERT INTO public.fact_sales VALUES (453, 21, 120, 65, 'INV-56141000023', 453, 24, 1386.00, 18.000, 4.750, 38.50, 57.75);
INSERT INTO public.fact_sales VALUES (454, 291, 156, 122, 'INV-56218000005', 454, 24, 629.76, 18.000, 4.750, 17.49, 26.24);
INSERT INTO public.fact_sales VALUES (455, 113, 214, 94, 'INV-56248200010', 455, 24, 288.00, 18.000, 4.750, 8.00, 12.00);
INSERT INTO public.fact_sales VALUES (456, 113, 231, 10, 'INV-56259600010', 456, 24, 126.00, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (457, 124, 196, 63, 'INV-56266200037', 457, 24, 131.76, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (458, 333, 268, 11, 'INV-56298700015', 458, 48, 144.00, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (459, 214, 174, 10, 'INV-56384900001', 459, 24, 126.00, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (460, 290, 49, 10, 'INV-56464000117', 460, 24, 126.00, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (461, 290, 133, 33, 'INV-56479000002', 461, 48, 234.24, 18.000, 4.750, 3.07, 4.61);
INSERT INTO public.fact_sales VALUES (462, 260, 249, 13, 'INV-56797100007', 462, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (463, 260, 249, 34, 'INV-56797100008', 463, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (464, 15, 246, 33, 'INV-57150000002', 464, 48, 234.24, 18.000, 4.750, 3.07, 4.61);
INSERT INTO public.fact_sales VALUES (465, 23, 165, 92, 'INV-57204700029', 465, 24, 119.28, 18.000, 4.750, 3.31, 4.97);
INSERT INTO public.fact_sales VALUES (466, 81, 212, 61, 'INV-57259800002', 466, 24, 629.76, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (467, 37, 136, 77, 'INV-57832100006', 467, 24, 672.24, 18.000, 4.750, 18.67, 28.01);
INSERT INTO public.fact_sales VALUES (468, 79, 94, 10, 'INV-58048000004', 468, 24, 126.00, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (469, 65, 30, 111, 'INV-58104600026', 469, 24, 396.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (470, 256, 296, 9, 'INV-58156200004', 470, 24, 630.72, 18.000, 4.750, 15.00, 22.50);
INSERT INTO public.fact_sales VALUES (471, 67, 223, 33, 'INV-58220300003', 471, 48, 234.24, 18.000, 4.750, 3.07, 4.61);
INSERT INTO public.fact_sales VALUES (472, 293, 129, 10, 'INV-58327900002', 472, 24, 126.00, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (473, 385, 307, 111, 'INV-58459800005', 473, 24, 396.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (474, 347, 111, 11, 'INV-58811600013', 474, 48, 144.00, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (475, 167, 6, 129, 'INV-58819600004', 475, 24, 629.76, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (476, 375, 4, 98, 'INV-58975200029', 476, 24, 126.00, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (477, 375, 107, 11, 'INV-58979200007', 477, 48, 144.00, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (478, 68, 285, 63, 'INV-59026500011', 478, 24, 131.76, 18.000, 4.750, 3.20, 4.80);
INSERT INTO public.fact_sales VALUES (479, 298, 147, 11, 'INV-59312000004', 479, 48, 144.00, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (480, 132, 65, 122, 'INV-59419300002', 480, 24, 629.76, 18.000, 4.750, 17.49, 26.24);
INSERT INTO public.fact_sales VALUES (481, 297, 107, 11, 'INV-59439500004', 481, 48, 144.00, 18.000, 4.750, 1.86, 2.79);
INSERT INTO public.fact_sales VALUES (482, 344, 294, 123, 'INV-59765100032', 482, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (483, 344, 307, 81, 'INV-59765600014', 483, 24, 572.88, 18.000, 4.750, 15.57, 23.36);
INSERT INTO public.fact_sales VALUES (484, 361, 115, 135, 'INV-59831800014', 484, 24, 396.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (485, 34, 300, 81, 'INV-59914100013', 485, 24, 572.88, 18.000, 4.750, 15.57, 23.36);
INSERT INTO public.fact_sales VALUES (486, 52, 304, 7, 'INV-60013900008', 486, 24, 288.00, 18.000, 4.750, 8.00, 12.00);
INSERT INTO public.fact_sales VALUES (487, 396, 140, 135, 'INV-60034500009', 487, 24, 396.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (488, 304, 30, 111, 'INV-60374400015', 488, 24, 396.00, 18.000, 4.750, 10.50, 15.75);
INSERT INTO public.fact_sales VALUES (489, 154, 136, 27, 'INV-60818000002', 489, 24, 828.00, 18.000, 4.750, 23.00, 34.50);
INSERT INTO public.fact_sales VALUES (490, 286, 218, 33, 'INV-61159800001', 490, 48, 234.24, 18.000, 4.750, 3.07, 4.61);
INSERT INTO public.fact_sales VALUES (491, 286, 261, 132, 'INV-61191300006', 491, 24, 359.76, 18.000, 4.750, 9.99, 14.99);
INSERT INTO public.fact_sales VALUES (492, 188, 251, 122, 'INV-61338500002', 492, 24, 629.76, 18.000, 4.750, 17.49, 26.24);
INSERT INTO public.fact_sales VALUES (493, 357, 154, 23, 'INV-61514700086', 493, 24, 288.00, 18.000, 4.750, 7.50, 11.25);
INSERT INTO public.fact_sales VALUES (494, 175, 220, 10, 'INV-61685800017', 494, 24, 126.00, 18.000, 4.750, 3.34, 5.01);
INSERT INTO public.fact_sales VALUES (495, 299, 243, 129, 'INV-61852300003', 495, 24, 629.76, 18.000, 4.750, 15.59, 23.39);
INSERT INTO public.fact_sales VALUES (496, 210, 155, 103, 'INV-61949600005', 496, 24, 198.00, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (497, 39, 281, 115, 'INV-62239900001', 497, 24, 206.64, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (498, 379, 316, 131, 'INV-62468000014', 498, 24, 720.00, 18.000, 4.750, 20.00, 30.00);
INSERT INTO public.fact_sales VALUES (499, 388, 229, 110, 'INV-62663300002', 499, 24, 198.00, 18.000, 4.750, 5.23, 7.85);
INSERT INTO public.fact_sales VALUES (500, 388, 137, 62, 'INV-62687400001', 500, 24, 629.76, 18.000, 4.750, 17.49, 26.24);


--
-- Data for Name: item; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (1, 643, 'JOSE CUERVO ESPECIAL SILVER W/1L CLASSIC MARGARITA MIX', 6, 750, 11.07, 16.61, 5, 20);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (2, 2229, 'CHRISTIAN BROS HOLIDAY NOG', 12, 750, 4.47, 6.71, 5, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (3, 4626, 'BUCHANAN DELUXE 12YR', 12, 750, 20.99, 31.49, 6, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (4, 5036, 'GLENLIVET 12YR', 12, 750, 24.48, 36.72, 14, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (5, 5153, 'GLENLIVET FOUNDERS RESERVE', 12, 750, 19.98, 29.97, 14, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (6, 5346, 'JOHNNIE WALKER RED', 12, 750, 13.5, 20.25, 6, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (7, 5486, 'MACALLAN 12 YR SINGLE MALT SCOTCH', 12, 750, 34.99, 52.49, 14, 2);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (8, 10550, 'BLACK VELVET TOASTED CARAMEL', 12, 750, 5.23, 7.85, 4, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (11, 10784, 'CROWN ROYAL SALTED CARAMEL', 12, 750, 17.49, 26.24, 5, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (12, 10791, 'CROWN ROYAL VANILLA', 12, 750, 15.59, 23.39, 4, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (14, 10802, 'CROWN ROYAL PEACH', 12, 750, 17.49, 26.24, 4, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (16, 10803, 'CROWN ROYAL REGAL APPLE MINI', 10, 300, 7.35, 11.03, 4, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (17, 10805, 'CROWN ROYAL REGAL APPLE', 24, 375, 8.0, 12.0, 4, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (18, 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 15.59, 23.39, 4, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (21, 11294, 'CROWN ROYAL', 24, 375, 8.0, 12.0, 4, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (22, 11296, 'CROWN ROYAL', 12, 750, 15.59, 23.39, 4, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (25, 11346, 'SEAGRAMS VO CANADIAN WHISKEY', 12, 750, 5.23, 7.85, 4, 19);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (26, 11774, 'BLACK VELVET', 24, 375, 3.07, 4.61, 4, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (29, 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 4, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (32, 11786, 'BLACK VELVET PET', 12, 750, 5.23, 7.85, 4, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (35, 11936, 'CANADIAN LTD WHISKY PET', 12, 750, 4.34, 6.51, 4, 19);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (36, 12404, 'CANADIAN LTD WHISKY', 24, 375, 2.05, 3.08, 4, 21);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (37, 12863, 'RICH & RARE APPLE', 12, 750, 5.0, 7.5, 4, 19);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (38, 14490, 'REVEL STOKE ROOT BEER', 12, 750, 8.34, 12.51, 4, 14);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (39, 14536, 'REVEL STOKE SMOREGASM TOASTED SMORES WHISKY', 12, 750, 9.02, 13.53, 4, 14);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (40, 15582, 'FINAGRENS IRISH WHISKEY', 12, 750, 10.07, 15.11, 19, 14);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (41, 15626, 'JAMESON', 12, 750, 15.99, 23.99, 19, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (44, 15644, 'JAMESON', 24, 375, 7.1, 10.65, 19, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (45, 15658, 'JAMESON CASKMATES STOUT', 12, 750, 16.49, 24.74, 19, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (46, 15818, 'PADDY OLD IRISH WHISKEY', 12, 750, 10.0, 15.0, 19, 19);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (47, 15830, 'PROPER NO. TWELVE', 12, 750, 14.0, 21.0, 19, 20);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (48, 16096, 'EVAN WILLIAMS BOTTLED IN BOND', 12, 750, 10.0, 15.0, 16, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (49, 16396, 'OLD FORESTER SIGNATURE 100PRF BOURBON', 12, 750, 11.8, 17.7, 3, 23);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (50, 16676, 'BASIL HAYDEN 8YR', 6, 750, 21.0, 31.5, 3, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (52, 16679, 'BASIL HAYDEN 10YR', 6, 750, 38.5, 57.75, 5, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (53, 17086, 'BULLEIT BOURBON', 12, 750, 16.5, 24.75, 3, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (54, 17206, 'CEDAR RIDGE BOURBON', 6, 750, 18.1, 27.15, 3, 4);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (55, 17207, 'BARREL PROOF BOURBON WHISKEY', 6, 750, 23.0, 34.5, 3, 4);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (56, 17916, 'ELIJAH CRAIG', 12, 750, 15.0, 22.5, 3, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (60, 17956, 'EVAN WILLIAMS STR BOURBON', 12, 750, 7.74, 11.61, 3, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (61, 18096, 'EVAN WILLIAMS 1783', 12, 750, 10.99, 16.49, 13, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (62, 18116, 'EVAN WILLIAMS BLACK PET', 12, 750, 8.5, 12.75, 3, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (63, 18348, 'FOUR ROSES SMALL BATCH', 6, 750, 16.17, 24.26, 3, 1);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (65, 18350, 'FOUR ROSES SINGLE BARREL', 6, 750, 21.17, 31.76, 18, 1);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (66, 19026, 'JIM BEAM BLACK', 12, 750, 13.5, 20.25, 3, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (67, 19064, 'JIM BEAM', 24, 375, 5.6, 8.4, 3, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (68, 19066, 'JIM BEAM', 12, 750, 10.5, 15.75, 3, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (70, 19096, 'JIM BEAM PET', 12, 750, 10.5, 15.75, 3, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (72, 19476, 'MAKERS MARK', 12, 750, 17.5, 26.25, 3, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (74, 20366, 'OLD FORESTER BOURBON 86PRF', 12, 750, 11.5, 17.25, 3, 23);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (75, 20536, 'KENTUCKY TAVERN', 12, 750, 4.25, 6.38, 3, 21);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (76, 20920, 'OLD TUB', 12, 750, 11.0, 16.5, 16, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (77, 21215, 'REBEL YELL KSBW 100PRF', 6, 750, 10.0, 15.0, 3, 29);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (78, 21806, 'VERY OLD BARTON 6YR 100PRF', 12, 750, 8.0, 12.0, 3, 19);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (79, 22156, 'WILD TURKEY 101', 12, 750, 14.0, 21.0, 3, 33);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (80, 22215, 'WOODFORD RESERVE', 12, 750, 22.49, 33.74, 3, 23);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (82, 22244, 'YELLOWSTONE SELECT', 6, 750, 20.0, 30.0, 3, 29);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (83, 22784, 'BEAM''S 8 STAR BL WHISKEY', 24, 375, 2.09, 3.14, 20, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (85, 23626, 'FIVE STAR PET', 12, 750, 3.5, 5.25, 20, 15);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (87, 23824, 'FIVE STAR', 24, 375, 2.09, 3.14, 20, 15);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (88, 23826, 'FIVE STAR', 12, 750, 3.5, 5.25, 20, 15);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (90, 24156, 'HAWKEYE BLENDED WHISKEY', 12, 750, 3.5, 5.25, 20, 29);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (91, 24706, 'MCCORMICK BLEND WHISKEY', 12, 750, 4.09, 6.14, 20, 31);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (92, 25604, 'SEAGRAMS 7 CROWN', 12, 375, 3.5, 5.25, 20, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (93, 26474, 'CEDAR RIDGE QUINTESSENTIAL AMERICAN SINGLE MALT', 6, 750, 29.84, 44.76, 14, 4);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (94, 26555, 'ELIJAH CRAIG RYE', 6, 750, 17.5, 26.25, 13, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (95, 26656, 'GEORGE DICKEL #12', 12, 750, 13.5, 20.25, 2, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (96, 26820, 'JACK DANIELS OLD #7 BLACK LABEL FLAT', 24, 375, 7.5, 11.25, 2, 23);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (97, 26826, 'JACK DANIELS OLD #7 BLACK LABEL', 12, 750, 15.57, 23.36, 2, 23);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (100, 27025, 'BULLEIT 95 RYE', 12, 750, 16.5, 24.75, 13, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (102, 27056, 'JIM BEAM RYE', 12, 750, 13.5, 20.25, 13, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (103, 27066, 'OLD OVERHOLT RYE', 12, 750, 11.54, 17.31, 13, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (104, 27125, 'TEMPLETON 6YR RYE', 6, 750, 22.75, 34.13, 13, 7);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (105, 27392, 'JIM BEAM MAPLE', 12, 750, 10.5, 15.75, 3, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (106, 27464, 'CEDAR RIDGE WHEAT WHISKEY', 6, 750, 18.67, 28.01, 20, 4);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (107, 27629, 'PRAIRIE FIRE', 12, 750, 9.09, 13.64, 20, 26);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (108, 27677, 'CODY ROAD SINGLE BARREL', 6, 750, 25.0, 37.5, 18, 6);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (109, 27682, 'JIM BEAM KENTUCKY FIRE', 12, 750, 11.0, 16.5, 20, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (110, 27697, 'BIRD DOG APPLE', 6, 750, 11.5, 17.25, 20, 32);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (111, 27783, 'JIM BEAM APPLE', 12, 750, 10.5, 15.75, 3, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (112, 27832, 'IOWA DISTILLING COMPANY STRAIGHT BOURBON WHISKEY', 6, 750, 19.95, 29.93, 3, 26);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (113, 28043, 'JIM BEAM VANILLA', 12, 750, 11.0, 16.5, 3, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (114, 28236, 'BOMBAY SAPPHIRE GIN', 12, 750, 13.5, 20.25, 15, 18);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (115, 28279, 'JIM BEAM PEACH', 12, 750, 10.5, 15.75, 3, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (116, 28350, 'BROKERS GIN', 12, 750, 11.5, 17.25, 15, 31);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (117, 28465, 'DRUMSHANBO GUNPOWDER GIN', 6, 750, 20.84, 31.26, 15, 13);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (118, 28627, 'HENDRICK''S GIN', 6, 1000, 21.17, 31.76, 15, 17);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (119, 28778, 'ROKU GIN', 6, 750, 16.5, 24.75, 15, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (120, 28858, 'TANQUERAY SEVILLA ORANGE', 12, 750, 13.5, 20.25, 15, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (121, 28866, 'TANQUERAY GIN', 12, 750, 13.5, 20.25, 15, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (123, 29710, 'CALIBER GIN', 12, 750, 3.21, 4.82, 17, 21);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (124, 32231, 'SEAGRAMS EXTRA DRY GIN MINI', 12, 500, 3.3, 4.95, 17, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (125, 32234, 'SEAGRAMS EXTRA DRY GIN', 24, 375, 3.39, 5.09, 17, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (126, 32235, 'SEAGRAMS EXTRA DRY GIN PET', 12, 750, 6.99, 10.49, 17, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (127, 33110, 'INDOGGO STRAWBERRY GIN', 12, 750, 15.0, 22.5, 9, 34);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (128, 33466, 'ABSOLUT LIME MINI', 10, 600, 5.88, 8.82, 8, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (129, 33658, 'SVEDKA MANGO PINEAPPLE', 12, 750, 8.25, 12.38, 8, 27);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (131, 33663, 'SVEDKA STRAWBERRY LEMONADE', 12, 750, 8.0, 12.0, 8, 27);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (132, 34006, 'ABSOLUT SWEDISH VODKA 80PRF', 12, 750, 9.99, 14.99, 12, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (134, 34014, 'ABSOLUT APEACH', 12, 750, 9.99, 14.99, 8, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (135, 34030, 'ABSOLUT CITRON', 12, 750, 9.99, 14.99, 8, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (136, 34036, 'ABSOLUT PEARS', 12, 750, 9.99, 14.99, 8, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (137, 34116, 'ABSOLUT MANDRIN', 12, 750, 9.99, 14.99, 8, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (138, 34162, 'BELVEDERE VODKA', 6, 1000, 20.62, 30.93, 12, 9);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (139, 34188, 'EFFEN VODKA', 6, 750, 12.5, 18.75, 12, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (140, 34422, 'GREY GOOSE', 6, 1000, 19.0, 28.5, 12, 18);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (143, 34433, 'GREY GOOSE', 12, 750, 18.49, 27.74, 12, 18);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (144, 34449, 'KETEL ONE CITROEN', 12, 750, 11.33, 17.0, 8, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (146, 34546, 'PEARL 80PRF', 12, 750, 7.0, 10.5, 12, 29);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (147, 34702, 'PEARL POMEGRANATE', 12, 750, 7.0, 10.5, 1, 29);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (148, 34786, 'STOLICHNAYA BLUEBERI', 12, 750, 9.99, 14.99, 8, 24);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (149, 34820, 'SVEDKA 80PRF', 12, 750, 8.0, 12.0, 11, 27);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (153, 34856, 'TANQUERAY STERLING VODKA', 12, 750, 7.0, 10.5, 12, 3);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (154, 34870, 'STOLICHNAYA RAZBERI', 12, 750, 9.99, 14.99, 8, 24);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (155, 35109, 'RUSSIAN STANDARD', 12, 750, 9.43, 14.15, 12, 8);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (156, 35315, 'BARTON VODKA PET', 12, 750, 3.37, 5.06, 11, 19);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (158, 35316, 'BARTON VODKA', 12, 750, 3.37, 5.06, 11, 21);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (159, 35354, 'ABSOLUT MANGO', 12, 750, 9.99, 14.99, 8, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (160, 35416, 'BURNETTS VODKA 80PRF', 12, 750, 4.48, 6.72, 11, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (162, 35914, 'FIVE O''CLOCK VODKA', 24, 375, 1.93, 2.9, 11, 15);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (163, 35916, 'FIVE O''CLOCK VODKA', 12, 750, 3.37, 5.06, 11, 15);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (164, 35926, 'FIVE O''CLOCK PET VODKA', 12, 750, 3.37, 5.06, 11, 15);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (166, 35944, 'FLEISCHMANNS 80PRF VODKA', 24, 375, 1.74, 2.61, 11, 19);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (167, 36122, 'DEEP EDDY 80PRF', 12, 750, 8.5, 12.75, 11, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (168, 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 11, 29);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (170, 36305, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 11, 29);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (174, 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 11, 29);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (177, 36468, 'EFFEN BLOOD ORANGE', 6, 750, 12.5, 18.75, 8, 11);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (178, 36606, 'DEEP EDDY ORANGE', 12, 750, 9.0, 13.5, 1, 10);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (179, 36618, 'NEW AMSTERDAM RASPBERRY', 12, 750, 7.5, 11.25, 1, 36);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (181, 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 11, 19);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (183, 36769, 'ABSOLUT GRAPEFRUIT', 12, 750, 9.99, 14.99, 8, 25);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (184, 36873, 'BLUE OX VODKA', 12, 750, 3.2, 4.8, 11, 22);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (191, 36878, 'FOUNDRY VODKA', 6, 750, 7.93, 11.9, 11, 12);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (192, 36886, 'MCCORMICK 80PRF VODKA', 12, 750, 3.31, 4.97, 11, 31);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (194, 65259, 'JAGERMEISTER LIQUEUR MINI MEISTERS', 12, 20, 4.93, 7.4, 7, 35);
INSERT INTO public.item OVERRIDING SYSTEM VALUE VALUES (196, 100794, 'RUMCHATA MINICHATAS SUMMER TUMBLER VAP', 12, 25, 5.0, 7.5, 5, 16);


--
-- Data for Name: sales; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (1, 'INV-13605000007', '2018-08-02', 197, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (2, 'INV-13613400005', '2018-08-02', 323, 149, 24, 297.12, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (3, 'INV-13814000011', '2018-08-13', 98, 22, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (4, 'INV-13872300019', '2018-08-15', 159, 148, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (5, 'INV-13995300015', '2018-08-22', 247, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (6, 'INV-14107200002', '2018-08-28', 296, 162, 48, 139.2, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (7, 'INV-14277600002', '2018-09-06', 222, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (8, 'INV-14306700001', '2018-09-07', 327, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (9, 'INV-14484200130', '2018-09-17', 77, 177, 24, 450.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (10, 'INV-14527200013', '2018-09-19', 259, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (11, 'INV-14689700001', '2018-09-26', 427, 108, 24, 900.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (12, 'INV-14851300029', '2018-10-04', 99, 54, 24, 651.6, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (13, 'INV-14878100004', '2018-10-05', 256, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (14, 'INV-14931100058', '2018-10-09', 115, 5, 24, 719.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (15, 'INV-14962200003', '2018-10-10', 39, 132, 24, 413.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (16, 'INV-15005400002', '2018-10-11', 169, 32, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (17, 'INV-15030700001', '2018-10-15', 341, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (18, 'INV-15135300028', '2018-10-18', 271, 118, 18, 571.68, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (19, 'INV-15180200008', '2018-10-22', 61, 97, 24, 560.64, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (20, 'INV-15231300026', '2018-10-23', 56, 139, 24, 450.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (21, 'INV-15426200023', '2018-11-01', 323, 26, 48, 221.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (22, 'INV-15468400013', '2018-11-05', 121, 41, 24, 575.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (23, 'INV-15549700016', '2018-11-07', 265, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (24, 'INV-15651600006', '2018-11-12', 165, 60, 24, 278.64, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (25, 'INV-15760100004', '2018-11-16', 287, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (26, 'INV-15986000068', '2018-11-29', 29, 191, 24, 285.6, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (27, 'INV-16308200087', '2018-12-13', 67, 41, 24, 575.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (28, 'INV-16364300024', '2018-12-17', 166, 124, 36, 178.2, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (29, 'INV-16461500007', '2018-12-20', 271, 153, 24, 252.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (30, 'INV-16500100045', '2018-12-21', 48, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (31, 'INV-16530400019', '2018-12-21', 318, 192, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (32, 'INV-16624200010', '2018-12-28', 69, 70, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (33, 'INV-16651600051', '2018-12-31', 173, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (34, 'INV-16816400007', '2019-01-08', 380, 125, 48, 244.32, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (35, 'INV-17358600026', '2019-02-05', 344, 125, 48, 244.32, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (36, 'INV-17363400002', '2019-02-05', 260, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (37, 'INV-17420300004', '2019-02-07', 220, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (38, 'INV-17579700034', '2019-02-15', 219, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (39, 'INV-17617800019', '2019-02-18', 71, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (40, 'INV-17652600027', '2019-02-19', 146, 18, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (41, 'INV-17665700125', '2019-02-20', 19, 128, 30, 264.6, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (42, 'INV-17818500150', '2019-02-27', 78, 90, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (43, 'INV-17945500004', '2019-03-06', 266, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (44, 'INV-17958200036', '2019-03-06', 191, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (45, 'INV-17995600027', '2019-03-07', 359, 21, 48, 576.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (46, 'INV-18049200019', '2019-03-11', 179, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (47, 'INV-18075800067', '2019-03-12', 32, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (48, 'INV-18116300029', '2019-03-13', 238, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (49, 'INV-18116500016', '2019-03-13', 234, 36, 48, 147.84, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (50, 'INV-18133700004', '2019-03-14', 1, 18, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (51, 'INV-18146900005', '2019-03-14', 218, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (52, 'INV-18197400003', '2019-03-18', 299, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (53, 'INV-18241500041', '2019-03-20', 74, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (54, 'INV-18272200055', '2019-03-21', 135, 140, 18, 607.5, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (55, 'INV-18316800002', '2019-03-25', 254, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (56, 'INV-18474600013', '2019-04-01', 16, 163, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (57, 'INV-18685700024', '2019-04-10', 141, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (58, 'INV-18773600030', '2019-04-15', 355, 87, 48, 150.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (59, 'INV-18800300018', '2019-04-16', 241, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (60, 'INV-18980300017', '2019-04-25', 253, 32, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (61, 'INV-19038800008', '2019-04-29', 319, 163, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (62, 'INV-19148500031', '2019-05-03', 141, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (63, 'INV-19222000020', '2019-05-07', 238, 163, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (64, 'INV-19277400054', '2019-05-10', 173, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (65, 'INV-19278200002', '2019-05-10', 334, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (66, 'INV-19370800061', '2019-05-15', 11, 160, 24, 161.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (67, 'INV-19453700012', '2019-05-20', 54, 88, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (68, 'INV-19586800007', '2019-05-24', 285, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (69, 'INV-19631200002', '2019-05-28', 342, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (70, 'INV-19707800004', '2019-05-31', 194, 18, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (71, 'INV-19711900018', '2019-05-31', 295, 83, 48, 150.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (72, 'INV-19725100049', '2019-05-31', 168, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (73, 'INV-19732200091', '2019-05-31', 170, 16, 60, 661.8, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (74, 'INV-19744200043', '2019-06-03', 271, 155, 24, 339.6, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (75, 'INV-19773700011', '2019-06-04', 196, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (76, 'INV-19822700011', '2019-06-05', 228, 163, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (77, 'INV-19885800026', '2019-06-10', 34, 184, 24, 115.2, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (78, 'INV-19934200021', '2019-06-11', 207, 72, 24, 630.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (79, 'INV-19941500012', '2019-06-11', 306, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (80, 'INV-19968500019', '2019-06-13', 112, 144, 24, 450.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (81, 'INV-19993100072', '2019-06-14', 131, 138, 18, 556.74, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (82, 'INV-20113000005', '2019-06-20', 63, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (83, 'INV-20151400014', '2019-06-21', 387, 129, 24, 297.12, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (84, 'INV-20161800007', '2019-06-24', 54, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (85, 'INV-20235600082', '2019-06-26', 19, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (86, 'INV-20383300045', '2019-07-03', 121, 158, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (87, 'INV-20726300073', '2019-07-19', 201, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (88, 'INV-20870100058', '2019-07-26', 201, 85, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (89, 'INV-20913100027', '2019-07-29', 235, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (90, 'INV-20976100041', '2019-08-01', 132, 100, 24, 594.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (91, 'INV-21165800063', '2019-08-12', 78, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (92, 'INV-21235700004', '2019-08-14', 329, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (93, 'INV-21413900110', '2019-08-22', 271, 153, 24, 252.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (94, 'INV-21464900121', '2019-08-26', 81, 7, 24, 1259.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (95, 'INV-21587400015', '2019-08-29', 3, 85, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (96, 'INV-22040400019', '2019-09-20', 243, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (97, 'INV-22088200083', '2019-09-24', 115, 68, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (98, 'INV-22127900022', '2019-09-25', 251, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (99, 'INV-22139900035', '2019-09-25', 376, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (100, 'INV-22215800010', '2019-09-30', 289, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (101, 'INV-22387800016', '2019-10-08', 109, 68, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (102, 'INV-22402600010', '2019-10-08', 234, 26, 48, 221.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (103, 'INV-22404900006', '2019-10-08', 56, 159, 24, 413.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (104, 'INV-22456400001', '2019-10-11', 246, 163, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (105, 'INV-22606500019', '2019-10-17', 123, 6, 24, 486.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (106, 'INV-22734600019', '2019-10-22', 268, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (107, 'INV-22997000004', '2019-11-04', 333, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (108, 'INV-23000600036', '2019-11-04', 189, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (109, 'INV-23390500005', '2019-11-21', 39, 183, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (110, 'INV-23410800036', '2019-11-23', 16, 163, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (111, 'INV-23510000011', '2019-11-26', 372, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (112, 'INV-23574300006', '2019-11-29', 257, 162, 48, 139.2, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (113, 'INV-23654100012', '2019-12-03', 234, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (114, 'INV-23729000038', '2019-12-06', 149, 111, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (115, 'INV-23768600002', '2019-12-09', 378, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (116, 'INV-23795800009', '2019-12-10', 179, 121, 24, 486.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (117, 'INV-23828400051', '2019-12-11', 29, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (118, 'INV-23851300043', '2019-12-11', 167, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (119, 'INV-23917300003', '2019-12-13', 386, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (120, 'INV-23956000048', '2019-12-16', 143, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (121, 'INV-23995000020', '2019-12-17', 238, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (122, 'INV-23997000010', '2019-12-17', 313, 26, 48, 221.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (123, 'INV-24020900011', '2019-12-18', 336, 17, 48, 576.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (124, 'INV-24163000002', '2019-12-26', 330, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (125, 'INV-24252800018', '2019-12-30', 54, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (126, 'INV-24422600097', '2020-01-08', 106, 4, 24, 881.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (127, 'INV-24462000007', '2020-01-09', 301, 194, 1, 7.4, 0.02, 0.0, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (128, 'INV-24489000007', '2020-01-10', 288, 18, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (129, 'INV-24544100021', '2020-01-14', 110, 79, 24, 504.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (130, 'INV-24705500018', '2020-01-21', 312, 196, 1, 7.5, 0.02, 0.0, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (131, 'INV-24719000025', '2020-01-21', 238, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (132, 'INV-24803800103', '2020-01-27', 32, 18, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (133, 'INV-24945400016', '2020-01-31', 280, 85, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (134, 'INV-24956000021', '2020-01-31', 192, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (135, 'INV-25022500055', '2020-02-04', 90, 102, 24, 486.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (136, 'INV-25065700013', '2020-02-06', 263, 91, 24, 147.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (137, 'INV-25094600019', '2020-02-07', 305, 68, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (138, 'INV-25213500019', '2020-02-13', 95, 184, 24, 115.2, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (139, 'INV-25218500014', '2020-02-13', 3, 8, 24, 243.12, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (140, 'INV-25239300126', '2020-02-14', 51, 85, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (141, 'INV-25323400015', '2020-02-19', 85, 79, 24, 504.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (142, 'INV-25325300002', '2020-02-19', 320, 114, 24, 486.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (143, 'INV-25379600014', '2020-02-21', 392, 132, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (144, 'INV-25590700050', '2020-03-03', 139, 104, 24, 819.12, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (145, 'INV-25677300001', '2020-03-06', 269, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (146, 'INV-25741300003', '2020-03-10', 156, 22, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (147, 'INV-25755700002', '2020-03-10', 61, 41, 24, 593.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (148, 'INV-25773900019', '2020-03-10', 368, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (149, 'INV-25798600030', '2020-03-11', 62, 32, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (150, 'INV-25838800008', '2020-03-12', 399, 26, 48, 221.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (151, 'INV-26024500019', '2020-03-20', 392, 132, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (152, 'INV-26025700036', '2020-03-20', 16, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (153, 'INV-26034000006', '2020-03-20', 53, 8, 24, 243.12, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (154, 'INV-26091200035', '2020-03-24', 172, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (155, 'INV-26099300019', '2020-03-24', 199, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (156, 'INV-26131000001', '2020-03-26', 34, 18, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (157, 'INV-26220600005', '2020-03-31', 353, 38, 24, 300.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (158, 'INV-26312500002', '2020-04-03', 266, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (159, 'INV-26354800005', '2020-04-07', 339, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (160, 'INV-26377800006', '2020-04-07', 226, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (161, 'INV-26438900011', '2020-04-10', 129, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (162, 'INV-26574500065', '2020-04-15', 180, 129, 24, 315.12, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (163, 'INV-26796400022', '2020-04-24', 379, 162, 48, 139.2, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (164, 'INV-26860700047', '2020-04-27', 59, 111, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (165, 'INV-27020000001', '2020-05-05', 181, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (166, 'INV-27027100072', '2020-05-05', 110, 121, 24, 486.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (167, 'INV-27098300020', '2020-05-08', 383, 149, 24, 297.12, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (168, 'INV-27267300070', '2020-05-15', 140, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (169, 'INV-27352000016', '2020-05-19', 345, 26, 48, 221.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (170, 'INV-27359100002', '2020-05-19', 372, 160, 24, 162.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (171, 'INV-27406100007', '2020-05-21', 263, 91, 24, 147.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (172, 'INV-27480600005', '2020-05-26', 385, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (173, 'INV-27538200054', '2020-05-28', 135, 56, 24, 540.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (174, 'INV-27543600087', '2020-05-28', 137, 68, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (175, 'INV-27555300035', '2020-05-28', 400, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (176, 'INV-27665900005', '2020-06-02', 390, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (177, 'INV-27712600009', '2020-06-04', 310, 143, 24, 665.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (178, 'INV-27720500019', '2020-06-04', 193, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (179, 'INV-27908000019', '2020-06-11', 195, 76, 24, 396.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (180, 'INV-27933900114', '2020-06-12', 100, 41, 24, 593.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (181, 'INV-27958000002', '2020-06-12', 375, 156, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (182, 'INV-28206000001', '2020-06-23', 151, 53, 24, 594.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (183, 'INV-28234000010', '2020-06-24', 135, 50, 24, 756.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (184, 'INV-28250400012', '2020-06-24', 357, 32, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (185, 'INV-28337000017', '2020-06-29', 189, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (186, 'INV-28537100020', '2020-07-07', 177, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (187, 'INV-28565500015', '2020-07-08', 159, 65, 24, 762.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (188, 'INV-28590200071', '2020-07-09', 115, 149, 24, 297.12, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (189, 'INV-28692200011', '2020-07-14', 115, 22, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (190, 'INV-28728600020', '2020-07-15', 163, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (191, 'INV-28771400048', '2020-07-16', 1, 146, 24, 252.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (192, 'INV-28890400005', '2020-07-21', 281, 8, 24, 243.12, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (193, 'INV-29111400029', '2020-07-30', 132, 53, 24, 594.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (194, 'INV-29135900020', '2020-07-31', 28, 32, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (195, 'INV-29165300047', '2020-08-03', 271, 103, 24, 415.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (196, 'INV-29296100001', '2020-08-07', 406, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (197, 'INV-29297200005', '2020-08-07', 197, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (198, 'INV-29313400010', '2020-08-07', 366, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (199, 'INV-29382600024', '2020-08-11', 212, 25, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (200, 'INV-29384600010', '2020-08-11', 352, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (201, 'INV-29396200023', '2020-08-11', 208, 1, 24, 398.64, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (202, 'INV-29408900009', '2020-08-11', 241, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (203, 'INV-29485000046', '2020-08-14', 182, 140, 18, 614.34, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (204, 'INV-29538600043', '2020-08-18', 112, 183, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (205, 'INV-29556000137', '2020-08-18', 110, 115, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (206, 'INV-29601900042', '2020-08-19', 85, 184, 24, 118.8, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (207, 'INV-29624000057', '2020-08-20', 323, 44, 48, 511.2, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (208, 'INV-29640500093', '2020-08-21', 50, 97, 24, 560.64, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (209, 'INV-29727700018', '2020-08-25', 340, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (210, 'INV-29751300015', '2020-08-26', 258, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (211, 'INV-29767500004', '2020-08-26', 328, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (212, 'INV-29857300001', '2020-08-31', 185, 167, 24, 306.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (213, 'INV-29980400012', '2020-09-04', 382, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (214, 'INV-30032300024', '2020-09-08', 331, 26, 48, 221.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (215, 'INV-30056200007', '2020-09-09', 37, 49, 24, 424.8, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (216, 'INV-30074800005', '2020-09-09', 206, 18, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (217, 'INV-30226000034', '2020-09-15', 118, 63, 24, 582.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (218, 'INV-30806900016', '2020-10-06', 232, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (219, 'INV-30833000006', '2020-10-07', 277, 32, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (220, 'INV-30854500032', '2020-10-08', 152, 123, 24, 115.68, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (221, 'INV-30877100007', '2020-10-09', 271, 111, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (222, 'INV-31017500102', '2020-10-14', 102, 107, 24, 327.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (223, 'INV-31019600006', '2020-10-14', 227, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (224, 'INV-31067400088', '2020-10-16', 14, 115, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (225, 'INV-31092700012', '2020-10-16', 254, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (226, 'INV-31093600025', '2020-10-16', 321, 37, 24, 180.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (227, 'INV-31113400012', '2020-10-16', 250, 95, 24, 486.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (228, 'INV-31117800010', '2020-10-19', 34, 12, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (229, 'INV-31185200008', '2020-10-20', 408, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (230, 'INV-31222000003', '2020-10-21', 163, 22, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (231, 'INV-31227400010', '2020-10-21', 304, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (232, 'INV-31372800003', '2020-10-26', 202, 22, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (233, 'INV-31405800007', '2020-10-27', 244, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (234, 'INV-31412600122', '2020-10-27', 68, 22, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (235, 'INV-31484400023', '2020-10-29', 44, 12, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (236, 'INV-31499100010', '2020-10-29', 282, 18, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (237, 'INV-31540800007', '2020-10-30', 213, 22, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (238, 'INV-31641200006', '2020-11-03', 283, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (239, 'INV-31655800003', '2020-11-04', 144, 22, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (240, 'INV-31680900013', '2020-11-04', 397, 156, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (241, 'INV-31821100006', '2020-11-10', 313, 22, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (242, 'INV-31830100003', '2020-11-10', 238, 192, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (243, 'INV-31833000001', '2020-11-10', 405, 129, 24, 315.12, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (244, 'INV-31862800085', '2020-11-11', 93, 2, 24, 161.04, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (245, 'INV-31883100002', '2020-11-12', 44, 184, 24, 118.8, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (246, 'INV-31888700002', '2020-11-12', 347, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (247, 'INV-32253500001', '2020-11-27', 284, 163, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (248, 'INV-32376200001', '2020-12-02', 187, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (249, 'INV-32486700005', '2020-12-07', 31, 105, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (250, 'INV-32793400073', '2020-12-16', 105, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (251, 'INV-32871200015', '2020-12-21', 80, 77, 24, 360.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (252, 'INV-32879600037', '2020-12-21', 209, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (253, 'INV-32992000128', '2020-12-24', 72, 50, 24, 756.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (254, 'INV-33208600014', '2021-01-05', 350, 192, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (255, 'INV-33336900008', '2021-01-11', 105, 18, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (256, 'INV-33481700033', '2021-01-15', 309, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (257, 'INV-33570100022', '2021-01-19', 118, 53, 24, 594.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (258, 'INV-33570700002', '2021-01-19', 154, 22, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (259, 'INV-33653800015', '2021-01-21', 1, 75, 24, 153.12, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (260, 'INV-33794900002', '2021-01-26', 103, 66, 24, 486.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (261, 'INV-34011300050', '2021-02-03', 76, 184, 24, 118.8, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (262, 'INV-34022400087', '2021-02-03', 26, 79, 24, 504.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (263, 'INV-34062800045', '2021-02-05', 182, 47, 24, 504.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (264, 'INV-34468800009', '2021-02-19', 170, 18, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (265, 'INV-34497300134', '2021-02-22', 19, 61, 24, 395.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (266, 'INV-34600800011', '2021-02-25', 157, 97, 24, 560.64, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (267, 'INV-34665500011', '2021-03-01', 315, 164, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (268, 'INV-34695900025', '2021-03-02', 348, 126, 24, 251.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (269, 'INV-34736200034', '2021-03-03', 215, 8, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (270, 'INV-34763600004', '2021-03-04', 307, 8, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (271, 'INV-34873200088', '2021-03-09', 110, 70, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (272, 'INV-34889000020', '2021-03-09', 344, 125, 48, 244.32, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (273, 'INV-34931300007', '2021-03-11', 216, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (274, 'INV-35006500075', '2021-03-15', 271, 56, 24, 540.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (275, 'INV-35037000008', '2021-03-15', 317, 32, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (276, 'INV-35234100010', '2021-03-23', 112, 116, 24, 414.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (277, 'INV-35310300027', '2021-03-25', 3, 140, 18, 614.34, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (278, 'INV-35327600033', '2021-03-25', 39, 18, 24, 561.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (279, 'INV-35481200090', '2021-03-31', 29, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (280, 'INV-35501300001', '2021-04-01', 290, 112, 24, 718.32, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (281, 'INV-35826900002', '2021-04-15', 391, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (282, 'INV-35883700001', '2021-04-16', 285, 26, 48, 221.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (283, 'INV-35994800017', '2021-04-21', 29, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (284, 'INV-36099500061', '2021-04-26', 271, 136, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (285, 'INV-36142800007', '2021-04-27', 288, 83, 48, 150.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (286, 'INV-36216900061', '2021-04-29', 292, 140, 18, 614.34, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (287, 'INV-36404500072', '2021-05-06', 95, 53, 24, 594.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (288, 'INV-36462000027', '2021-05-07', 141, 163, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (289, 'INV-36806800008', '2021-05-20', 87, 8, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (290, 'INV-36807300061', '2021-05-20', 95, 184, 24, 120.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (291, 'INV-36949800014', '2021-05-25', 177, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (292, 'INV-37042500001', '2021-05-28', 357, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (293, 'INV-37111700127', '2021-06-02', 43, 80, 24, 809.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (294, 'INV-37220800003', '2021-06-05', 362, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (295, 'INV-37450700091', '2021-06-14', 271, 144, 24, 408.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (296, 'INV-37500500041', '2021-06-15', 118, 70, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (297, 'INV-37600400009', '2021-06-17', 326, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (298, 'INV-37698600076', '2021-06-22', 115, 63, 24, 630.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (299, 'INV-37767400017', '2021-06-24', 147, 163, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (300, 'INV-37852500001', '2021-06-28', 354, 96, 48, 540.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (301, 'INV-37877300003', '2021-06-28', 342, 8, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (302, 'INV-38130700007', '2021-07-07', 215, 111, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (303, 'INV-38217000009', '2021-07-09', 224, 8, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (304, 'INV-38240500009', '2021-07-12', 18, 85, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (305, 'INV-38362800034', '2021-07-15', 68, 18, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (306, 'INV-38383500018', '2021-07-15', 138, 18, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (307, 'INV-38444900083', '2021-07-19', 78, 72, 24, 630.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (308, 'INV-38493300104', '2021-07-20', 115, 184, 24, 121.68, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (309, 'INV-38794400036', '2021-07-30', 308, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (310, 'INV-38813800005', '2021-07-30', 262, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (311, 'INV-39028600022', '2021-08-09', 198, 6, 24, 486.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (312, 'INV-39354900018', '2021-08-19', 151, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (313, 'INV-39572700002', '2021-08-26', 225, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (314, 'INV-39741900013', '2021-09-01', 402, 18, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (315, 'INV-39761000081', '2021-09-02', 115, 120, 24, 486.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (316, 'INV-39896400020', '2021-09-08', 163, 22, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (317, 'INV-39918600020', '2021-09-09', 200, 68, 24, 378.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (318, 'INV-39939700024', '2021-09-10', 158, 22, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (319, 'INV-40056200074', '2021-09-14', 72, 22, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (320, 'INV-40121000019', '2021-09-15', 210, 97, 24, 560.64, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (321, 'INV-40262300007', '2021-09-21', 188, 18, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (322, 'INV-40276100001', '2021-09-21', 311, 18, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (323, 'INV-40313800002', '2021-09-22', 105, 154, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (324, 'INV-40587500037', '2021-09-30', 308, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (325, 'INV-40648400016', '2021-10-04', 249, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (326, 'INV-40944700012', '2021-10-13', 6, 97, 24, 560.64, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (327, 'INV-41070000034', '2021-10-18', 416, 21, 48, 576.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (328, 'INV-41315600003', '2021-10-25', 291, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (329, 'INV-41451100015', '2021-10-28', 63, 119, 24, 594.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (330, 'INV-41635600012', '2021-11-04', 414, 35, 24, 138.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (331, 'INV-41741600008', '2021-11-08', 175, 12, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (332, 'INV-41974000258', '2021-11-15', 417, 45, 24, 593.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (333, 'INV-41999200005', '2021-11-15', 367, 166, 48, 125.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (334, 'INV-42030900014', '2021-11-16', 204, 18, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (335, 'INV-42329500004', '2021-11-24', 211, 22, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (336, 'INV-42363900003', '2021-11-26', 381, 184, 24, 122.88, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (337, 'INV-42371900008', '2021-11-26', 31, 8, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (338, 'INV-42549200024', '2021-12-03', 271, 50, 24, 810.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (339, 'INV-42572100110', '2021-12-03', 213, 131, 24, 288.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (340, 'INV-42745700003', '2021-12-09', 24, 149, 24, 288.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (341, 'INV-42783300009', '2021-12-10', 16, 163, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (342, 'INV-42987400019', '2021-12-16', 307, 140, 18, 513.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (343, 'INV-43188900020', '2021-12-22', 183, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (344, 'INV-43202000119', '2021-12-23', 49, 22, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (345, 'INV-43673900001', '2022-01-11', 5, 46, 24, 360.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (346, 'INV-43739100001', '2022-01-12', 215, 121, 24, 486.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (347, 'INV-43754900017', '2022-01-13', 3, 85, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (348, 'INV-43775000099', '2022-01-13', 44, 184, 24, 122.88, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (349, 'INV-44181200006', '2022-01-27', 245, 92, 48, 252.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (350, 'INV-44535900029', '2022-02-08', 316, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (351, 'INV-44657000007', '2022-02-11', 217, 56, 24, 576.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (352, 'INV-44762300004', '2022-02-15', 403, 160, 24, 162.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (353, 'INV-45221200004', '2022-07-25', 296, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (354, 'INV-45249300018', '2022-07-26', 364, 170, 24, 120.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (355, 'INV-45259800013', '2022-03-03', 176, 41, 24, 611.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (356, 'INV-45422400058', '2022-08-02', 81, 179, 24, 270.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (357, 'INV-45697000023', '2022-03-18', 14, 32, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (358, 'INV-45713700030', '2022-03-18', 300, 174, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (359, 'INV-45769000001', '2022-03-21', 337, 74, 24, 393.12, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (360, 'INV-46024300061', '2022-03-30', 422, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (361, 'INV-46060300006', '2022-03-30', 23, 48, 24, 360.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (362, 'INV-46063500002', '2022-03-31', 3, 8, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (363, 'INV-46077300008', '2022-03-31', 10, 18, 24, 597.36, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (364, 'INV-46171300005', '2022-04-04', 421, 32, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (365, 'INV-46238300024', '2022-04-06', 85, 70, 24, 396.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (366, 'INV-46285000016', '2022-04-07', 39, 22, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (367, 'INV-46450500009', '2022-04-13', 240, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (368, 'INV-46483600023', '2022-04-14', 231, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (369, 'INV-46617100120', '2022-04-19', 72, 68, 24, 396.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (370, 'INV-46776900019', '2022-04-22', 363, 32, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (371, 'INV-46914500010', '2022-04-27', 410, 156, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (372, 'INV-47125500011', '2022-05-05', 223, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (373, 'INV-47136400013', '2022-05-05', 118, 110, 24, 414.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (374, 'INV-47179400012', '2022-05-06', 236, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (375, 'INV-47185500016', '2022-05-06', 332, 125, 48, 244.32, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (376, 'INV-47324700004', '2022-05-11', 19, 132, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (377, 'INV-47374800146', '2022-05-12', 292, 147, 24, 252.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (378, 'INV-47508600032', '2022-05-17', 252, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (379, 'INV-47522800002', '2022-05-17', 270, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (380, 'INV-47801900002', '2022-05-26', 118, 18, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (381, 'INV-48373400008', '2022-06-15', 134, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (382, 'INV-48407800022', '2022-06-16', 413, 170, 24, 120.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (383, 'INV-48410500005', '2022-06-16', 360, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (384, 'INV-48657600082', '2022-06-24', 15, 22, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (385, 'INV-48678000024', '2022-06-24', 407, 184, 24, 122.88, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (386, 'INV-48691800022', '2022-06-27', 59, 39, 24, 324.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (387, 'INV-48829000021', '2022-06-30', 221, 184, 24, 122.88, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (388, 'INV-48893000092', '2022-07-05', 47, 156, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (389, 'INV-48949100046', '2022-07-06', 46, 22, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (390, 'INV-49060000007', '2022-07-09', 279, 194, 1, 8.45, 0.02, 0.0, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (391, 'INV-49076200094', '2022-07-11', 106, 132, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (392, 'INV-49233800023', '2022-07-15', 271, 80, 24, 828.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (393, 'INV-50074100003', '2022-08-04', 24, 113, 24, 396.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (394, 'INV-50083200070', '2022-08-05', 248, 174, 24, 120.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (395, 'INV-50084300030', '2022-08-05', 148, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (396, 'INV-50205000019', '2022-08-10', 19, 56, 24, 594.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (397, 'INV-50390800007', '2022-08-17', 423, 88, 24, 143.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (398, 'INV-50513400004', '2022-08-19', 325, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (399, 'INV-50530800062', '2022-08-22', 81, 134, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (400, 'INV-50844700001', '2022-08-31', 294, 85, 24, 143.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (401, 'INV-51273500011', '2022-09-16', 237, 29, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (402, 'INV-51729800050', '2022-10-03', 417, 132, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (403, 'INV-51816900026', '2022-10-05', 65, 121, 24, 503.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (404, 'INV-51821100087', '2022-10-05', 89, 40, 24, 362.64, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (405, 'INV-51849700005', '2022-10-06', 56, 109, 24, 396.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (406, 'INV-51909100004', '2022-10-07', 111, 14, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (407, 'INV-51976600097', '2022-10-11', 45, 109, 24, 396.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (408, 'INV-51986100009', '2022-10-11', 233, 170, 24, 120.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (409, 'INV-52050200033', '2022-10-12', 338, 87, 48, 150.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (410, 'INV-52080200044', '2022-10-13', 417, 117, 24, 750.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (411, 'INV-52120700005', '2022-10-14', 126, 132, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (412, 'INV-52141800012', '2022-10-17', 127, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (413, 'INV-52191300038', '2022-10-18', 37, 156, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (414, 'INV-52364000027', '2022-10-24', 159, 136, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (415, 'INV-52601000052', '2022-10-31', 261, 62, 24, 306.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (416, 'INV-52783500017', '2022-11-04', 74, 18, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (417, 'INV-52892900062', '2022-11-09', 65, 170, 24, 120.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (418, 'INV-52923000052', '2022-11-10', 95, 170, 24, 120.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (419, 'INV-52933800062', '2022-11-10', 230, 160, 24, 162.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (420, 'INV-52939900025', '2022-11-11', 271, 127, 24, 540.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (421, 'INV-53080700037', '2022-11-16', 159, 74, 24, 414.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (422, 'INV-53216800007', '2022-11-21', 100, 137, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (423, 'INV-53276400001', '2022-11-22', 364, 168, 48, 133.92, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (424, 'INV-53370200014', '2022-11-25', 394, 26, 48, 221.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (425, 'INV-53475000048', '2022-11-29', 154, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (426, 'INV-53506500040', '2022-11-30', 39, 100, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (427, 'INV-53551600062', '2022-12-01', 8, 178, 24, 306.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (428, 'INV-53610600015', '2022-12-02', 203, 32, 24, 188.4, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (429, 'INV-53693800007', '2022-12-06', 424, 93, 24, 1074.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (430, 'INV-53895000004', '2022-12-12', 374, 184, 24, 131.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (431, 'INV-53983200009', '2022-12-14', 401, 170, 24, 120.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (432, 'INV-53983700003', '2022-12-14', 396, 170, 24, 120.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (433, 'INV-53993300012', '2022-12-14', 153, 72, 24, 648.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (434, 'INV-54022200022', '2022-12-15', 356, 174, 24, 120.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (435, 'INV-54239700015', '2022-12-21', 65, 22, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (436, 'INV-54431600009', '2022-12-28', 6, 80, 24, 828.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (437, 'INV-54617200006', '2023-01-04', 409, 97, 24, 572.88, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (438, 'INV-54620900053', '2023-01-04', 335, 3, 24, 755.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (439, 'INV-54702200004', '2023-01-06', 398, 174, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (440, 'INV-54966200005', '2023-01-16', 417, 94, 24, 630.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (441, 'INV-55001100088', '2023-01-17', 115, 40, 24, 362.64, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (442, 'INV-55033100005', '2023-01-17', 388, 67, 48, 403.2, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (443, 'INV-55066700036', '2023-01-18', 428, 174, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (444, 'INV-55072800004', '2023-01-18', 322, 170, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (445, 'INV-55099000002', '2023-01-19', 302, 168, 48, 144.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (446, 'INV-55253600010', '2023-01-24', 90, 14, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (447, 'INV-55278600027', '2023-01-25', 9, 74, 24, 414.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (448, 'INV-55375100003', '2023-01-27', 412, 168, 48, 144.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (449, 'INV-55580100009', '2023-02-06', 52, 82, 24, 720.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (450, 'INV-55669300096', '2023-02-08', 13, 156, 24, 121.44, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (451, 'INV-55893100015', '2023-02-15', 389, 174, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (452, 'INV-56091000021', '2023-02-22', 377, 87, 48, 150.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (453, 'INV-56141000023', '2023-02-23', 417, 52, 24, 1386.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (454, 'INV-56218000005', '2023-02-27', 70, 14, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (455, 'INV-56248200010', '2023-02-28', 403, 149, 24, 288.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (456, 'INV-56259600010', '2023-02-28', 358, 170, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (457, 'INV-56266200037', '2023-03-01', 36, 184, 24, 131.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (458, 'INV-56298700015', '2023-03-02', 298, 168, 48, 144.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (459, 'INV-56384900001', '2023-03-06', 384, 170, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (460, 'INV-56464000117', '2023-03-08', 13, 170, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (461, 'INV-56479000002', '2023-03-08', 277, 26, 48, 234.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (462, 'INV-56797100007', '2023-03-20', 81, 159, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (463, 'INV-56797100008', '2023-03-20', 81, 136, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (464, 'INV-57150000002', '2023-03-31', 361, 26, 48, 234.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (465, 'INV-57204700029', '2023-04-04', 149, 181, 24, 119.28, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (466, 'INV-57259800002', '2023-04-05', 186, 22, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (467, 'INV-57832100006', '2023-04-25', 424, 106, 24, 672.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (468, 'INV-58048000004', '2023-05-02', 345, 170, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (469, 'INV-58104600026', '2023-05-03', 123, 70, 24, 396.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (470, 'INV-58156200004', '2023-05-05', 271, 56, 24, 630.72, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (471, 'INV-58220300003', '2023-05-08', 430, 26, 48, 234.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (472, 'INV-58327900002', '2023-05-11', 127, 170, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (473, 'INV-58459800005', '2023-05-16', 118, 70, 24, 396.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (474, 'INV-58811600013', '2023-05-25', 229, 168, 48, 144.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (475, 'INV-58819600004', '2023-05-26', 104, 18, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (476, 'INV-58975200029', '2023-06-01', 144, 174, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (477, 'INV-58979200007', '2023-06-01', 302, 168, 48, 144.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (478, 'INV-59026500011', '2023-06-03', 370, 184, 24, 131.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (479, 'INV-59312000004', '2023-06-12', 411, 168, 48, 144.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (480, 'INV-59419300002', '2023-06-14', 183, 14, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (481, 'INV-59439500004', '2023-06-15', 302, 168, 48, 144.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (482, 'INV-59765100032', '2023-06-27', 112, 135, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (483, 'INV-59765600014', '2023-06-27', 118, 97, 24, 572.88, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (484, 'INV-59831800014', '2023-06-28', 429, 68, 24, 396.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (485, 'INV-59914100013', '2023-06-30', 369, 97, 24, 572.88, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (486, 'INV-60013900008', '2023-07-05', 205, 78, 24, 288.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (487, 'INV-60034500009', '2023-07-06', 26, 68, 24, 396.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (488, 'INV-60374400015', '2023-07-17', 123, 70, 24, 396.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (489, 'INV-60818000002', '2023-07-31', 424, 55, 24, 828.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (490, 'INV-61159800001', '2023-08-11', 395, 26, 48, 234.24, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (491, 'INV-61191300006', '2023-08-11', 92, 137, 24, 359.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (492, 'INV-61338500002', '2023-08-17', 87, 14, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (493, 'INV-61514700086', '2023-08-23', 11, 179, 24, 288.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (494, 'INV-61685800017', '2023-08-29', 130, 170, 24, 126.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (495, 'INV-61852300003', '2023-09-01', 349, 18, 24, 629.76, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (496, 'INV-61949600005', '2023-09-06', 351, 29, 24, 198.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (497, 'INV-62239900001', '2023-09-13', 93, 8, 24, 206.64, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (498, 'INV-62468000014', '2023-09-20', 106, 82, 24, 720.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (499, 'INV-62663300002', '2023-09-26', 371, 32, 24, 198.0, 18.0, 4.75, DEFAULT);
INSERT INTO public.sales OVERRIDING SYSTEM VALUE VALUES (500, 'INV-62687400001', '2023-09-26', 415, 11, 24, 629.76, 18.0, 4.75, DEFAULT);


--
-- Data for Name: staging_liquor_sales; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.staging_liquor_sales VALUES ('INV-24462000007', '2020-01-09', 5057, 'KUM & GO #535 / DES MOINES', '4960 E BROADWAY AVE', 'DES MOINES', '50317.0', NULL, 77, 'POLK', 1082000.0, 'IMPORTED CORDIALS & LIQUEURS', 192, 'MAST-JAGERMEISTER US, INC', 65259, 'JAGERMEISTER LIQUEUR MINI MEISTERS', 12, 20, 4.93, 7.4, 1, 7.4, 0.02, 0.0);
INSERT INTO public.staging_liquor_sales VALUES ('INV-49060000007', '2022-07-09', 4857, 'WESTLAND FAST BREAK', '1108 W AGENCY RD', 'WEST BURLINGTON', '52655', 'POINT(-91.169516 40.811817)', 29, 'DES MOINES', 1082100.0, 'IMPORTED CORDIALS & LIQUEURS', 192, 'MAST-JAGERMEISTER US, INC', 65259, 'JAGERMEISTER LIQUEUR MINI MEISTERS', 12, 20, 5.63, 8.45, 1, 8.45, 0.02, 0.0);
INSERT INTO public.staging_liquor_sales VALUES ('INV-24705500018', '2020-01-21', 5153, 'OAK STREET STATION LLC', '2403 US HWY 18', 'INWOOD', '51240.0', NULL, 60, 'LYON', 1701100.0, 'TEMPORARY & SPECIALTY PACKAGES', 305, 'MHW LTD', 100794, 'RUMCHATA MINICHATAS SUMMER TUMBLER VAP', 12, 25, 5.0, 7.5, 1, 7.5, 0.02, 0.0);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29396200023', '2020-08-11', 4203, 'LIQUOR AND TOBACCO OUTLET /', '620 W BREMER AVE', 'WAVERLY', '50677.0', 'POINT(-92.47898 42.725694)', 9, 'BREMER', 1701100.0, 'TEMPORARY & SPECIALTY PACKAGES', 395, 'PROXIMO', 643, 'JOSE CUERVO ESPECIAL SILVER W/1L CLASSIC MARGARITA MIX', 6, 750, 11.07, 16.61, 24, 398.64, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31862800085', '2020-11-11', 2625, 'HY-VEE WINE & SPIRITS #2 / DAVENPORT', '3301 W KIMBERLY RD', 'DAVENPORT', '52804.0', NULL, 82, 'SCOTT', 1701100.0, 'TEMPORARY & SPECIALTY PACKAGES', 259, 'HEAVEN HILL BRANDS', 2229, 'CHRISTIAN BROS HOLIDAY NOG', 12, 750, 4.47, 6.71, 24, 161.04, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-54620900053', '2023-01-04', 5351, 'DOWNTOWN LIQUOR', '1203 5TH ST.', 'SIOUX CITY', '51101', 'POINT(-96.39468 42.49535)', NULL, 'WOODBURY', 1012200.0, 'SCOTCH WHISKIES', 260, 'DIAGEO AMERICAS', 4626, 'BUCHANAN DELUXE 12YR', 12, 750, 20.99, 31.49, 24, 755.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-24422600097', '2020-01-08', 2648, 'HY-VEE #4 / WDM', '555 S 51ST ST', 'WEST DES MOINES', '50265.0', 'POINT(-93.773557 41.561197)', 77, 'POLK', 1012300.0, 'SINGLE MALT SCOTCH', 370, 'PERNOD RICARD USA', 5036, 'GLENLIVET 12YR', 12, 750, 24.48, 36.72, 24, 881.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-14931100058', '2018-10-09', 2665, 'HY-VEE / WAUKEE', '1005 E HICKMAN RD', 'WAUKEE', '50263', 'POINT(-93.854477 41.615059)', 25, 'DALLAS', 1012300.0, 'SINGLE MALT SCOTCH', 370, 'PERNOD RICARD USA', 5153, 'GLENLIVET FOUNDERS RESERVE', 12, 750, 19.98, 29.97, 24, 719.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-39028600022', '2021-08-09', 4137, 'FAREWAY STORES #989 / WAUKEE', '200 SE LAUREL ST', 'WAUKEE', '50263.0', 'POINT(-93.86786 41.614033)', 25, 'DALLAS', 1012200.0, 'SCOTCH WHISKIES', 260, 'DIAGEO AMERICAS', 5346, 'JOHNNIE WALKER RED', 12, 750, 13.5, 20.25, 24, 486.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-22606500019', '2019-10-17', 2675, 'HY-VEE #2 / CORALVILLE', '3285 CROSSPARK RD', 'CORALVILLE', '52241', 'POINT(-91.606271 41.721438)', 52, 'JOHNSON', 1012200.0, 'SCOTCH WHISKIES', 260.0, 'DIAGEO AMERICAS', 5346, 'JOHNNIE WALKER RED', 12, 750, 13.5, 20.25, 24, 486.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-21464900121', '2019-08-26', 2619, 'HY-VEE WINE AND SPIRITS / WDM', '1725  74TH ST', 'WEST DES MOINES', '50266', 'POINT(-93.808855 41.598515)', 77, 'POLK', 1012300.0, 'SINGLE MALT SCOTCH', 266.0, 'EDRINGTON GROUP USA LLC', 5486, 'MACALLAN 12 YR SINGLE MALT SCOTCH', 12, 750, 34.99, 52.49, 24, 1259.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-28890400005', '2020-07-21', 4884, 'TOBACCO HUT #11 / SIOUX CITY', '4523, MORNINGSIDE AVE', 'SIOUX CITY', '51106.0', 'POINT(-96.348659 42.470479)', 97, 'WOODBURY', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 10550, 'BLACK VELVET TOASTED CARAMEL', 12, 750, 6.75, 10.13, 24, 243.12, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-46063500002', '2022-03-31', 2130, 'SYCAMORE CONVENIENCE', '617 SYCAMORE', 'WATERLOO', '50703.0', 'POINT(-92.335358 42.497854)', 7, 'BLACK HAWK', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 10550, 'BLACK VELVET TOASTED CARAMEL', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34736200034', '2021-03-03', 4312, 'I-80 LIQUOR / COUNCIL BLUFFS', '2411 S 24TH ST #1', 'COUNCIL BLUFFS', '51501.0', 'POINT(-95.8792 41.238092)', 78, 'POTTAWATTAMIE', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 10550, 'BLACK VELVET TOASTED CARAMEL', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25218500014', '2020-02-13', 2130, 'SYCAMORE CONVENIENCE', '617 SYCAMORE', 'WATERLOO', '50703', 'POINT(-92.335358 42.497854)', 7, 'BLACK HAWK', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 10550, 'BLACK VELVET TOASTED CARAMEL', 12, 750, 6.75, 10.13, 24, 243.12, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-62239900001', '2023-09-13', 2625, 'HY-VEE WINE & SPIRITS #2 / DAVENPORT', '3301 W KIMBERLY RD', 'DAVENPORT', '52804', 'POINT(-90.62426399 41.557819979)', NULL, 'SCOTT', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 10550, 'BLACK VELVET TOASTED CARAMEL', 12, 750, 5.74, 8.61, 24, 206.64, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26034000006', '2020-03-20', 2566, 'HY-VEE FOOD STORE / KNOXVILLE', '813 N LINCOLN STE 1', 'KNOXVILLE', '50138.0', NULL, 63, 'MARION', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 10550, 'BLACK VELVET TOASTED CARAMEL', 12, 750, 6.75, 10.13, 24, 243.12, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34763600004', '2021-03-04', 5102, 'WILKIE LIQUORS', '724 1ST  ST  SE', 'MOUNT VERNON', '52314.0', 'POINT(-91.410401 41.918328)', 57, 'LINN', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 10550, 'BLACK VELVET TOASTED CARAMEL', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-42371900008', '2021-11-26', 2524, 'HY-VEE FOOD STORE / DUBUQUE', '3500 DODGE ST', 'DUBUQUE', '52001.0', NULL, 31, 'DUBUQUE', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 10550, 'BLACK VELVET TOASTED CARAMEL', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-36806800008', '2021-05-20', 2621, 'HY-VEE FOOD STORE #3 / SIOUX CITY', '3301 GORDON DR', 'SIOUX CITY', '51105.0', 'POINT(-96.364108 42.487752)', 97, 'WOODBURY', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 10550, 'BLACK VELVET TOASTED CARAMEL', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-38217000009', '2021-07-09', 4472, 'QUICK SHOP FOODS / CENTERVILLE', '1023 SOUTH MAIN', 'CENTERVILLE', '52544.0', 'POINT(-92.874182 40.724175)', 4, 'APPANOOSE', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 10550, 'BLACK VELVET TOASTED CARAMEL', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-37877300003', '2021-06-28', 5397, 'CASEY''S GENERAL STORE # 2774/AMANA', '617 42ND AVE', 'AMANA', '52203.0', 'POINT(-91.874686 41.801173)', 48, 'IOWA', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 10550, 'BLACK VELVET TOASTED CARAMEL', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-62687400001', '2023-09-26', 6190, 'HAWKS LIQUOR & TOBACCO / CORALVILLE', '2425 2ND STREET', 'CORALVILLE', '52241', 'POINT(-91.600443903 41.684719562)', NULL, 'JOHNSON', 1701100.0, 'TEMPORARY & SPECIALTY PACKAGES', 260, 'DIAGEO AMERICAS', 10784, 'CROWN ROYAL SALTED CARAMEL', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31117800010', '2020-10-19', 2528, 'HY-VEE FOOD STORE #3 / DES MOINES', '3221 SE 14TH ST', 'DES MOINES', '50315.0', NULL, 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10791, 'CROWN ROYAL VANILLA', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-41741600008', '2021-11-08', 3871, 'TARGET STORE T-0069 / WDM', '1800  35TH ST', 'WEST DES MOINES', '50266.0', 'POINT(-93.751998 41.598813)', 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10791, 'CROWN ROYAL VANILLA', 12, 750, 16.59, 24.89, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31484400023', '2020-10-29', 2548, 'HY-VEE FOOD STORE / ALTOONA', '100 8TH STREET SW', 'ALTOONA', '50009.0', 'POINT(-93.465301 41.644041)', 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10791, 'CROWN ROYAL VANILLA', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-56218000005', '2023-02-27', 2597, 'HY-VEE FOOD STORE / CHEROKEE', '1300 N. SECOND', 'CHEROKEE', '51012.0', 'POINT(-95.55262 42.76552)', NULL, 'CHEROKEE', 1012100, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10802, 'CROWN ROYAL PEACH', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-59419300002', '2023-06-14', 3949, 'WAL-MART 0751 / PELLA', '1650 WASHINGTON ST', 'PELLA', '50219.0', 'POINT(-92.933577976 41.412726008)', NULL, 'MARION', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10802, 'CROWN ROYAL PEACH', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-61338500002', '2023-08-17', 2621, 'HY-VEE FOOD STORE #3 / SIOUX CITY', '3301 GORDON DR', 'SIOUX CITY', '51105', 'POINT(-96.362866022 42.488984001)', NULL, 'WOODBURY', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10802, 'CROWN ROYAL PEACH', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-51909100004', '2022-10-07', 2658, 'HY-VEE FOOD STORE / MOUNT AYR', '201 N FILLMORE ST', 'MOUNT AYR', '50854', 'POINT(-94.238795 40.715937)', NULL, 'RINGGOLD', 1701100.0, 'TEMPORARY & SPECIALTY PACKAGES', 260, 'DIAGEO AMERICAS', 10802, 'CROWN ROYAL PEACH', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-55253600010', '2023-01-24', 2623, 'HY-VEE FOOD STORE #4 / SIOUX CITY', '2827 HAMILTON BLVD', 'SIOUX CITY', '51104', 'POINT(-96.41781 42.51984)', NULL, 'WOODBURY', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10802, 'CROWN ROYAL PEACH', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19732200091', '2019-05-31', 3833, 'WAL-MART 3394 / ATLANTIC', '1905 EAST 7TH ST', 'ATLANTIC', '50022', 'POINT(-94.98571 41.403853)', 15, 'CASS', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10803, 'CROWN ROYAL REGAL APPLE MINI', 10, 300, 7.35, 11.03, 60, 661.8, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-24020900011', '2019-12-18', 5353, 'NEW STAR / PELLA', '977 198TH PL.', 'PELLA', '50219', 'POINT(-92.953534 41.381055)', 63, 'MARION', 1012100.0, 'CANADIAN WHISKIES', 260.0, 'DIAGEO AMERICAS', 10805, 'CROWN ROYAL REGAL APPLE', 24, 375, 8.0, 12.0, 48, 576.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19707800004', '2019-05-31', 4091, 'FAREWAY STORES #705 / CLEAR LAKE', '910 HWY 18 W', 'CLEAR LAKE', '50428', 'POINT(-93.613385 43.105949)', 17, 'CERRO GORDO', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-24489000007', '2020-01-10', 4944, 'JIFFY EXPRESS / MARTENSDALE', '290, HWY 28', 'MARTENSDALE', '50160.0', 'POINT(-93.737459 41.373366)', 64, 'MARSHALL', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-24803800103', '2020-01-27', 2527, 'HY-VEE FOOD STORE #5 / DES MOINES', '1107 SE ARMY POST RD', 'DES MOINES', '50315.0', 'POINT(-93.602372 41.526289)', 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-52783500017', '2022-11-04', 2606, 'HY-VEE WINE AND SPIRITS / HUMBOLDT', '1011  13TH ST NORTH', 'HUMBOLDT', '50548.0', 'POINT(-94.22713 42.73326)', NULL, 'HUMBOLDT', 1012100, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-39741900013', '2021-09-01', 5916, 'ANOTHER ROUND / DEWITT', '622 S 6TH AVE', 'DEWITT', '52742.0', 'POINT(-90.539095 41.808535)', 23, 'CLINTON', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 16.59, 24.89, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-58819600004', '2023-05-26', 2644, 'HY-VEE FORT DODGE WINE AND SPIRITS', '1511 2ND AVE NORTH', 'FORT DODGE', '50501.0', 'POINT(-94.1775684149999 42.5082341500001)', NULL, 'WEBSTER', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34468800009', '2021-02-19', 3833, 'WAL-MART 3394 / ATLANTIC', '1905 EAST 7TH ST', 'ATLANTIC', '50022.0', 'POINT(-94.98571 41.403853)', 15, 'CASS', 1012100.0, 'CANADIAN WHISKIES', 260.0, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18133700004', '2019-03-14', 2106, 'HILLSTREET NEWS AND TOBACCO', '2217 COLLEGE', 'CEDAR FALLS', '50613', 'POINT(-92.455796 42.517182)', 7, 'BLACK HAWK', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-33336900008', '2021-01-11', 2647, 'HY-VEE #7 / CEDAR RAPIDS', '5050 EDGEWOOD RD', 'CEDAR RAPIDS', '52411.0', 'POINT(-91.701581 42.030129)', 57, 'LINN', 1012100.0, 'CANADIAN WHISKIES', 260.0, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-46077300008', '2022-03-31', 2478, 'PRAIRIE MEADOWS', 'ONE PRAIRIE MEADOWS DRIVE', 'ALTOONA', '50009.0', NULL, 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 17.49, 26.24, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-35327600033', '2021-03-25', 2536, 'HY-VEE / PLEASANT HILL', '4815 MAPLE DRIVE', 'PLEASANT HILL', '50317.0', 'POINT(-93.519187 41.598109)', 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 260.0, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 16.59, 24.89, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-61852300003', '2023-09-01', 5443, '1ST STOP BEVERAGE SHOP', '2839 EAST UNIVERSITY AVE.', 'DES MOINES', '50317', 'POINT(-93.561474976 41.600294016)', NULL, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-40262300007', '2021-09-21', 3997, 'WAL-MART 4606 / OSCEOLA', '2400 COLLEGE DR', 'OSCEOLA', '50213.0', 'POINT(-93.800214 41.024891)', 20, 'CLARKE', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 16.59, 24.89, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-30074800005', '2020-09-09', 4197, 'FAREWAY STORES #014 / SERGEANT BLUFF', '700  1ST ST', 'SERGEANT BLUFF', '51054.0', 'POINT(-96.353078 42.400504)', 97, 'WOODBURY', 1012100.0, 'CANADIAN WHISKIES', 260.0, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-40276100001', '2021-09-21', 5151, 'BREW IDA GROVE', '500, HWY 175', 'IDA GROVE', '51445.0', NULL, 47, 'IDA', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 16.59, 24.89, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-47801900002', '2022-05-26', 2666, 'HY-VEE FOOD STORE #2 / STATE ANKENY', '2510 SW STATE ST', 'ANKENY', '50023.0', 'POINT(-93.621928 41.705447)', 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31499100010', '2020-10-29', 4907, 'PRIME MART / CEDAR FALLS', '2323 MAIN ST', 'CEDAR FALLS', '50613.0', 'POINT(-92.44586 42.516198)', 7, 'BLACK HAWK', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-38362800034', '2021-07-15', 2594, 'HY-VEE FOOD STORE / SIOUX CITY', '4500 SERGEANT ROAD', 'SIOUX CITY', '51106.0', 'POINT(-96.346969 42.447396)', 97, 'WOODBURY', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 16.59, 24.89, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26131000001', '2020-03-26', 2528, 'HY-VEE FOOD STORE #3 / DES MOINES', '3221 SE 14TH ST', 'DES MOINES', '50315.0', NULL, 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-17652600027', '2019-02-19', 3625, 'WAL-MART 0892 / ANKENY', '1002 SE NATIONAL DR', 'ANKENY', '50021.0', 'POINT(-93.582348 41.704864)', 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 260.0, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-42030900014', '2021-11-16', 4192, 'FAREWAY STORES #044 / BETTENDORF', '3800 BELMONT RD', 'BETTENDORF', '52722.0', NULL, 82, 'SCOTT', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 16.59, 24.89, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-38383500018', '2021-07-15', 3456, 'QUICK SHOP / CLEAR LAKE', '904 N 8TH ST', 'CLEARLAKE', '50428.0', 'POINT(-93.378772 43.142868)', 17, 'CERRO GORDO', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 10807, 'CROWN ROYAL REGAL APPLE', 12, 750, 16.59, 24.89, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-41070000034', '2021-10-18', 6229, 'BEER THIRTY STORM LAKE / STORM LAKE', '205 E 7TH STREET', 'STORM LAKE', '50588.0', 'POINT(-95.198584 42.646794)', 11, 'BUENA VISTA', 1012100.0, 'CANADIAN WHISKIES', 260.0, 'DIAGEO AMERICAS', 11294, 'CROWN ROYAL', 24, 375, 8.0, 12.0, 48, 576.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-17995600027', '2019-03-07', 5530, 'YESWAY #1148 / MARSHALLTOWN', '1701 IOWA AVE E', 'MARSHALLTOWN', '50158', 'POINT(-92.88592 42.006852)', 64, 'MARSHALL', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11294, 'CROWN ROYAL', 24, 375, 8.0, 12.0, 48, 576.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-13814000011', '2018-08-13', 2629, 'HY-VEE FOOD STORE #2 / COUNCIL BLUFFS', '1745 MADISON AVE', 'COUNCIL BLUFFS', '51503.0', 'POINT(-95.825137 41.242732)', 78, 'POTTAWATTAMIE', 1012100.0, 'CANADIAN WHISKIES', 260.0, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31821100006', '2020-11-10', 5171, 'GARY''S LIQUOR & WINE LTD', '110, E JEFFERSON ST', 'DELAWARE', '52036.0', 'POINT(-91.344117 42.473764)', 28, 'DELAWARE', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-28692200011', '2020-07-14', 2665, 'HY-VEE / WAUKEE', '1005 E HICKMAN RD', 'WAUKEE', '50263', 'POINT(-93.854477 41.615059)', 25, 'DALLAS', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-40056200074', '2021-09-14', 2603, 'HY-VEE WINE AND SPIRITS / BETTENDORF', '2890 DEVILS GLEN ROAD', 'BETTENDORF', '52722.0', 'POINT(-90.483701 41.552338)', 82, 'SCOTT', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 16.59, 24.89, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-39939700024', '2021-09-10', 3769, 'WAL-MART 0753 / CEDAR FALL', '525 BRANDILYNN BLVD', 'CEDAR FALLS', '50613.0', 'POINT(-92.440394 42.485042)', 7, 'BLACK HAWK', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 16.59, 24.89, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-46285000016', '2022-04-07', 2536, 'HY-VEE / PLEASANT HILL', '4815 MAPLE DRIVE', 'PLEASANT HILL', '50317', 'POINT(-93.519491 41.598133)', 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31222000003', '2020-10-21', 3789, 'WAL-MART 1393 / OSKALOOSA', '2203 A AVENUE WEST', 'OSKALOOSA', '52577.0', 'POINT(-92.669924 41.298516)', 62, 'MAHASKA', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-48949100046', '2022-07-06', 2550, 'HY-VEE FOOD STORE / OSCEOLA', '510 WEST MCLANE', 'OSCEOLA', '50213', 'POINT(-93.77321 41.030569)', 20, 'CLARKE', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-54239700015', '2022-12-21', 2590, 'HY-VEE FOOD STORE #5 / CEDAR RAPIDS', '3235 OAKLAND ROAD NE', 'CEDAR RAPIDS', '52402.0', 'POINT(-91.65818 42.01089)', NULL, 'LINN', 1012100, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-33570700002', '2021-01-19', 3731, 'WAL-MART 1241 / DAVENPORT', '5811 ELMORE AVE', 'DAVENPORT', '52807.0', 'POINT(-90.525525 41.580212)', 82, 'SCOTT', 1012100.0, 'CANADIAN WHISKIES', 260.0, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-39896400020', '2021-09-08', 3789, 'WAL-MART 1393 / OSKALOOSA', '2203 A AVENUE WEST', 'OSKALOOSA', '52577.0', 'POINT(-92.669924 41.298516)', 62, 'MAHASKA', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 16.59, 24.89, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-57259800002', '2023-04-05', 3980, 'WAL-MART 1721 / IOWA CITY', '919 HWY 1 WEST', 'IOWA CITY', '52246.0', 'POINT(-91.551315641 41.644087616)', NULL, 'JOHNSON', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31372800003', '2020-10-26', 4182, 'FAREWAY STORES #008 / DYERSVILLE', '1207  12TH AVE SE', 'DYERSVILLE', '52040.0', 'POINT(-91.111904 42.475277)', 31, 'DUBUQUE', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25741300003', '2020-03-10', 3742, 'WAL-MART 1625 / LEMARS', '1111 HOLTON DR', 'LE MARS', '51031.0', 'POINT(-96.185499 42.780675)', 75, 'PLYMOUTH', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31412600122', '2020-10-27', 2594, 'HY-VEE FOOD STORE / SIOUX CITY', '4500 SERGEANT ROAD', 'SIOUX CITY', '51106.0', 'POINT(-96.346969 42.447396)', 97, 'WOODBURY', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31655800003', '2020-11-04', 3622, 'WAL-MART 1415 / SPIRIT LAKE', '2600 HWY 71', 'SPIRIT LAKE', '51360.0', 'POINT(-95.126535 43.416452)', 30, 'DICKINSON', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31540800007', '2020-10-30', 4291, 'FAREWAY STORES #597 / CRESTON', '105 E ADAMS ST', 'CRESTON', '50801.0', 'POINT(-94.237509 40.715722)', 88, 'UNION', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 15.59, 23.39, 24, 561.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-48657600082', '2022-06-24', 2506, 'HY-VEE #1044 / BURLINGTON', '3140 AGENCY', 'BURLINGTON', '52601', 'POINT(-91.136655 40.814666)', 29, 'DES MOINES', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-43202000119', '2021-12-23', 2555, 'HY-VEE FOOD STORE / KEOKUK', '3111 MAIN', 'KEOKUK', '52632.0', 'POINT(-91.403673 40.415303)', 56, 'LEE', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 16.59, 24.89, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-42329500004', '2021-11-24', 4254, 'FAREWAY STORES #849 / EMMETSBURG', '2008  12TH ST', 'EMMETSBURG', '50536.0', NULL, 74, 'PALO ALTO', 1012100.0, 'CANADIAN WHISKIES', 260, 'DIAGEO AMERICAS', 11296, 'CROWN ROYAL', 12, 750, 16.59, 24.89, 24, 597.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29382600024', '2020-08-11', 4255, 'FAREWAY STORES #058 / ORANGE CITY', '512  8TH SE', 'ORANGE CITY', '51041.0', NULL, 84, 'SIOUX', 1012100.0, 'CANADIAN WHISKIES', 421, 'SAZERAC COMPANY  INC', 11346, 'SEAGRAMS VO CANADIAN WHISKEY', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27352000016', '2020-05-19', 5421, 'YESWAY # 1009/ HARLAN', '618 DURANT STREET', 'HARLAN', '51537.0', 'POINT(-95.318597 41.656803)', 83, 'SHELBY', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11774, 'BLACK VELVET', 24, 375, 3.07, 4.61, 48, 221.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53370200014', '2022-11-25', 5816, 'CASEY''S GENERAL STORE #2916 / ALTOONA', '170 36TH AVE SW', 'ALTOONA', '50009.0', 'POINT(-93.50931 41.64919)', NULL, 'POLK', 1012100, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11774, 'BLACK VELVET', 24, 375, 3.07, 4.61, 48, 221.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-30032300024', '2020-09-08', 5326, 'ALS LIQUOR', '215 W. MILWAUKEE AVE', 'STORM LAKE', '50588.0', 'POINT(-95.202405 42.647492)', 11, 'BUENA VISTA', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11774, 'BLACK VELVET', 24, 375, 3.07, 4.61, 48, 221.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-61159800001', '2023-08-11', 5831, 'CASEY''S GENERAL STORE #1828 / WEBSTER CITY', '1300 2ND ST', 'WEBSTER CITY', '50595', 'POINT(-93.835808967 42.469290007)', NULL, 'HAMILTON', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11774, 'BLACK VELVET', 24, 375, 3.25, 4.88, 48, 234.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25838800008', '2020-03-12', 5859, 'LIQUOR TOBACCO & GROCERY - MASON CITY', '18 NORTH MONROE AVENUE', 'MASON CITY', '50401.0', 'POINT(-93.208614 43.152301)', 17, 'CERRO GORDO', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11774, 'BLACK VELVET', 24, 375, 3.07, 4.61, 48, 221.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-57150000002', '2023-03-31', 5557, 'CASEY''S GENERAL STORE #2014 / FORT DODGE', '2206 2ND AVE N', 'FORT DODGE', '50501.0', 'POINT(-94.16753 42.5084)', NULL, 'WEBSTER', 1012100, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11774, 'BLACK VELVET', 24, 375, 3.25, 4.88, 48, 234.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23997000010', '2019-12-17', 5171, 'GARY''S LIQUOR & WINE LTD', '110, E JEFFERSON ST', 'DELAWARE', '52036', 'POINT(-91.344117 42.473764)', 28, 'DELAWARE', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11774, 'BLACK VELVET', 24, 375, 3.07, 4.61, 48, 221.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-58220300003', '2023-05-08', 10125, 'BREW #54 / CEDAR RAPIDS', '3301 J STREET SOUTHWEST', 'CEDAR RAPIDS', '52404.0', 'POINT(-91.666314179 41.94469594)', NULL, 'LINN', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11774, 'BLACK VELVET', 24, 375, 3.25, 4.88, 48, 234.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-22402600010', '2019-10-08', 4558, 'KUM & GO #226 / SIOUX CITY', '1373 PIERCE ST', 'SIOUX CITY', '51105', 'POINT(-96.405013 42.504732)', 97, 'WOODBURY', 1012100.0, 'CANADIAN WHISKIES', 115.0, 'CONSTELLATION BRANDS INC', 11774, 'BLACK VELVET', 24, 375, 3.07, 4.61, 48, 221.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-56479000002', '2023-03-08', 4854, 'CASEY''S GENERAL STORE #3029 / ARMSTRONG', '307, S 4TH AVE', 'ARMSTRONG', '50514.0', 'POINT(-94.48294 43.39274)', NULL, 'EMMET', 1012100, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11774, 'BLACK VELVET', 24, 375, 3.25, 4.88, 48, 234.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-15426200023', '2018-11-01', 5251, 'NORTHSIDE LIQUOR', '1303, NORTH FEDERAL', 'MASON CITY', '50401.0', 'POINT(-93.201061 43.163663)', 17, 'CERRO GORDO', 1012100.0, 'CANADIAN WHISKIES', 115.0, 'CONSTELLATION BRANDS INC', 11774, 'BLACK VELVET', 24, 375, 3.07, 4.61, 48, 221.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-35883700001', '2021-04-16', 4937, 'ROCSTOP', '1310 W SHERIDAN AVE', 'SHENANDOAH', '51601.0', 'POINT(-95.38464 40.765869)', 73, 'PAGE', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11774, 'BLACK VELVET', 24, 375, 3.07, 4.61, 48, 221.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-47179400012', '2022-05-06', 4573, 'CASEY''S GENERAL STORE #1330 / HAMBURG', '1211 WASHINGTON ST', 'HAMBURG', '51640.0', 'POINT(-95.654604 40.605217)', 36, 'FREMONT', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-45221200004', '2022-07-25', 5028, 'MIDTOWN LIQUOR', '1100 E 5TH ST', 'STORM LAKE', '50588', 'POINT(-95.186938 42.644563)', NULL, 'BUENA VISTA', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-50513400004', '2022-08-19', 5269, 'LEFTY''S CONVENIENCE STORE INC', '105 S MAIN AVE', 'ALBURNETT', '52202', 'POINT(-91.618537 42.148)', NULL, 'LINN', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19631200002', '2019-05-28', 5397, 'CASEY''S GENERAL STORE # 2774/AMANA', '617 42ND AVE', 'AMANA', '52203', 'POINT(-91.874686 41.801173)', 48, 'IOWA', 1012100.0, 'CANADIAN WHISKIES', 115, 'CONSTELLATION BRANDS INC', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-28337000017', '2020-06-29', 4001, 'WAL-MART 1787 / CARROLL', '2014 KITTY HAWK AVE', 'CARROLL', '51401.0', 'POINT(-94.893501 42.081312)', 14, 'CARROLL', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26354800005', '2020-04-07', 5378, 'CASEY''S GENERAL STORE # 2543/ ALBION', '201 S MAIN ST.', 'ALBION', '50005.0', 'POINT(-92.990038 42.110344)', 64, 'MARSHALL', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-14878100004', '2018-10-05', 4738, 'CASEY''S GENERAL STORE #2284 / COUNCIL BLUFFS', '1030, VETERAN MEMORIAL HWY', 'COUNCIL BLUFFS', '51501', 'POINT(-95.860337 41.219703)', 78, 'POTTAWATTAMIE', 1012100.0, 'CANADIAN WHISKIES', 115, 'CONSTELLATION BRANDS INC', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-33481700033', '2021-01-15', 5129, 'CASH SAVER  /  FLEUR', '4121 FLEUR DR', 'DES MOINES', '50321.0', 'POINT(-93.64492 41.546838)', 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-24719000025', '2020-01-21', 4588, 'SAM''S MINI MART / SIOUX CITY', '923 W 7TH ST', 'SIOUX CITY', '51103.0', 'POINT(-96.419074 42.503495)', 97, 'WOODBURY', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-15030700001', '2018-10-15', 5393, 'CASEY''S GENERAL STORE # 1799/ OSAGE', '309 MAIN ST.', 'OSAGE', '50461', 'POINT(-92.817696 43.28407)', 66, 'MITCHELL', 1012100.0, 'CANADIAN WHISKIES', 115, 'CONSTELLATION BRANDS INC', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-47522800002', '2022-05-17', 4828, 'CASEY''S GENERAL STORE #3228 / MARSHALLTOWN', '916 E MAIN ST', 'MARSHALLTOWN', '50158.0', 'POINT(-92.896215 42.049237)', 64, 'MARSHALL', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-13995300015', '2018-08-22', 4674, 'KUM & GO #227 / AMES', '2108 ISAAC NEWTON DR', 'AMES', '50010', 'POINT(-93.585891 42.009586)', 85, 'STORY', 1012100.0, 'CANADIAN WHISKIES', 115.0, 'CONSTELLATION BRANDS INC', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-30806900016', '2020-10-06', 4523, 'CASEY''S GENERAL STORE #2563 / EXIRA', '312 W WASHINGTON ST', 'EXIRA', '50076.0', 'POINT(-94.879847 41.591142)', 5, 'AUDUBON', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-20161800007', '2019-06-24', 2568, 'HY-VEE FOOD STORE #4 / CEDAR RAPIDS', '1556 FIRST AVENUE NE', 'CEDAR RAPIDS', '52402', 'POINT(-91.650755 41.988967)', 57, 'LINN', 1012100.0, 'CANADIAN WHISKIES', 115, 'CONSTELLATION BRANDS INC', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18075800067', '2019-03-12', 2527, 'HY-VEE FOOD STORE #5 / DES MOINES', '1107 SE ARMY POST RD', 'DES MOINES', '50315', 'POINT(-93.602372 41.526289)', 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 115, 'CONSTELLATION BRANDS INC', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18049200019', '2019-03-11', 3889, 'WAL-MART 1005 / WAVERLY', '700  29 ST SW', 'WAVERLY', '50677', 'POINT(-92.478899 42.700321)', 9, 'BREMER', 1012100.0, 'CANADIAN WHISKIES', 115, 'CONSTELLATION BRANDS INC', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-46024300061', '2022-03-30', 6285, 'CASEY''S #3954 / NEWTON', '4343 SOUTH 15TH AVE EAST', 'NEWTON', '50208.0', NULL, 50, 'JASPER', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29767500004', '2020-08-26', 5300, 'YESWAY STORE # 10013/ OTTUMWA', '534 CHURCH ST', 'OTTUMWA', '52501.0', 'POINT(-92.418553 41.009435)', 90, 'WAPELLO', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27480600005', '2020-05-26', 5726, 'EHLINGER''S VINTON EXPRESS', '310 K AVENUE SOUTH', 'VINTON', '52349.0', 'POINT(-92.037532 42.168297)', 6, 'BENTON', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-39354900018', '2021-08-19', 3663, 'WAL-MART 1496 / WATERLOO', '1334 FLAMMANG DR', 'WATERLOO', '50702.0', 'POINT(-92.330801 42.460238)', 7, 'BLACK HAWK', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-38813800005', '2021-07-30', 4782, 'CASEY''S GENERAL STORE #2529 / LAMONI', '406 E MAIN ST', 'LAMONI', '50140.0', 'POINT(-93.92909 40.62366)', 27, 'DECATUR', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26025700036', '2020-03-20', 2507, 'HY-VEE FOOD STORE #1 / BURLINGTON', '939 ANGULAR', 'BURLINGTON', '52601.0', 'POINT(-91.110752 40.801889)', 29, 'DES MOINES', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-61949600005', '2023-09-06', 5445, 'CASEY''S GENERAL STORE # 2781/ IOWA CITY', '1410 WILLOW CREEK DR.', 'IOWA CITY', '52246', 'POINT(-91.560034161 41.641961337)', NULL, 'JOHNSON', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.5, 8.25, 24, 198.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-51273500011', '2022-09-16', 4575, 'CASEY''S GENERAL STORE #2304 / SLATER', '200 6TH AVE', 'SLATER', '50244', 'POINT(-93.679675 41.877859)', NULL, 'STORY', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-48373400008', '2022-06-15', 3390, 'OKOBOJI AVENUE LIQUOR', '1610 OKOBOJI AVENUE', 'MILFORD', '51351', 'POINT(-95.149955 43.331525)', 30, 'DICKINSON', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19278200002', '2019-05-10', 5350, 'CASEY''S GENERAL STORE # 3562/ MARION', '680 LINDALE DR.', 'MARION', '52302', 'POINT(-91.621476 42.033645)', 57, 'LINN', 1012100.0, 'CANADIAN WHISKIES', 115, 'CONSTELLATION BRANDS INC', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-14306700001', '2018-09-07', 5296, 'YESWAY STORE # 10021/ WEBSTER CITY', '1102 2ND ST', 'WEBSTER CITY', '50595', 'POINT(-93.831461 42.469524)', 40, 'HAMILTON', 1012100.0, 'CANADIAN WHISKIES', 115, 'CONSTELLATION BRANDS INC', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23510000011', '2019-11-26', 5619, 'CASEY''S GENERAL STORE #3041 / ELK RUN HEIGHTS', '5202 LAFAYETTE RD', 'EVANSDALE', '50707', 'POINT(-92.257902 42.469069)', 7, 'BLACK HAWK', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29297200005', '2020-08-07', 4136, 'FAREWAY STORES #983 / GRIMES', '351 GATEWAY DR', 'GRIMES', '50111.0', NULL, 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23956000048', '2019-12-16', 3618, 'WAL-MART 2716 / CEDAR RAPIDS', '3601 29TH AVE SW', 'CEDAR RAPIDS', '52404', 'POINT(-91.718042 41.949215)', 57, 'LINN', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34931300007', '2021-03-11', 4315, 'FAREWAY STORES #554 / WASHINGTON', '301 NORTH MARION AVE', 'WASHINGTON', '52353.0', 'POINT(-91.692985 41.301967)', 92, 'WASHINGTON', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11776, 'BLACK VELVET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-45697000023', '2022-03-18', 2505, 'HY-VEE WINE AND SPIRITS / BOONE', '1111  8TH ST', 'BOONE', '50036.0', 'POINT(-93.876107 42.063831)', 8, 'BOONE', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11786, 'BLACK VELVET PET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-30833000006', '2020-10-07', 4854, 'CASEY''S GENERAL STORE #3029 / ARMSTRONG', '307, S 4TH AVE', 'ARMSTRONG', '50514.0', 'POINT(-94.483108 43.39274)', 32, 'EMMET', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11786, 'BLACK VELVET PET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-28250400012', '2020-06-24', 5513, 'RICHMOND & FERRY BP', '720 RICHMOND AVE', 'OTTUMWA', '52501.0', 'POINT(-92.432517 41.007272)', 90, 'WAPELLO', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11786, 'BLACK VELVET PET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-46171300005', '2022-04-04', 6283, 'KIMMES CARROLL COUNTRY STORE 1 / CARROLL', '1511 US 71', 'CARROLL', '51401', 'POINT(-94.87861 42.075224)', 14, 'CARROLL', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11786, 'BLACK VELVET PET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25798600030', '2020-03-11', 2585, 'HY-VEE WINE AND SPIRITS / ALGONA', '1502 HIGHWAY 169 N SUITE 1', 'ALGONA', '50511.0', 'POINT(-94.235955 43.08091)', 55, 'KOSSUTH', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11786, 'BLACK VELVET PET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-15005400002', '2018-10-11', 3831, 'THE MARKET OF MADRID', '301 ANNEX RD', 'MADRID', '50156', 'POINT(-93.815365 41.87894)', 8, 'BOONE', 1012100.0, 'CANADIAN WHISKIES', 115, 'CONSTELLATION BRANDS INC', 11786, 'BLACK VELVET TRAVELER', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29135900020', '2020-07-31', 2518, 'HY-VEE WINE AND SPIRITS / RED OAK', '1607 NORTH BROADWAY', 'RED OAK', '51566.0', 'POINT(-95.83539 41.279189)', 69, 'MONTGOMERY', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11786, 'BLACK VELVET PET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-35037000008', '2021-03-15', 5190, 'GUPPY''S ON THE GO / WALFORD', '200 HWY 151 E', 'WALFORD', '52351.0', 'POINT(-91.828571 41.881821)', 57, 'LINN', 1012100.0, 'CANADIAN WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 11786, 'BLACK VELVET PET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18980300017', '2019-04-25', 4730, 'WALGREENS #05944 / JOHNSTON', '6200 MERLE HAY RD', 'JOHNSTON', '50131', 'POINT(-93.697684 41.673355)', 77, 'POLK', 1012100.0, 'CANADIAN WHISKIES', 115, 'CONSTELLATION BRANDS INC', 11786, 'BLACK VELVET TRAVELER', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-62663300002', '2023-09-26', 5612, 'CASEY''S GENERAL STORE #66 / LAPORTE CITY', '402 HWY 218 N', 'LA PORTE CITY', '50651', 'POINT(-92.196899965 42.318655011)', NULL, 'BLACK HAWK', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11786, 'BLACK VELVET PET', 12, 750, 5.5, 8.25, 24, 198.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53610600015', '2022-12-02', 4183, 'FAREWAY STORES #589 / DECORAH', '103 E MAIN', 'DECORAH', '52101.0', 'POINT(-91.78528 43.30329)', NULL, 'WINNESHIEK', 1012100, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11786, 'BLACK VELVET PET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-46776900019', '2022-04-22', 5581, 'CASEY''S GENERAL STORE #2488 / N ENGLISH', '504 S MAIN ST', 'NORTH ENGLISH', '52316', 'POINT(-92.076463 41.51122)', 48, 'IOWA', 1012100.0, 'CANADIAN WHISKIES', 259, 'HEAVEN HILL BRANDS', 11786, 'BLACK VELVET PET', 12, 750, 5.23, 7.85, 24, 188.4, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-41635600012', '2021-11-04', 6147, 'BANI''S / CEDAR FALLS', '2128 COLLEGE ST', 'CEDAR FALLS', '50613.0', NULL, 7, 'BLACK HAWK', 1012100.0, 'CANADIAN WHISKIES', 421, 'SAZERAC COMPANY  INC', 11936, 'CANADIAN LTD WHISKY PET', 12, 750, 4.34, 6.51, 24, 138.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18116500016', '2019-03-13', 4558, 'KUM & GO #226 / SIOUX CITY', '1373 PIERCE ST', 'SIOUX CITY', '51105', 'POINT(-96.405013 42.504732)', 97, 'WOODBURY', 1012100.0, 'CANADIAN WHISKIES', 55, 'SAZERAC NORTH AMERICA', 12404, 'CANADIAN LTD WHISKY', 24, 375, 2.05, 3.08, 48, 147.84, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31093600025', '2020-10-16', 5236, 'GIGGLE JUICE LIQUOR STATION, LLC', '600 W MAIN ST', 'ANAMOSA', '52205.0', 'POINT(-91.290834 42.108203)', 53, 'JONES', 1012100.0, 'CANADIAN WHISKIES', 421, 'SAZERAC COMPANY  INC', 12863, 'RICH & RARE APPLE', 12, 750, 5.0, 7.5, 24, 180.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26220600005', '2020-03-31', 5458, 'R&L FOODS', '213 MAIN ST.', 'DOON', '51235.0', 'POINT(-96.234214 43.279316)', 60, 'LYON', 1012100.0, 'CANADIAN WHISKIES', 380, 'PHILLIPS BEVERAGE', 14490, 'REVEL STOKE ROOT BEER', 12, 750, 8.34, 12.51, 24, 300.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-48691800022', '2022-06-27', 2573, 'HY-VEE FOOD STORE / MUSCATINE', '2400 2ND AVE', 'MUSCATINE', '52761', 'POINT(-91.035301 41.450849)', 70, 'MUSCATINE', 1012100.0, 'CANADIAN WHISKIES', 380, 'PHILLIPS BEVERAGE', 14536, 'REVEL STOKE SMOREGASM TOASTED SMORES WHISKY', 12, 750, 9.02, 13.53, 24, 324.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-51821100087', '2022-10-05', 2622, 'HY-VEE FOOD STORE / IOWA CITY', '1125 N DODGE ST', 'IOWA CITY', '52240', 'POINT(-91.518868 41.676095)', NULL, 'JOHNSON', 1012400.0, 'IRISH WHISKIES', 380, 'PHILLIPS BEVERAGE', 15582, 'FINAGRENS IRISH WHISKEY', 12, 750, 10.07, 15.11, 24, 362.64, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-55001100088', '2023-01-17', 2665, 'HY-VEE / WAUKEE', '1005 E HICKMAN RD', 'WAUKEE', '50263', 'POINT(-93.85433 41.61507)', NULL, 'DALLAS', 1012400.0, 'IRISH WHISKIES', 380, 'PHILLIPS BEVERAGE', 15582, 'FINAGRENS IRISH WHISKEY', 12, 750, 10.07, 15.11, 24, 362.64, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-16308200087', '2018-12-13', 2593, 'HY-VEE FOOD STORE / CARROLL', '905 US HIGHWAY 30 WEST', 'CARROLL', '51401.0', 'POINT(-94.853591 42.064155)', 14, 'CARROLL', 1012400.0, 'IRISH WHISKIES', 370.0, 'PERNOD RICARD USA', 15626, 'JAMESON', 12, 750, 15.99, 23.99, 24, 575.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27933900114', '2020-06-12', 2635, 'HY-VEE #4 / DAVENPORT', '4064 E 53RD ST', 'DAVENPORT', '52807.0', 'POINT(-90.513769 41.574973)', 82, 'SCOTT', 1012400.0, 'IRISH WHISKIES', 370.0, 'PERNOD RICARD USA', 15626, 'JAMESON', 12, 750, 16.49, 24.74, 24, 593.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25755700002', '2020-03-10', 2575, 'HY-VEE FOOD STORE #1 / WATERLOO', '2834 ANSBOROUGH AVE', 'WATERLOO', '50702.0', 'POINT(-92.376624 42.471767)', 7, 'BLACK HAWK', 1012400.0, 'IRISH WHISKIES', 370, 'PERNOD RICARD USA', 15626, 'JAMESON', 12, 750, 16.49, 24.74, 24, 593.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-45259800013', '2022-03-03', 3877, 'TARGET STORE T-2041 / DES MOINES', '5901 DOUGLAS AVE', 'DES MOINES', '50322.0', 'POINT(-93.699818 41.62953)', 77, 'POLK', 1012400.0, 'IRISH WHISKIES', 370, 'PERNOD RICARD USA', 15626, 'JAMESON', 12, 750, 16.99, 25.49, 24, 611.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-15468400013', '2018-11-05', 2673, 'HY-VEE # 6/ DES MOINES', '420 COURT AVE', 'DES MOINES', '50309.0', 'POINT(-93.622454 41.584842)', 77, 'POLK', 1012400.0, 'IRISH WHISKIES', 370.0, 'PERNOD RICARD USA', 15626, 'JAMESON', 12, 750, 15.99, 23.99, 24, 575.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29624000057', '2020-08-20', 5251, 'NORTHSIDE LIQUOR', '1303 NORTH FEDERAL', 'MASON CITY', '50401.0', 'POINT(-93.201061 43.163663)', 17, 'CERRO GORDO', 1012400.0, 'IRISH WHISKIES', 370, 'PERNOD RICARD USA', 15644, 'JAMESON', 24, 375, 7.1, 10.65, 48, 511.2, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-41974000258', '2021-11-15', 6242, 'WALL TO WALL WINE AND SPIRITS / WEST DES MOINES', '375 SOUTH JORDAN CREEK PARKWAY', 'WEST DES MOINES', '50266.0', 'POINT(-93.809473 41.563571)', 25, 'DALLAS', 1012400.0, 'IRISH WHISKIES', 370, 'PERNOD RICARD USA', 15658, 'JAMESON CASKMATES STOUT', 12, 750, 16.49, 24.74, 24, 593.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-43673900001', '2022-01-11', 2190, 'CENTRAL CITY LIQUOR, INC.', '1460 2ND AVE', 'DES MOINES', '50314.0', 'POINT(-93.619788 41.605706)', 77, 'POLK', 1012400.0, 'IRISH WHISKIES', 421, 'SAZERAC COMPANY  INC', 15818, 'PADDY OLD IRISH WHISKEY', 12, 750, 10.0, 15.0, 24, 360.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34062800045', '2021-02-05', 3944, 'SAM''S CLUB 4973 / DUBUQUE', '4400 ASBURY RD', 'DUBUQUE', '52002.0', 'POINT(-90.737821 42.515289)', 31, 'DUBUQUE', 1012400.0, 'IRISH WHISKIES', 395.0, 'PROXIMO', 15830, 'PROPER NO. TWELVE', 12, 750, 14.0, 21.0, 24, 504.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-46060300006', '2022-03-30', 2513, 'HY-VEE FOOD STORE #2 / IOWA CITY', '812 S 1ST AVE', 'IOWA CITY', '52240.0', NULL, 52, 'JOHNSON', 1011500.0, 'BOTTLED IN BOND BOURBON', 259, 'HEAVEN HILL BRANDS', 16096, 'EVAN WILLIAMS BOTTLED IN BOND', 12, 750, 10.0, 15.0, 24, 360.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-30056200007', '2020-09-09', 2535, 'HY-VEE FOOD STORE #1 / WDM', '1700 VALLEY WEST DR', 'WEST DES MOINES', '50265.0', NULL, 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 85.0, 'BROWN FORMAN CORP.', 16396, 'OLD FORESTER SIGNATURE 100PRF BOURBON', 12, 750, 11.8, 17.7, 24, 424.8, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-28234000010', '2020-06-24', 3420, 'SAM''S CLUB 6344 / WINDSOR HEIGHTS', '1101  73RD ST', 'WINDSOR HEIGHTS', '50311.0', 'POINT(-93.718027 41.599172)', 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65.0, 'JIM BEAM BRANDS', 16676, 'BASIL HAYDEN 8YR', 6, 750, 21.0, 31.5, 24, 756.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-42549200024', '2021-12-03', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314.0', 'POINT(-93.61374 41.605828)', 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 16676, 'BASIL HAYDEN 8YR', 12, 750, 22.5, 33.75, 24, 810.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-32992000128', '2020-12-24', 2603, 'HY-VEE WINE AND SPIRITS / BETTENDORF', '2890 DEVILS GLEN ROAD', 'BETTENDORF', '52722.0', 'POINT(-90.483701 41.552338)', 82, 'SCOTT', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 16676, 'BASIL HAYDEN 8YR', 6, 750, 21.0, 31.5, 24, 756.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-56141000023', '2023-02-23', 6242, 'WALL TO WALL WINE AND SPIRITS / WEST DES MOINES', '375 SOUTH JORDAN CREEK PARKWAY', 'WEST DES MOINES', '50266.0', 'POINT(-93.80947 41.56373)', NULL, 'DALLAS', 1701100, 'TEMPORARY & SPECIALTY PACKAGES', 65, 'JIM BEAM BRANDS', 16679, 'BASIL HAYDEN 10YR', 6, 750, 38.5, 57.75, 24, 1386.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-28206000001', '2020-06-23', 3663, 'WAL-MART 1496 / WATERLOO', '1334 FLAMMANG DR', 'WATERLOO', '50702.0', 'POINT(-92.330801 42.460238)', 7, 'BLACK HAWK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 260.0, 'DIAGEO AMERICAS', 17086, 'BULLEIT BOURBON', 12, 750, 16.5, 24.75, 24, 594.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-33570100022', '2021-01-19', 2666, 'HY-VEE FOOD STORE #2 / STATE ANKENY', '2510 SW STATE ST', 'ANKENY', '50023.0', 'POINT(-93.621824 41.705188)', 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 260.0, 'DIAGEO AMERICAS', 17086, 'BULLEIT BOURBON', 12, 750, 16.5, 24.75, 24, 594.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29111400029', '2020-07-30', 3385, 'SAM''S CLUB 8162 / CEDAR RAPIDS', '2605 BLAIRS FERRY RD NE', 'CEDAR RAPIDS', '52402.0', 'POINT(-91.67969 42.031819)', 57, 'LINN', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 260, 'DIAGEO AMERICAS', 17086, 'BULLEIT BOURBON', 12, 750, 16.5, 24.75, 24, 594.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-36404500072', '2021-05-06', 2626, 'HY-VEE DRUGSTORE / UNIVERSITY / DSM', '4100 UNIVERSITY AVE', 'DES MOINES', '50311.0', 'POINT(-93.673222 41.600361)', 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 260.0, 'DIAGEO AMERICAS', 17086, 'BULLEIT BOURBON', 12, 750, 16.5, 24.75, 24, 594.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-14851300029', '2018-10-04', 2633, 'HY-VEE #3 / BDI / DES MOINES', '3221 SE 14TH ST', 'DES MOINES', '50320', 'POINT(-93.596754 41.554101)', 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 125, 'CEDAR RIDGE VINEYARDS LL', 17206, 'CEDAR RIDGE BOURBON', 6, 750, 18.1, 27.15, 24, 651.6, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-60818000002', '2023-07-31', 9001, 'CEDAR RIDGE VINEYARDS (ET)', '1441 MARAK RD NW', 'SWISHER', '52338', 'POINT(-91.677564118 41.831322653)', NULL, 'JOHNSON', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 125, 'CEDAR RIDGE VINEYARDS LL', 17207, 'BARREL PROOF BOURBON WHISKEY', 6, 750, 23.0, 34.5, 24, 828.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-44657000007', '2022-02-11', 4334, 'FAREWAY STORES #114 / DUBUQUE', '2050 JOHN F KENNEDY RD', 'DUBUQUE', '52001.0', NULL, 31, 'DUBUQUE', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 259, 'HEAVEN HILL BRANDS', 17916, 'ELIJAH CRAIG', 12, 750, 16.0, 24.0, 24, 576.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27538200054', '2020-05-28', 3420, 'SAM''S CLUB 6344 / WINDSOR HEIGHTS', '1101  73RD ST', 'WINDSOR HEIGHTS', '50311.0', 'POINT(-93.718027 41.599172)', 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 17916, 'ELIJAH CRAIG', 12, 750, 15.0, 22.5, 24, 540.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-35006500075', '2021-03-15', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314.0', 'POINT(-93.613739 41.60572)', 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 17916, 'ELIJAH CRAIG', 12, 750, 16.0, 24.0, 24, 540.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-58156200004', '2023-05-05', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314.0', 'POINT(-93.6132860339999 41.6058349990001)', NULL, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 259, 'HEAVEN HILL BRANDS', 17916, 'ELIJAH CRAIG', 12, 750, 17.52, 26.28, 24, 630.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-50205000019', '2022-08-10', 2512, 'HY-VEE WINE AND SPIRITS / IOWA CITY', '1720 WATERFRONT DR', 'IOWA CITY', '52240', 'POINT(-91.530439 41.642724)', NULL, 'JOHNSON', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 259, 'HEAVEN HILL BRANDS', 17916, 'ELIJAH CRAIG', 12, 750, 16.5, 24.75, 24, 594.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-15651600006', '2018-11-12', 3790, 'WAL-MART 0784 / MT PLEASAN', '1045 N GRAND AVE', 'MT PLEASANT', '52641.0', 'POINT(-91.539034 40.978416)', 44, 'HENRY', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 17956, 'EVAN WILLIAMS STR BOURBON', 12, 750, 7.74, 11.61, 24, 278.64, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34497300134', '2021-02-22', 2512, 'HY-VEE WINE AND SPIRITS / IOWA CITY', '1720 WATERFRONT DR', 'IOWA CITY', '52240.0', 'POINT(-91.530463 41.642764)', 52, 'JOHNSON', 1011600.0, 'STRAIGHT RYE WHISKIES', 259.0, 'HEAVEN HILL BRANDS', 18096, 'EVAN WILLIAMS 1783', 12, 750, 10.99, 16.49, 24, 395.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-52601000052', '2022-10-31', 4781, 'CASEY''S GENERAL STORE #3079 / EARLY', '2245, US HWY 71', 'EARLY', '50535.0', 'POINT(-95.14876 42.47362)', NULL, 'SAC', 1011200, 'STRAIGHT BOURBON WHISKIES', 259, 'HEAVEN HILL BRANDS', 18116, 'EVAN WILLIAMS BLACK PET', 12, 750, 8.5, 12.75, 24, 306.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-30226000034', '2020-09-15', 2666, 'HY-VEE FOOD STORE #2 / STATE ANKENY', '2510 SW STATE ST', 'ANKENY', '50023.0', 'POINT(-93.621824 41.705188)', 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 184.0, 'FOUR ROSES DISTILLERY', 18348, 'FOUR ROSES SMALL BATCH', 6, 750, 16.17, 24.26, 24, 582.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-37698600076', '2021-06-22', 2665, 'HY-VEE / WAUKEE', '1005 E HICKMAN RD', 'WAUKEE', '50263.0', 'POINT(-93.854477 41.615059)', 25, 'DALLAS', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 184, 'FOUR ROSES DISTILLERY', 18348, 'FOUR ROSES SMALL BATCH', 6, 750, 17.5, 26.25, 24, 630.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-28565500015', '2020-07-08', 3773, 'BENZ DISTRIBUTING', '501 7TH AVE SE', 'CEDAR RAPIDS', '52401', 'POINT(-91.659875 41.97574)', 57, 'LINN', 1011300.0, 'SINGLE BARREL BOURBON WHISKIES', 184, 'FOUR ROSES DISTILLERY', 18350, 'FOUR ROSES SINGLE BARREL', 6, 750, 21.17, 31.76, 24, 762.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-33794900002', '2021-01-26', 2643, 'HY-VEE WINE AND SPIRITS / WATERLOO', '2126 KIMBALL AVE', 'WATERLOO', '50701.0', NULL, 7, 'BLACK HAWK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65.0, 'JIM BEAM BRANDS', 19026, 'JIM BEAM BLACK', 12, 750, 13.5, 20.25, 24, 486.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-55033100005', '2023-01-17', 5745, 'CASEY''S GENERAL STORE #3292', '1906 3RD AVE SE', 'INDEPENDENCE', '50644', 'POINT(-91.89032 42.45416)', NULL, 'BUCHANAN', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19064, 'JIM BEAM', 24, 375, 5.6, 8.4, 48, 403.2, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-39918600020', '2021-09-09', 4161, 'FAREWAY STORES #950 / IOWA CITY', '2530 WESTWINDS DR', 'IOWA CITY', '52246.0', 'POINT(-91.575636 41.650842)', 52, 'JOHNSON', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19066, 'JIM BEAM', 12, 750, 11.0, 16.5, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27543600087', '2020-05-28', 3443, 'SUPER SAVER IV', '1141 N BROADWAY', 'COUNCIL BLUFFS', '51503.0', 'POINT(-95.836515 41.270824)', 78, 'POTTAWATTAMIE', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65.0, 'JIM BEAM BRANDS', 19066, 'JIM BEAM', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-59831800014', '2023-06-28', 10097, 'CASEY''S #6127 / COUNCIL BLUFFS', '2711 SOUTH 24TH STREET', 'COUNCIL BLUFFS', '51501.0', 'POINT(-95.878434012 41.234538984)', NULL, 'POTTAWATTAMIE', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19066, 'JIM BEAM', 12, 750, 11.0, 16.5, 24, 396.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-46617100120', '2022-04-19', 2603, 'HY-VEE WINE AND SPIRITS / BETTENDORF', '2890 DEVILS GLEN ROAD', 'BETTENDORF', '52722', 'POINT(-90.483753 41.552389)', 82, 'SCOTT', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19066, 'JIM BEAM', 12, 750, 11.0, 16.5, 24, 396.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25094600019', '2020-02-07', 5077, 'WAL-MART 3150 / COUNCIL BLUFFS', '1800 N 16TH ST', 'COUNCIL BLUFFS', '51501', 'POINT(-95.867459 41.27737)', 78, 'POTTAWATTAMIE', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19066, 'JIM BEAM', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-22088200083', '2019-09-24', 2665, 'HY-VEE / WAUKEE', '1005 E HICKMAN RD', 'WAUKEE', '50263', 'POINT(-93.854477 41.615059)', 25, 'DALLAS', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65.0, 'JIM BEAM BRANDS', 19066, 'JIM BEAM', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-22387800016', '2019-10-08', 2650, 'HY-VEE WINE AND SPIRITS / HARLAN', '1808 23RD ST', 'HARLAN', '51537', 'POINT(-95.339881 41.650658)', 83, 'SHELBY', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65.0, 'JIM BEAM BRANDS', 19066, 'JIM BEAM', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-60034500009', '2023-07-06', 2517, 'HY-VEE FOOD STORE #1 (1449) / NEWTON', '1501 FIRST AVENUE EAST', 'NEWTON', '50208', 'POINT(-93.033984961 41.696758993)', NULL, 'JASPER', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19066, 'JIM BEAM', 12, 750, 11.0, 16.5, 24, 396.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-58459800005', '2023-05-16', 2666, 'HY-VEE FOOD STORE #2 / STATE ANKENY', '2510 SW STATE ST', 'ANKENY', '50023.0', 'POINT(-93.623933985 41.705033985)', NULL, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19096, 'JIM BEAM PET', 12, 750, 11.0, 16.5, 24, 396.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-46238300024', '2022-04-06', 2620, 'HY-VEE / WINDSOR HEIGHTS', '7101 UNIVERSITY AVE', 'WINDSOR HEIGHTS', '50311', NULL, 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19096, 'JIM BEAM PET', 12, 750, 11.0, 16.5, 24, 396.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-16624200010', '2018-12-28', 2595, 'HY-VEE WINE AND SPIRITS / DENISON', '1620  4TH AVE, SOUTH', 'DENISON', '51442.0', 'POINT(-95.348601 42.012395)', 24, 'CRAWFORD', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65.0, 'JIM BEAM BRANDS', 19096, 'JIM BEAM PET', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34873200088', '2021-03-09', 2651, 'HY-VEE / WAVERLY', '1311 4 STREET SW', 'WAVERLY', '50677.0', 'POINT(-92.475403 42.712263)', 9, 'BREMER', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65.0, 'JIM BEAM BRANDS', 19096, 'JIM BEAM PET', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-58104600026', '2023-05-03', 2675, 'HY-VEE #2 / CORALVILLE', '3285 CROSSPARK RD', 'CORALVILLE', '52241.0', 'POINT(-91.604094893 41.7221522200001)', NULL, 'JOHNSON', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19096, 'JIM BEAM PET', 12, 750, 11.0, 16.5, 24, 396.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-60374400015', '2023-07-17', 2675, 'HY-VEE #2 / CORALVILLE', '3285 CROSSPARK RD', 'CORALVILLE', '52241', 'POINT(-91.604094893 41.72215222)', NULL, 'JOHNSON', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19096, 'JIM BEAM PET', 12, 750, 11.0, 16.5, 24, 396.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-37500500041', '2021-06-15', 2666, 'HY-VEE FOOD STORE #2 / STATE ANKENY', '2510 SW STATE ST', 'ANKENY', '50023.0', 'POINT(-93.621824 41.705188)', 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19096, 'JIM BEAM PET', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19934200021', '2019-06-11', 4200, 'FAREWAY STORES #019 / SIOUX CITY', '4016 INDIAN HILLS DR', 'SIOUX CITY', '51108', 'POINT(-96.373252 42.538578)', 97, 'WOODBURY', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19476, 'MAKERS MARK', 12, 750, 17.5, 26.25, 24, 630.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53993300012', '2022-12-14', 3707, 'TARGET STORE T-1768 / CEDAR RAPIDS', '1030 BLAIRS FERRY RD', 'CEDAR RAPIDS', '52402.0', 'POINT(-91.65109 42.03521)', NULL, 'LINN', 1011200, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19476, 'MAKERS MARK', 12, 750, 18.0, 27.0, 24, 648.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-38444900083', '2021-07-19', 2614, 'HY-VEE #3 FOOD & DRUGSTORE / DAVENPORT', '1823 E KIMBERLY RD', 'DAVENPORT', '52807.0', 'POINT(-90.548919 41.556781)', 82, 'SCOTT', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 19476, 'MAKERS MARK', 12, 750, 17.5, 26.25, 24, 630.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-45769000001', '2022-03-21', 5359, 'FAREWAY STORES #168/ PEOSTA', '8400 NICC DRIVE', 'PEOSTA', '52068.0', NULL, 31, 'DUBUQUE', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 85, 'BROWN FORMAN CORP.', 20366, 'OLD FORESTER BOURBON 86PRF', 12, 750, 11.5, 17.25, 24, 393.12, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53080700037', '2022-11-16', 3773, 'BENZ DISTRIBUTING', '501 7TH AVE SE', 'CEDAR RAPIDS', '52401.0', 'POINT(-91.65989 41.97575)', NULL, 'LINN', 1011200, 'STRAIGHT BOURBON WHISKIES', 85, 'BROWN FORMAN CORP.', 20366, 'OLD FORESTER BOURBON 86PRF', 12, 750, 11.5, 17.25, 24, 414.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-55278600027', '2023-01-25', 2285, 'JOHN''S GROCERY', '401 EAST MARKET ST', 'IOWA CITY', '52240', 'POINT(-91.52984 41.6636)', NULL, 'JOHNSON', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 85, 'BROWN FORMAN CORP.', 20366, 'OLD FORESTER BOURBON 86PRF', 12, 750, 11.5, 17.25, 24, 414.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-33653800015', '2021-01-21', 2106, 'HILLSTREET NEWS AND TOBACCO', '2217 COLLEGE', 'CEDAR FALLS', '50613.0', 'POINT(-92.455796 42.517182)', 7, 'BLACK HAWK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 55.0, 'SAZERAC NORTH AMERICA', 20536, 'KENTUCKY TAVERN', 12, 750, 4.25, 6.38, 24, 153.12, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27908000019', '2020-06-11', 4129, 'CYCLONE LIQUORS', '626 LINCOLN WAY', 'AMES', '50010.0', 'POINT(-93.618911 42.022854)', 85, 'STORY', 1011500.0, 'BOTTLED IN BOND BOURBON', 65.0, 'JIM BEAM BRANDS', 20920, 'OLD TUB', 12, 750, 11.0, 16.5, 24, 396.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-32871200015', '2020-12-21', 2618, 'HY-VEE DRUGSTORE #6 / CEDAR RAPIDS', '505 BOYSON RD NE', 'CEDAR RAPIDS', '52402.0', 'POINT(-91.63913 42.04671)', 57, 'LINN', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 434, 'LUXCO INC', 21215, 'REBEL YELL KSBW 100PRF', 6, 750, 10.0, 15.0, 24, 360.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-60013900008', '2023-07-05', 4196, 'FAREWAY STORES #987 / DAVENPORT', '1635 WEST 53RD ST', 'DAVENPORT', '52806.0', 'POINT(-90.598528027 41.573777991)', NULL, 'SCOTT', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 421, 'SAZERAC COMPANY  INC', 21806, 'VERY OLD BARTON 6YR 100PRF', 12, 750, 8.0, 12.0, 24, 288.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-24544100021', '2020-01-14', 2651, 'HY-VEE / WAVERLY', '1311 4 STREET SW', 'WAVERLY', '50677.0', 'POINT(-92.475403 42.712263)', 9, 'BREMER', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 619, 'CAMPARI AMERICA', 22156, 'WILD TURKEY 101', 12, 750, 14.0, 21.0, 24, 504.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25323400015', '2020-02-19', 2620, 'HY-VEE / WINDSOR HEIGHTS', '7101 UNIVERSITY AVE', 'WINDSOR HEIGHTS', '50311', NULL, 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 619, 'CAMPARI AMERICA', 22156, 'WILD TURKEY 101', 12, 750, 14.0, 21.0, 24, 504.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34022400087', '2021-02-03', 2517, 'HY-VEE FOOD STORE #1 / NEWTON', '1501 FIRST AVENUE EAST', 'NEWTON', '50208.0', 'POINT(-93.034296 41.69916)', 50, 'JASPER', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 619.0, 'CAMPARI AMERICA', 22156, 'WILD TURKEY 101', 12, 750, 14.0, 21.0, 24, 504.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-54431600009', '2022-12-28', 2191, 'KEOKUK SPIRITS', '1013 MAIN', 'KEOKUK', '52632.0', 'POINT(-91.38774 40.40001)', NULL, 'LEE', 1011200, 'STRAIGHT BOURBON WHISKIES', 85, 'BROWN FORMAN CORP.', 22215, 'WOODFORD RESERVE', 12, 750, 23.0, 34.5, 24, 828.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-49233800023', '2022-07-15', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314', 'POINT(-93.61374 41.605828)', 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 85, 'BROWN FORMAN CORP.', 22215, 'WOODFORD RESERVE', 12, 750, 23.0, 34.5, 24, 828.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-37111700127', '2021-06-02', 2544, 'HY-VEE FOOD STORE / MARSHALLTOWN', '802 SOUTH CENTER', 'MARSHALLTOWN', '50158.0', 'POINT(-92.912817 42.039205)', 64, 'MARSHALL', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 85, 'BROWN FORMAN CORP.', 22215, 'WOODFORD RESERVE', 12, 750, 22.49, 33.74, 24, 809.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-55580100009', '2023-02-06', 2561, 'HY-VEE FOOD STORE (1148) / FLEUR / DSM', '4605 FLEUR DRIVE', 'DES MOINES', '50321.0', 'POINT(-93.64495 41.54275)', NULL, 'POLK', 1011200, 'STRAIGHT BOURBON WHISKIES', 434, 'LUXCO INC', 22244, 'YELLOWSTONE SELECT', 6, 750, 20.0, 30.0, 24, 720.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-62468000014', '2023-09-20', 2648, 'HY-VEE #4 / WDM', '555 S 51ST ST', 'WEST DES MOINES', '50265', 'POINT(-93.774831041 41.561127981)', NULL, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 434, 'LUXCO INC', 22244, 'YELLOWSTONE SELECT', 6, 750, 20.0, 30.0, 24, 720.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19711900018', '2019-05-31', 4997, 'DOWNTOWN PANTRY', '218, 6TH AVE #101', 'DES MOINES', '50309', 'POINT(-93.62452 41.585651)', 77, 'POLK', 1011100.0, 'BLENDED WHISKIES', 65, 'JIM BEAM BRANDS', 22784, 'BEAM''S 8 STAR BL WHISKEY', 24, 375, 2.09, 3.14, 48, 150.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-36142800007', '2021-04-27', 4944, 'JIFFY EXPRESS / MARTENSDALE', '290, HWY 28', 'MARTENSDALE', '50160.0', 'POINT(-93.737459 41.373366)', 64, 'MARSHALL', 1011100.0, 'BLENDED WHISKIES', 65.0, 'JIM BEAM BRANDS', 22784, 'BEAMS 8 STAR BL WHISKEY', 24, 375, 2.09, 3.14, 48, 150.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-50844700001', '2022-08-31', 4993, 'SITE FOOD MART', '1301, MAIN ST', 'KEOKUK', '52632', 'POINT(-91.390063 40.402224)', NULL, 'LEE', 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY', 23626, 'FIVE STAR PET', 12, 750, 3.99, 5.99, 24, 143.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-21587400015', '2019-08-29', 2130, 'SYCAMORE CONVENIENCE', '617 SYCAMORE', 'WATERLOO', '50703', 'POINT(-92.335358 42.497854)', 7, 'BLACK HAWK', 1011100.0, 'BLENDED WHISKIES', 297.0, 'LAIRD & COMPANY', 23626, 'FIVE STAR PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-24945400016', '2020-01-31', 4876, 'QUICK MART / HIAWATHA', '655, ROBBINS RD', 'HIAWATHA', '52233.0', 'POINT(-91.672961 42.044452)', 57, 'LINN', 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY', 23626, 'FIVE STAR PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-20870100058', '2019-07-26', 4180, 'SMOKIN'' JOE''S #10 TOBACCO AND LIQUOR OUTLET', '480 7TH AVE', 'MARION', '52302', 'POINT(-91.605094 42.033366)', 57, 'LINN', 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY', 23626, 'FIVE STAR PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-38240500009', '2021-07-12', 2509, 'HY-VEE / DRUGTOWN #1 / CEDAR RAPIDS', '1520 6TH ST SW', 'CEDAR RAPIDS', '52404.0', 'POINT(-91.67706 41.962419)', 57, 'LINN', 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY', 23626, 'FIVE STAR PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25239300126', '2020-02-14', 2560, 'HY-VEE FOOD STORE / MARION', '3600 BUSINESS HWY 151 EAST', 'MARION', '52302', NULL, 57, 'LINN', 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY', 23626, 'FIVE STAR PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-43754900017', '2022-01-13', 2130, 'SYCAMORE CONVENIENCE', '617 SYCAMORE', 'WATERLOO', '50703.0', 'POINT(-92.335358 42.497854)', 7, 'BLACK HAWK', 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY', 23626, 'FIVE STAR PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-56091000021', '2023-02-22', 5636, 'BIG DISCOUNT LIQUOR', '5427  CENTER POINT RD', 'CEDAR RAPIDS', '52402.0', 'POINT(-91.66808 42.03348)', NULL, 'LINN', 1011100, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY', 23824, 'FIVE STAR', 24, 375, 2.09, 3.14, 48, 150.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-52050200033', '2022-10-12', 5374, 'IOWA LIQUOR & TOBACCO', '1021 EAST MAIN STREET', 'OTTUMWA', '52501', 'POINT(-92.400693 41.010401)', NULL, 'WAPELLO', 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY', 23824, 'FIVE STAR', 24, 375, 2.09, 3.14, 48, 150.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18773600030', '2019-04-15', 5482, 'IOWA MINI MART', '234 W 3RD ST', 'DAVENPORT', '52801', 'POINT(-90.576054 41.522413)', 82, 'SCOTT', 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY', 23824, 'FIVE STAR', 24, 375, 2.09, 3.14, 48, 150.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-50390800007', '2022-08-17', 6328, 'BEST DEALS / RAYMOND', '101 COMMERCIAL STREET', 'RAYMOND', '50667', 'POINT(-92.219401 42.466286)', NULL, 'BLACK HAWK', 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY', 23826, 'FIVE STAR', 12, 750, 3.99, 5.99, 24, 143.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19453700012', '2019-05-20', 2568, 'HY-VEE FOOD STORE #4 / CEDAR RAPIDS', '1556 FIRST AVENUE NE', 'CEDAR RAPIDS', '52402', 'POINT(-91.650755 41.988967)', 57, 'LINN', 1011100.0, 'BLENDED WHISKIES', 297, 'LAIRD & COMPANY', 23826, 'FIVE STAR', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-17818500150', '2019-02-27', 2614, 'HY-VEE #3 FOOD & DRUGSTORE / DAVENPORT', '1823 E KIMBERLY RD', 'DAVENPORT', '52807.0', 'POINT(-90.548919 41.556781)', 82, 'SCOTT', 1011100.0, 'BLENDED WHISKIES', 434.0, 'LUXCO INC', 24156, 'HAWKEYE BLENDED WHISKEY', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25065700013', '2020-02-06', 4795, 'WALGREENS #00359 / DES MOINES', '2545 E EUCLID AVE', 'DES MOINES', '50317', 'POINT(-93.568668 41.627702)', 77, 'POLK', 1011100.0, 'BLENDED WHISKIES', 300, 'MCCORMICK DISTILLING CO.', 24706, 'MCCORMICK BLEND WHISKEY', 12, 750, 4.09, 6.14, 24, 147.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27406100007', '2020-05-21', 4795, 'WALGREENS #00359 / DES MOINES', '2545 E EUCLID AVE', 'DES MOINES', '50317.0', 'POINT(-93.568668 41.627702)', 77, 'POLK', 1011100.0, 'BLENDED WHISKIES', 300.0, 'MCCORMICK DISTILLING CO.', 24706, 'MCCORMICK BLEND WHISKEY', 12, 750, 4.09, 6.14, 24, 147.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-44181200006', '2022-01-27', 4660, 'HILL BROTHERS JIFFY MART / CEDAR RAPIDS', '1904, MT VERNON RD SE', 'CEDAR RAPIDS', '52403.0', 'POINT(-91.642557 41.977226)', 57, 'LINN', 1011100.0, 'BLENDED WHISKIES', 260, 'DIAGEO AMERICAS', 25604, 'SEAGRAMS 7 CROWN', 12, 375, 3.5, 5.25, 48, 252.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53693800007', '2022-12-06', 9001, 'CEDAR RIDGE VINEYARDS', '1441 MARAK RD NW', 'SWISHER', '52338.0', 'POINT(-91.67744 41.83213)', NULL, 'JOHNSON', 1012300, 'SINGLE MALT SCOTCH', 125, 'CEDAR RIDGE VINEYARDS LL', 26474, 'CEDAR RIDGE QUINTESSENTIAL AMERICAN SINGLE MALT', 6, 750, 29.84, 44.76, 24, 1074.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-54966200005', '2023-01-16', 6242, 'WALL TO WALL WINE AND SPIRITS / WEST DES MOINES', '375 SOUTH JORDAN CREEK PARKWAY', 'WEST DES MOINES', '50266', 'POINT(-93.80947 41.56373)', NULL, 'DALLAS', 1011600.0, 'STRAIGHT RYE WHISKIES', 259, 'HEAVEN HILL BRANDS', 26555, 'ELIJAH CRAIG RYE', 6, 750, 17.5, 26.25, 24, 630.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31113400012', '2020-10-16', 4720, 'CHARITON BP', '107, EAST GRACE', 'CHARITON', '50049.0', 'POINT(-93.293312 41.005258)', 59, 'LUCAS', 1011400.0, 'TENNESSEE WHISKIES', 260, 'DIAGEO AMERICAS', 26656, 'GEORGE DICKEL #12', 12, 750, 13.5, 20.25, 24, 486.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-37852500001', '2021-06-28', 5462, '7STAR LIQUOR & TOBACCO OUTLET', '502 E AVE NW', 'CEDAR RAPIDS', '52405.0', 'POINT(-91.680323 41.977958)', 57, 'LINN', 1011400.0, 'TENNESSEE WHISKIES', 85, 'BROWN FORMAN CORP.', 26820, 'JACK DANIELS OLD #7 BLACK LABEL FLAT', 24, 375, 7.5, 11.25, 48, 540.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29640500093', '2020-08-21', 2558, 'HY-VEE FOOD STORE / MOUNT PLEASANT', '1700 E WASHINGTON', 'MOUNT PLEASANT', '52641.0', 'POINT(-91.52888 40.962331)', 44, 'HENRY', 1011400.0, 'TENNESSEE WHISKIES', 85, 'BROWN FORMAN CORP.', 26826, 'JACK DANIELS OLD #7 BLACK LABEL', 12, 750, 15.57, 23.36, 24, 560.64, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34600800011', '2021-02-25', 3757, 'WAL-MART 3590 / SIOUX CITY', '3101 FLOYD BLVD', 'SIOUX CITY', '51108.0', 'POINT(-96.37287 42.530454)', 97, 'WOODBURY', 1011400.0, 'TENNESSEE WHISKIES', 85.0, 'BROWN FORMAN CORP.', 26826, 'JACK DANIELS OLD #7 BLACK LABEL', 12, 750, 15.57, 23.36, 24, 560.64, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-40121000019', '2021-09-15', 4236, 'FAREWAY STORES #551 / EAGLE GROVE', '205 NW  1ST ST', 'EAGLE GROVE', '50533.0', 'POINT(-93.903801 42.665165)', 99, 'WRIGHT', 1011400.0, 'TENNESSEE WHISKIES', 85, 'BROWN FORMAN CORP.', 26826, 'JACK DANIELS OLD #7 BLACK LABEL', 12, 750, 15.57, 23.36, 24, 560.64, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-15180200008', '2018-10-22', 2575, 'HY-VEE FOOD STORE #1 / WATERLOO', '2834 ANSBOROUGH AVE', 'WATERLOO', '50702.0', 'POINT(-92.376624 42.471767)', 7, 'BLACK HAWK', 1011400.0, 'TENNESSEE WHISKIES', 85.0, 'BROWN FORMAN CORP.', 26826, 'JACK DANIELS OLD #7 BLACK LBL', 12, 750, 15.57, 23.36, 24, 560.64, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-40944700012', '2021-10-13', 2191, 'KEOKUK SPIRITS', '1013 MAIN', 'KEOKUK', '52632.0', 'POINT(-91.387797 40.400038)', 56, 'LEE', 1011400.0, 'TENNESSEE WHISKIES', 85.0, 'BROWN FORMAN CORP.', 26826, 'JACK DANIELS OLD #7 BLACK LABEL', 12, 750, 15.57, 23.36, 24, 560.64, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-59765600014', '2023-06-27', 2666, 'HY-VEE FOOD STORE #2 / STATE ANKENY', '2510 SW STATE ST', 'ANKENY', '50023.0', 'POINT(-93.623933985 41.705033985)', NULL, 'POLK', 1011400.0, 'TENNESSEE WHISKIES', 85, 'BROWN FORMAN CORP.', 26826, 'JACK DANIELS OLD #7 BLACK LABEL', 12, 750, 15.91, 23.87, 24, 572.88, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-54617200006', '2023-01-04', 6008, 'TARGET STORE T-3374 / IOWA CITY', '113 E WASHINGTON ST', 'IOWA CITY', '52240', 'POINT(-91.53395 41.66008)', NULL, 'JOHNSON', 1011400.0, 'TENNESSEE WHISKIES', 85, 'BROWN FORMAN CORP.', 26826, 'JACK DANIELS OLD #7 BLACK LABEL', 12, 750, 15.91, 23.87, 24, 572.88, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-59914100013', '2023-06-30', 5607, 'CASEY''S GENERAL STORE #3294 / URBANA', '5350 31ST AVE', 'URBANA', '52345.0', 'POINT(-91.889529038 42.2465789840001)', NULL, 'BENTON', 1011400.0, 'TENNESSEE WHISKIES', 85, 'BROWN FORMAN CORP.', 26826, 'JACK DANIELS OLD #7 BLACK LABEL', 12, 750, 15.91, 23.87, 24, 572.88, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-20976100041', '2019-08-01', 3385, 'SAM''S CLUB 8162 / CEDAR RAPIDS', '2605 BLAIRS FERRY RD NE', 'CEDAR RAPIDS', '52402', 'POINT(-91.67969 42.031819)', 57, 'LINN', 1011600.0, 'STRAIGHT RYE WHISKIES', 260.0, 'DIAGEO AMERICAS', 27025, 'BULLEIT 95 RYE', 12, 750, 16.5, 24.75, 24, 594.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53506500040', '2022-11-30', 2536, 'HY-VEE / PLEASANT HILL', '4815 MAPLE DRIVE', 'PLEASANT HILL', '50317.0', 'POINT(-93.51874 41.59714)', NULL, 'POLK', 1011600, 'STRAIGHT RYE WHISKIES', 260, 'DIAGEO AMERICAS', 27025, 'BULLEIT 95 RYE', 12, 750, 17.49, 26.24, 24, 629.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25022500055', '2020-02-04', 2623, 'HY-VEE FOOD STORE #4 / SIOUX CITY', '2827 HAMILTON BLVD', 'SIOUX CITY', '51104', 'POINT(-96.417783 42.519886)', 97, 'WOODBURY', 1011600.0, 'STRAIGHT RYE WHISKIES', 65, 'JIM BEAM BRANDS', 27056, 'JIM BEAM RYE', 12, 750, 13.5, 20.25, 24, 486.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29165300047', '2020-08-03', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314.0', 'POINT(-93.613739 41.60572)', 77, 'POLK', 1011600.0, 'STRAIGHT RYE WHISKIES', 65, 'JIM BEAM BRANDS', 27066, 'OLD OVERHOLT RYE', 12, 750, 11.54, 17.31, 24, 415.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25590700050', '2020-03-03', 3494, 'SAM''S CLUB 6514 / WATERLOO', '210 EAST TOWER PARK DR', 'WATERLOO', '50702.0', 'POINT(-92.353103 42.456374)', 7, 'BLACK HAWK', 1011600.0, 'STRAIGHT RYE WHISKIES', 255, 'INFINIUM SPIRITS', 27125, 'TEMPLETON 6YR RYE', 6, 750, 22.75, 34.13, 24, 819.12, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-32486700005', '2020-12-07', 2524, 'HY-VEE FOOD STORE / DUBUQUE', '3500 DODGE ST', 'DUBUQUE', '52001.0', NULL, 31, 'DUBUQUE', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65.0, 'JIM BEAM BRANDS', 27392, 'JIM BEAM MAPLE', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-57832100006', '2023-04-25', 9001, 'CEDAR RIDGE VINEYARDS', '1441 MARAK RD NW', 'SWISHER', '52338.0', 'POINT(-91.677564118 41.831322653)', NULL, 'JOHNSON', 1011100.0, 'BLENDED WHISKIES', 125, 'CEDAR RIDGE VINEYARDS LL', 27464, 'CEDAR RIDGE WHEAT WHISKEY', 6, 750, 18.67, 28.01, 24, 672.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31017500102', '2020-10-14', 2642, 'HY-VEE WINE AND SPIRITS / PELLA', '512 E OSKALOOSA', 'PELLA', '50219.0', 'POINT(-92.899277 41.396961)', 63, 'MARION', 1011100.0, 'BLENDED WHISKIES', 154, 'DUNKEL CORPORATION / IOWA DISTILLING', 27629, 'PRAIRIE FIRE', 12, 750, 9.09, 13.64, 24, 327.36, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-14689700001', '2018-09-26', 9002, 'MISSISSIPPI RIVER DISTILLERY', '303 N CODY RD', 'LECLAIRE', '52753', 'POINT(-90.343594 41.599733)', 82, 'SCOTT', 1011300.0, 'SINGLE BARREL BOURBON WHISKIES', 306, 'MISSISSIPPI RIVER DISTIL', 27677, 'CODY ROAD SINGLE BARREL', 6, 750, 25.0, 37.5, 24, 900.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-51976600097', '2022-10-11', 2549, 'HY-VEE FOOD STORE / INDIANOLA', '910 N JEFFERSON', 'INDIANOLA', '50125', NULL, NULL, 'WARREN', 1011100.0, 'BLENDED WHISKIES', 65, 'JIM BEAM BRANDS', 27682, 'JIM BEAM KENTUCKY FIRE', 12, 750, 11.0, 16.5, 24, 396.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-51849700005', '2022-10-06', 2572, 'HY-VEE FOOD STORE / CEDAR FALLS', '6301 UNIVERSITY', 'CEDAR FALLS', '50613', 'POINT(-92.435236 42.512789)', NULL, 'BLACK HAWK', 1011100.0, 'BLENDED WHISKIES', 65, 'JIM BEAM BRANDS', 27682, 'JIM BEAM KENTUCKY FIRE', 12, 750, 11.0, 16.5, 24, 396.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-47136400013', '2022-05-05', 2666, 'HY-VEE FOOD STORE #2 / STATE ANKENY', '2510 SW STATE ST', 'ANKENY', '50023.0', 'POINT(-93.621928 41.705447)', 77, 'POLK', 1011100.0, 'BLENDED WHISKIES', 492, 'WESTERN SPIRITS BEVERAGE', 27697, 'BIRD DOG APPLE', 6, 750, 11.5, 17.25, 24, 414.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-30877100007', '2020-10-09', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314.0', 'POINT(-93.613739 41.60572)', 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 27783, 'JIM BEAM APPLE', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23729000038', '2019-12-06', 3651, 'WAL-MART 1491 / INDIANOLA', '1500 NORTH JEFFERSON', 'INDIANOLA', '50125', NULL, 91, 'WARREN', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65.0, 'JIM BEAM BRANDS', 27783, 'JIM BEAM APPLE', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-38130700007', '2021-07-07', 4312, 'I-80 LIQUOR / COUNCIL BLUFFS', '2411 S 24TH ST #1', 'COUNCIL BLUFFS', '51501.0', 'POINT(-95.8792 41.238092)', 78, 'POTTAWATTAMIE', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 27783, 'JIM BEAM APPLE', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26860700047', '2020-04-27', 2573, 'HY-VEE FOOD STORE / MUSCATINE', '2400 2ND AVE', 'MUSCATINE', '52761.0', 'POINT(-91.035138 41.451349)', 70, 'MUSCATINE', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 27783, 'JIM BEAM APPLE', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-35501300001', '2021-04-01', 4971, 'FAREWAY STORES #138 / PLEASANT HILL', '5500, E UNIVERSITY AVE', 'PLEASANT HILL', '50327.0', 'POINT(-93.505732 41.599274)', 77, 'POLK', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 154.0, 'DUNKEL CORPORATION / IOWA DISTILLING', 27832, 'IOWA DISTILLING COMPANY STRAIGHT BOURBON WHISKEY', 6, 750, 19.95, 29.93, 24, 718.32, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-50074100003', '2022-08-04', 2515, 'HY-VEE FOOD STORE #1 / MASON CITY', '2400 4TH ST SW', 'MASON CITY', '50401', 'POINT(-93.235588 43.148451)', NULL, 'CERRO GORDO', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 28043, 'JIM BEAM VANILLA', 12, 750, 11.0, 16.5, 24, 396.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25325300002', '2020-02-19', 5230, 'POINT LIQUOR & TOBACCO', '3221, CENTER POINT RD NE', 'CEDAR RAPIDS', '52402', 'POINT(-91.663629 42.01133)', 57, 'LINN', 1042100.0, 'IMPORTED DRY GINS', 35, 'BACARDI USA INC', 28236, 'BOMBAY SAPPHIRE GIN', 12, 750, 13.5, 20.25, 24, 486.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31067400088', '2020-10-16', 2505, 'HY-VEE WINE AND SPIRITS / BOONE', '1111  8TH ST', 'BOONE', '50036.0', 'POINT(-93.876107 42.063831)', 8, 'BOONE', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 28279, 'JIM BEAM PEACH', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29556000137', '2020-08-18', 2651, 'HY-VEE / WAVERLY', '1311 4 STREET SW', 'WAVERLY', '50677.0', 'POINT(-92.475403 42.712263)', 9, 'BREMER', 1011200.0, 'STRAIGHT BOURBON WHISKIES', 65, 'JIM BEAM BRANDS', 28279, 'JIM BEAM PEACH', 12, 750, 10.5, 15.75, 24, 378.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-35234100010', '2021-03-23', 2663, 'HY-VEE FOOD STORE / URBANDALE', '8701 DOUGLAS', 'URBANDALE', '50322.0', 'POINT(-93.739105 41.629364)', 77, 'POLK', 1042100.0, 'IMPORTED DRY GINS', 300.0, 'MCCORMICK DISTILLING CO.', 28350, 'BROKERS GIN', 12, 750, 11.5, 17.25, 24, 414.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-52080200044', '2022-10-13', 6242, 'WALL TO WALL WINE AND SPIRITS / WEST DES MOINES', '375 SOUTH JORDAN CREEK PARKWAY', 'WEST DES MOINES', '50266', 'POINT(-93.80947 41.56317)', NULL, 'DALLAS', 1042100.0, 'IMPORTED DRY GINS', 357, 'PALM BAY INTERNATIONAL', 28465, 'DRUMSHANBO GUNPOWDER GIN', 6, 750, 20.84, 31.26, 24, 750.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-15135300028', '2018-10-18', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314.0', 'POINT(-93.613739 41.60572)', 77, 'POLK', 1042100.0, 'IMPORTED DRY GINS', 240.0, 'WILLIAM GRANT & SONS INC', 28627, 'HENDRICK''S GIN', 6, 1000, 21.17, 31.76, 18, 571.68, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-41451100015', '2021-10-28', 2587, 'HY-VEE FOOD STORE / JOHNSTON', '5750 MERLE HAY ROAD', 'JOHNSTON', '50131.0', 'POINT(-93.697731 41.665172)', 77, 'POLK', 1042100.0, 'IMPORTED DRY GINS', 65.0, 'JIM BEAM BRANDS', 28778, 'ROKU GIN', 6, 750, 16.5, 24.75, 24, 594.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-39761000081', '2021-09-02', 2665, 'HY-VEE / WAUKEE', '1005 E HICKMAN RD', 'WAUKEE', '50263.0', 'POINT(-93.854477 41.615059)', 25, 'DALLAS', 1042100.0, 'IMPORTED DRY GINS', 260, 'DIAGEO AMERICAS', 28858, 'TANQUERAY SEVILLA ORANGE', 12, 750, 13.5, 20.25, 24, 486.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27027100072', '2020-05-05', 2651, 'HY-VEE / WAVERLY', '1311 4 STREET SW', 'WAVERLY', '50677.0', 'POINT(-92.475403 42.712263)', 9, 'BREMER', 1042100.0, 'IMPORTED DRY GINS', 260, 'DIAGEO AMERICAS', 28866, 'TANQUERAY GIN', 12, 750, 13.5, 20.25, 24, 486.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-51816900026', '2022-10-05', 2590, 'HY-VEE FOOD STORE #5 / CEDAR RAPIDS', '3235 OAKLAND ROAD NE', 'CEDAR RAPIDS', '52402', 'POINT(-91.658111 42.010962)', NULL, 'LINN', 1042100.0, 'IMPORTED DRY GINS', 260, 'DIAGEO AMERICAS', 28866, 'TANQUERAY GIN', 12, 750, 13.99, 20.99, 24, 503.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-43739100001', '2022-01-12', 4312, 'I-80 LIQUOR / COUNCIL BLUFFS', '2411 S 24TH ST #1', 'COUNCIL BLUFFS', '51501.0', 'POINT(-95.8792 41.238092)', 78, 'POTTAWATTAMIE', 1042100.0, 'IMPORTED DRY GINS', 260, 'DIAGEO AMERICAS', 28866, 'TANQUERAY GIN', 12, 750, 13.5, 20.25, 24, 486.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23795800009', '2019-12-10', 3889, 'WAL-MART 1005 / WAVERLY', '700  29 ST SW', 'WAVERLY', '50677', 'POINT(-92.478899 42.700321)', 9, 'BREMER', 1042100.0, 'IMPORTED DRY GINS', 260.0, 'DIAGEO AMERICAS', 28866, 'TANQUERAY GIN', 12, 750, 13.5, 20.25, 24, 486.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-30854500032', '2020-10-08', 3670, 'WAL-MART 2827 / CORALVILLE', '2801 COMMERCE DR', 'CORALVILLE', '52241.0', 'POINT(-91.610774 41.695806)', 52, 'JOHNSON', 1041100.0, 'AMERICAN DRY GINS', 55, 'SAZERAC NORTH AMERICA', 29710, 'CALIBER GIN', 12, 750, 3.21, 4.82, 24, 115.68, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-16364300024', '2018-12-17', 3805, 'WASHINGTON STREET MINI MART', '1601 WASHINGTON ST', 'DAVENPORT', '52804.0', 'POINT(-90.596253 41.535982)', 82, 'SCOTT', 1041100.0, 'AMERICAN DRY GINS', 370.0, 'PERNOD RICARD USA', 32231, 'SEAGRAMS EXTRA DRY GIN MINI', 12, 500, 3.3, 4.95, 36, 178.2, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-47185500016', '2022-05-06', 5327, 'MEGA SAVER', '3540 W BROADWAY', 'COUNCIL BLUFFS', '51501.0', 'POINT(-95.903766 41.261908)', 78, 'POTTAWATTAMIE', 1041100.0, 'AMERICAN DRY GINS', 370, 'PERNOD RICARD USA', 32234, 'SEAGRAMS EXTRA DRY GIN', 24, 375, 3.39, 5.09, 48, 244.32, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-16816400007', '2019-01-08', 5691, 'LOGAN AVE CONVENIENCE STORE / WATERLOO', '735 LOGAN AVE', 'WATERLOO', '50703.0', 'POINT(-92.337744 42.510453)', 7, 'BLACK HAWK', 1041100.0, 'AMERICAN DRY GINS', 370.0, 'PERNOD RICARD USA', 32234, 'SEAGRAMS EXTRA DRY GIN', 24, 375, 3.39, 5.09, 48, 244.32, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-17358600026', '2019-02-05', 5415, 'PRIME MART 7 / WATERLOO', '1309 LAFAYETTE ST', 'WATERLOO', '50703.0', 'POINT(-92.3272 42.494092)', 7, 'BLACK HAWK', 1041100.0, 'AMERICAN DRY GINS', 370.0, 'PERNOD RICARD USA', 32234, 'SEAGRAMS EXTRA DRY GIN', 24, 375, 3.39, 5.09, 48, 244.32, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34889000020', '2021-03-09', 5415, 'PRIME MART 7 / WATERLOO', '1309 LAFAYETTE ST', 'WATERLOO', '50703.0', 'POINT(-92.3272 42.494092)', 7, 'BLACK HAWK', 1041100.0, 'AMERICAN DRY GINS', 370.0, 'PERNOD RICARD USA', 32234, 'SEAGRAMS EXTRA DRY GIN', 24, 375, 3.39, 5.09, 48, 244.32, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34695900025', '2021-03-02', 5431, 'BREW COFFEE WINE SPIRIT AND CIGARS', '346 PLYMOUTH ST SW', 'LE MARS', '51031.0', 'POINT(-96.171858 42.793075)', 75, 'PLYMOUTH', 1041100.0, 'AMERICAN DRY GINS', 370.0, 'PERNOD RICARD USA', 32235, 'SEAGRAMS EXTRA DRY GIN PET', 12, 750, 6.99, 10.49, 24, 251.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-52939900025', '2022-11-11', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314.0', 'POINT(-93.61378 41.60575)', NULL, 'POLK', 1041200, 'FLAVORED GIN', 772, 'INTERCONTINENTAL PACKAGING COMPANY/PRESTIGE BEVERAGE GROUP', 33110, 'INDOGGO STRAWBERRY GIN', 12, 750, 15.0, 22.5, 24, 540.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-17665700125', '2019-02-20', 2512, 'HY-VEE WINE AND SPIRITS / IOWA CITY', '1720 WATERFRONT DR', 'IOWA CITY', '52240.0', 'POINT(-91.530463 41.642764)', 52, 'JOHNSON', 1032200.0, 'IMPORTED FLAVORED VODKA', 370.0, 'PERNOD RICARD USA', 33466, 'ABSOLUT LIME MINI', 10, 600, 5.88, 8.82, 30, 264.6, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31833000001', '2020-11-10', 5934, 'CITY LIQUOR / IOWA CITY', '425 S GILBERT ST', 'IOWA CITY', '52240.0', 'POINT(-91.530225 41.656031)', 52, 'JOHNSON', 1032200.0, 'IMPORTED FLAVORED VODKA', 115, 'CONSTELLATION BRANDS INC', 33658, 'SVEDKA MANGO PINEAPPLE', 12, 750, 8.75, 13.13, 24, 315.12, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-20151400014', '2019-06-21', 5740, 'NEW STAR / KNOXVILLE', '901 WEST PLEASANT ST', 'KNOXVILLE', '50138', 'POINT(-93.107862 41.320744)', 63, 'MARION', 1032200.0, 'IMPORTED FLAVORED VODKA', 115, 'CONSTELLATION BRANDS INC', 33658, 'SVEDKA MANGO PINEAPPLE', 12, 750, 8.25, 12.38, 24, 297.12, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26574500065', '2020-04-15', 3899, 'WAL-MART 3762 / WDM', '6365 STAGECOACH DR', 'WEST DES MOINES', '50266.0', 'POINT(-93.795512 41.558107)', 77, 'POLK', 1032200.0, 'IMPORTED FLAVORED VODKA', 115, 'CONSTELLATION BRANDS INC', 33658, 'SVEDKA MANGO PINEAPPLE', 12, 750, 8.75, 13.13, 24, 315.12, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-42572100110', '2021-12-03', 4291, 'FAREWAY STORES #597 / CRESTON', '105 E ADAMS ST', 'CRESTON', '50801.0', NULL, 88, 'UNION', 1032200.0, 'IMPORTED FLAVORED VODKA', 115, 'CONSTELLATION BRANDS INC', 33663, 'SVEDKA STRAWBERRY LEMONADE', 12, 750, 8.0, 12.0, 24, 288.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-47324700004', '2022-05-11', 2512, 'HY-VEE WINE AND SPIRITS / IOWA CITY', '1720 WATERFRONT DR', 'IOWA CITY', '52240.0', 'POINT(-91.530439 41.642724)', 52, 'JOHNSON', 1032100.0, 'IMPORTED VODKAS', 370, 'PERNOD RICARD USA', 34006, 'ABSOLUT SWEDISH VODKA 80PRF', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-52120700005', '2022-10-14', 2677, 'HY-VEE FAST & FRESH EXPRESS / CENTERVILLE', '607 N 18TH ST', 'CENTERVILLE', '52544', 'POINT(-92.867967 40.737617)', NULL, 'APPANOOSE', 1032100.0, 'IMPORTED VODKAS', 370, 'PERNOD RICARD USA', 34006, 'ABSOLUT SWEDISH VODKA 80PRF', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-51729800050', '2022-10-03', 6242, 'WALL TO WALL WINE AND SPIRITS / WEST DES MOINES', '375 SOUTH JORDAN CREEK PARKWAY', 'WEST DES MOINES', '50266', 'POINT(-93.80947 41.56317)', NULL, 'DALLAS', 1032100.0, 'IMPORTED VODKAS', 370, 'PERNOD RICARD USA', 34006, 'ABSOLUT SWEDISH VODKA 80PRF', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-14962200003', '2018-10-10', 2536, 'HY-VEE / PLEASANT HILL', '4815 MAPLE DRIVE', 'PLEASANT HILL', '50317', 'POINT(-93.519187 41.598109)', 77, 'POLK', 1032100.0, 'IMPORTED VODKAS', 370, 'PERNOD RICARD USA', 34006, 'ABSOLUT SWEDISH VODKA 80PRF', 12, 750, 11.49, 17.24, 24, 413.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-49076200094', '2022-07-11', 2648, 'HY-VEE #4 / WDM', '555 S 51ST ST', 'WEST DES MOINES', '50265', 'POINT(-93.77358 41.561217)', 77, 'POLK', 1032100.0, 'IMPORTED VODKAS', 370, 'PERNOD RICARD USA', 34006, 'ABSOLUT SWEDISH VODKA 80PRF', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26024500019', '2020-03-20', 5807, 'CASEY''S GENERAL STORE #1028 / MIDDLETOWN', '75 MAIN ST', 'MIDDLETOWN', '52638.0', NULL, 29, 'DES MOINES', 1032100.0, 'IMPORTED VODKAS', 370, 'PERNOD RICARD USA', 34006, 'ABSOLUT SWEDISH VODKA 80PRF', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25379600014', '2020-02-21', 5807, 'CASEY''S GENERAL STORE #1028 / MIDDLETOWN', '75 MAIN ST', 'MIDDLETOWN', '52638', NULL, 29, 'DES MOINES', 1032100.0, 'IMPORTED VODKAS', 370, 'PERNOD RICARD USA', 34006, 'ABSOLUT SWEDISH VODKA 80PRF', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-50530800062', '2022-08-22', 2619, 'HY-VEE WINE AND SPIRITS / WDM', '1725  74TH ST', 'WEST DES MOINES', '50266', 'POINT(-93.808855 41.598515)', NULL, 'POLK', 1032200.0, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA', 34014, 'ABSOLUT APEACH', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-59765100032', '2023-06-27', 2663, 'HY-VEE FOOD STORE / URBANDALE', '8701 DOUGLAS', 'URBANDALE', '50322.0', 'POINT(-93.738906371 41.630504742)', NULL, 'POLK', 1032200.0, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA', 34030, 'ABSOLUT CITRON', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-36099500061', '2021-04-26', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314.0', 'POINT(-93.613739 41.60572)', 77, 'POLK', 1032200.0, 'IMPORTED FLAVORED VODKA', 370.0, 'PERNOD RICARD USA', 34036, 'ABSOLUT PEARS', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-56797100008', '2023-03-20', 2619, 'HY-VEE WINE AND SPIRITS / WDM', '1725  74TH ST', 'WEST DES MOINES', '50266.0', NULL, NULL, 'POLK', 1032200, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA', 34036, 'ABSOLUT PEARS', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-52364000027', '2022-10-24', 3773, 'BENZ DISTRIBUTING', '501 7TH AVE SE', 'CEDAR RAPIDS', '52401', 'POINT(-91.659875 41.97574)', NULL, 'LINN', 1032200.0, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA', 34036, 'ABSOLUT PEARS', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-61191300006', '2023-08-11', 2624, 'HY-VEE #2 / DUBUQUE', '2395 NW ARTERIAL RD', 'DUBUQUE', '52002', 'POINT(-90.744462996 42.516845992)', NULL, 'DUBUQUE', 1032200.0, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA', 34116, 'ABSOLUT MANDRIN', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53216800007', '2022-11-21', 2635, 'HY-VEE #4 / DAVENPORT', '4064 E 53RD ST', 'DAVENPORT', '52807.0', 'POINT(-90.51377 41.57494)', NULL, 'SCOTT', 1032200, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA', 34116, 'ABSOLUT MANDRIN', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19993100072', '2019-06-14', 3354, 'SAM''S CLUB 8238 / DAVENPORT', '3845 ELMORE AVE.', 'DAVENPORT', '52807', 'POINT(-90.527081 41.559731)', 82, 'SCOTT', 1032100.0, 'IMPORTED VODKAS', 420, 'MOET HENNESSY USA', 34162, 'BELVEDERE VODKA', 6, 1000, 20.62, 30.93, 18, 556.74, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-15231300026', '2018-10-23', 2572, 'HY-VEE FOOD STORE / CEDAR FALLS', '6301 UNIVERSITY', 'CEDAR FALLS', '50613.0', 'POINT(-92.435236 42.512789)', 7, 'BLACK HAWK', 1032100.0, 'IMPORTED VODKAS', 65.0, 'JIM BEAM BRANDS', 34188, 'EFFEN VODKA', 6, 750, 12.5, 18.75, 24, 450.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-35310300027', '2021-03-25', 2130, 'SYCAMORE CONVENIENCE', '617 SYCAMORE', 'WATERLOO', '50703.0', 'POINT(-92.335358 42.497854)', 7, 'BLACK HAWK', 1032100.0, 'IMPORTED VODKAS', 35.0, 'BACARDI USA INC', 34422, 'GREY GOOSE', 6, 1000, 22.75, 34.13, 18, 614.34, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-36216900061', '2021-04-29', 4988, 'HAPPY''S WINE & SPIRITS', '5925 UNIVERSITY AVE', 'CEDAR FALLS', '50613.0', 'POINT(-92.429331 42.512766)', 7, 'BLACK HAWK', 1032100.0, 'IMPORTED VODKAS', 35.0, 'BACARDI USA INC', 34422, 'GREY GOOSE', 6, 1000, 22.75, 34.13, 18, 614.34, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18272200055', '2019-03-21', 3420, 'SAM''S CLUB 6344 / WINDSOR HEIGHTS', '1101  73RD ST', 'WINDSOR HEIGHTS', '50311', 'POINT(-93.718027 41.599172)', 77, 'POLK', 1032100.0, 'IMPORTED VODKAS', 35, 'BACARDI USA INC', 34422, 'GREY GOOSE', 6, 1000, 22.5, 33.75, 18, 607.5, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-42987400019', '2021-12-16', 5102, 'WILKIE LIQUORS', '724 1ST  ST  SE', 'MOUNT VERNON', '52314.0', 'POINT(-91.410401 41.918328)', 57, 'LINN', 1032100.0, 'IMPORTED VODKAS', 35, 'BACARDI USA INC', 34422, 'GREY GOOSE', 6, 1000, 19.0, 28.5, 18, 513.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29485000046', '2020-08-14', 3944, 'SAM''S CLUB 4973 / DUBUQUE', '4400 ASBURY RD', 'DUBUQUE', '52002.0', 'POINT(-90.737821 42.515289)', 31, 'DUBUQUE', 1032100.0, 'IMPORTED VODKAS', 35, 'BACARDI USA INC', 34422, 'GREY GOOSE', 6, 1000, 22.75, 34.13, 18, 614.34, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27712600009', '2020-06-04', 5135, 'FAREWAY STORES #155 / HUXLEY', '911 HWY 69', 'HUXLEY', '50124.0', NULL, 85, 'STORY', 1032100.0, 'IMPORTED VODKAS', 35.0, 'BACARDI USA INC', 34433, 'GREY GOOSE', 12, 750, 18.49, 27.74, 24, 665.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19968500019', '2019-06-13', 2663, 'HY-VEE FOOD STORE / URBANDALE', '8701 DOUGLAS', 'URBANDALE', '50322', 'POINT(-93.739105 41.629364)', 77, 'POLK', 1032200.0, 'IMPORTED FLAVORED VODKA', 260, 'DIAGEO AMERICAS', 34449, 'KETEL ONE CITROEN', 12, 750, 12.5, 18.75, 24, 450.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-37450700091', '2021-06-14', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314.0', 'POINT(-93.613739 41.60572)', 77, 'POLK', 1032200.0, 'IMPORTED FLAVORED VODKA', 260, 'DIAGEO AMERICAS', 34449, 'KETEL ONE CITROEN', 12, 750, 11.33, 17.0, 24, 408.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-28771400048', '2020-07-16', 2106, 'HILLSTREET NEWS AND TOBACCO', '2217 COLLEGE', 'CEDAR FALLS', '50613', 'POINT(-92.455796 42.517182)', 7, 'BLACK HAWK', 1032100.0, 'IMPORTED VODKAS', 434, 'LUXCO INC', 34546, 'PEARL 80PRF', 12, 750, 7.0, 10.5, 24, 252.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-47374800146', '2022-05-12', 4988, 'HAPPY''S WINE & SPIRITS', '5925 UNIVERSITY AVE', 'CEDAR FALLS', '50613.0', 'POINT(-92.429644 42.512762)', 7, 'BLACK HAWK', 1031200.0, 'AMERICAN FLAVORED VODKA', 434, 'LUXCO INC', 34702, 'PEARL POMEGRANATE', 12, 750, 7.0, 10.5, 24, 252.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-13872300019', '2018-08-15', 3773, 'BENZ DISTRIBUTING', '501 7TH AVE SE', 'CEDAR RAPIDS', '52401.0', 'POINT(-91.659875 41.97574)', 57, 'LINN', 1032200.0, 'IMPORTED FLAVORED VODKA', 277.0, 'STOLI GROUP', 34786, 'STOLICHNAYA BLUEBERI', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-56248200010', '2023-02-28', 5926, 'GOPUFF / IOWA CITY', '1907 STEVENS DR  UNITS C-E', 'IOWA CITY', '52240.0', 'POINT(-91.53454 41.64172)', NULL, 'JOHNSON', 1031100, 'AMERICAN VODKAS', 115, 'CONSTELLATION BRANDS INC', 34820, 'SVEDKA 80PRF', 12, 750, 8.0, 12.0, 24, 288.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27098300020', '2020-05-08', 5722, 'PETRO STOP - NEWTON', '404 SOUTH 11TH AVENUE WEST', 'NEWTON', '50208.0', 'POINT(-93.058352 41.690355)', 50, 'JASPER', 1032100.0, 'IMPORTED VODKAS', 115, 'CONSTELLATION BRANDS INC', 34820, 'SVEDKA 80PRF', 12, 750, 8.25, 12.38, 24, 297.12, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-28590200071', '2020-07-09', 2665, 'HY-VEE / WAUKEE', '1005 E HICKMAN RD', 'WAUKEE', '50263', 'POINT(-93.854477 41.615059)', 25, 'DALLAS', 1032100.0, 'IMPORTED VODKAS', 115, 'CONSTELLATION BRANDS INC', 34820, 'SVEDKA 80PRF', 12, 750, 8.25, 12.38, 24, 297.12, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-42745700003', '2021-12-09', 2515, 'HY-VEE FOOD STORE #1 / MASON CITY', '2400 4TH ST SW', 'MASON CITY', '50401.0', 'POINT(-93.235588 43.148451)', 17, 'CERRO GORDO', 1032100.0, 'IMPORTED VODKAS', 115, 'CONSTELLATION BRANDS INC', 34820, 'SVEDKA 80PRF', 12, 750, 8.0, 12.0, 24, 288.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-13613400005', '2018-08-02', 5251, 'NORTHSIDE LIQUOR', '1303, NORTH FEDERAL', 'MASON CITY', '50401.0', 'POINT(-93.201061 43.163663)', 17, 'CERRO GORDO', 1032100.0, 'IMPORTED VODKAS', 115.0, 'CONSTELLATION BRANDS INC', 34820, 'SVEDKA VODKA', 12, 750, 8.25, 12.38, 24, 297.12, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-16461500007', '2018-12-20', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314.0', 'POINT(-93.613739 41.60572)', 77, 'POLK', 1032100.0, 'IMPORTED VODKAS', 260.0, 'DIAGEO AMERICAS', 34856, 'TANQUERAY STERLING VODKA', 12, 750, 7.0, 10.5, 24, 252.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-21413900110', '2019-08-22', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314', 'POINT(-93.613739 41.60572)', 77, 'POLK', 1032100.0, 'IMPORTED VODKAS', 260.0, 'DIAGEO AMERICAS', 34856, 'TANQUERAY STERLING VODKA', 12, 750, 7.0, 10.5, 24, 252.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-40313800002', '2021-09-22', 2647, 'HY-VEE #7 / CEDAR RAPIDS', '5050 EDGEWOOD RD', 'CEDAR RAPIDS', '52411.0', 'POINT(-91.701581 42.030129)', 57, 'LINN', 1032200.0, 'IMPORTED FLAVORED VODKA', 277, 'STOLI GROUP', 34870, 'STOLICHNAYA RAZBERI', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19744200043', '2019-06-03', 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314', 'POINT(-93.613739 41.60572)', 77, 'POLK', 1032100.0, 'IMPORTED VODKAS', 239, 'RUSSIAN STANDARD VODKA', 35109, 'RUSSIAN STANDARD', 12, 750, 9.43, 14.15, 24, 339.6, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27958000002', '2020-06-12', 5624, 'CASEY''S GENERAL STORE #1065 / ASBURY', '5505 ASBURY RD', 'DUBUQUE', '52002.0', 'POINT(-90.758554 42.510488)', 31, 'DUBUQUE', 1031100.0, 'AMERICAN VODKAS', 55.0, 'SAZERAC NORTH AMERICA', 35315, 'BARTON VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-48893000092', '2022-07-05', 2552, 'HY-VEE FOOD STORE #3 / CEDAR RAPIDS', '20 WILSON AVENUE WEST', 'CEDAR RAPIDS', '52404', 'POINT(-91.658576 41.955859)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 421, 'SAZERAC COMPANY  INC', 35315, 'BARTON VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31680900013', '2020-11-04', 5849, 'SUPER QUICK STOP - COUNCIL BLUFFS', '2800 TWIN CITY DR. SUITE 10', 'COUNCIL BLUFFS', '51501.0', 'POINT(-95.889605 41.216413)', 78, 'POTTAWATTAMIE', 1031100.0, 'AMERICAN VODKAS', 55, 'SAZERAC NORTH AMERICA', 35315, 'BARTON VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-55669300096', '2023-02-08', 2502, 'HY-VEE WINE AND SPIRITS (1022) / ANKENY', '410 NORTH ANKENY BLVD', 'ANKENY', '50021.0', 'POINT(-93.60044 41.73464)', NULL, 'POLK', 1031100, 'AMERICAN VODKAS', 421, 'SAZERAC COMPANY  INC', 35315, 'BARTON VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-46914500010', '2022-04-27', 6027, 'EDDYVILLE TRAVEL PLAZA BP', '500 S MERINO AVE', 'EDDYVILLE', '52553', 'POINT(-92.628767 41.154584)', 90, 'WAPELLO', 1031100.0, 'AMERICAN VODKAS', 421, 'SAZERAC COMPANY  INC', 35315, 'BARTON VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-52191300038', '2022-10-18', 2535, 'HY-VEE FOOD STORE #1 / WDM', '1700 VALLEY WEST DR.', 'WEST DES MOINES', '50266.0', 'POINT(-93.752 41.59776)', NULL, 'POLK', 1031100, 'AMERICAN VODKAS', 421, 'SAZERAC COMPANY  INC', 35315, 'BARTON VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-20383300045', '2019-07-03', 2673, 'HY-VEE # 6/ DES MOINES', '420 COURT AVE', 'DES MOINES', '50309', 'POINT(-93.622454 41.584842)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 55, 'SAZERAC NORTH AMERICA', 35316, 'BARTON VODKA', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-56797100007', '2023-03-20', 2619, 'HY-VEE WINE AND SPIRITS / WDM', '1725  74TH ST', 'WEST DES MOINES', '50266.0', NULL, NULL, 'POLK', 1032200, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA', 35354, 'ABSOLUT MANGO', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-22404900006', '2019-10-08', 2572, 'HY-VEE FOOD STORE / CEDAR FALLS', '6301 UNIVERSITY', 'CEDAR FALLS', '50613', 'POINT(-92.435236 42.512789)', 7, 'BLACK HAWK', 1032200.0, 'IMPORTED FLAVORED VODKA', 370.0, 'PERNOD RICARD USA', 35354, 'ABSOLUT MANGO', 12, 750, 9.99, 14.99, 24, 413.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-44762300004', '2022-02-15', 5926, 'GOPUFF / IOWA CITY', '1907 STEVENS DR  UNITS C-E', 'IOWA CITY', '52240.0', 'POINT(-91.534512 41.641762)', 52, 'JOHNSON', 1031100.0, 'AMERICAN VODKAS', 259, 'HEAVEN HILL BRANDS', 35416, 'BURNETTS VODKA 80PRF', 12, 750, 4.5, 6.75, 24, 162.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-52933800062', '2022-11-10', 4509, 'AJ''S LIQUOR II', '2515 CHAMBERLAIN', 'AMES', '50010.0', 'POINT(-93.65084 42.02144)', NULL, 'STORY', 1031100, 'AMERICAN VODKAS', 259, 'HEAVEN HILL BRANDS', 35416, 'BURNETTS VODKA 80PRF', 12, 750, 4.5, 6.75, 24, 162.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27359100002', '2020-05-19', 5619, 'CASEY''S GENERAL STORE #3041 / ELK RUN HEIGHTS', '5202 LAFAYETTE RD', 'EVANSDALE', '50707.0', 'POINT(-92.257902 42.469069)', 7, 'BLACK HAWK', 1031100.0, 'AMERICAN VODKAS', 259.0, 'HEAVEN HILL BRANDS', 35416, 'BURNETTS VODKA 80PRF', 12, 750, 4.5, 6.75, 24, 162.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19370800061', '2019-05-15', 2501, 'HY-VEE  #2 / AMES', '640 LINCOLNWAY', 'AMES', '50010', 'POINT(-93.619455 42.022848)', 85, 'STORY', 1031100.0, 'AMERICAN VODKAS', 259, 'HEAVEN HILL BRANDS', 35416, 'BURNETTS VODKA 80PRF', 12, 750, 4.48, 6.72, 24, 161.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-14107200002', '2018-08-28', 5028, 'MIDTOWN LIQUOR', '1100, E 5TH ST', 'STORM LAKE', '50588', 'POINT(-95.186938 42.644563)', 11, 'BUENA VISTA', 1031100.0, 'AMERICAN VODKAS', 297.0, 'LAIRD & COMPANY', 35914, 'FIVE O''CLOCK VODKA', 24, 375, 1.93, 2.9, 48, 139.2, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23574300006', '2019-11-29', 4752, 'GASLAND / BURLINGTON', '1003 SUMMER ST', 'BURLINGTON', '52655', NULL, 29, 'DES MOINES', 1031100.0, 'AMERICAN VODKAS', 297.0, 'LAIRD & COMPANY', 35914, 'FIVE O''CLOCK VODKA', 24, 375, 1.93, 2.9, 48, 139.2, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26796400022', '2020-04-24', 5660, 'NORTH SIDE LIQUOR & TOBACCO / DUBUQUE', '2013 CENTRAL AVE', 'DUBUQUE', '52001.0', 'POINT(-90.670151 42.5116)', 31, 'DUBUQUE', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35914, 'FIVE O''CLOCK VODKA', 24, 375, 1.93, 2.9, 48, 139.2, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19822700011', '2019-06-05', 4503, 'CASEY''S GENERAL STORE #38 / TREYNOR', '102 W MAIN ST', 'TREYNOR', '51575', 'POINT(-95.617322 41.232472)', 78, 'POTTAWATTAMIE', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35916, 'FIVE O''CLOCK VODKA', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23410800036', '2019-11-23', 2507, 'HY-VEE FOOD STORE #1 / BURLINGTON', '939 ANGULAR', 'BURLINGTON', '52601', 'POINT(-91.110752 40.801889)', 29, 'DES MOINES', 1031100.0, 'AMERICAN VODKAS', 297.0, 'LAIRD & COMPANY', 35916, 'FIVE O''CLOCK VODKA', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-32253500001', '2020-11-27', 4929, 'CASEY''S GENERAL STORE #1680 / ADEL', '816 GREENE ST', 'ADEL', '50003.0', 'POINT(-94.018348 41.614408)', 25, 'DALLAS', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35916, 'FIVE O''CLOCK VODKA', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-42783300009', '2021-12-10', 2507, 'HY-VEE FOOD STORE #1 / BURLINGTON', '939 ANGULAR', 'BURLINGTON', '52601.0', 'POINT(-91.110752 40.801889)', 29, 'DES MOINES', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35916, 'FIVE O''CLOCK VODKA', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19038800008', '2019-04-29', 5226, 'KC BROTHERS', '214 MYRTLE ST', 'DAVENPORT', '52802', 'POINT(-90.589149 41.521586)', 82, 'SCOTT', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35916, 'FIVE O''CLOCK VODKA', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-36462000027', '2021-05-07', 3592, 'WAL-MART 0886 / FORT DODGE', '3036 1ST AVE SOUTH', 'FORT DODGE', '50501.0', 'POINT(-94.153456 42.505334)', 42, 'HARDIN', 1031100.0, 'AMERICAN VODKAS', 297.0, 'LAIRD & COMPANY', 35916, 'FIVE O''CLOCK VODKA', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-22456400001', '2019-10-11', 4664, 'CASEY''S GENERAL STORE #24 / BOONE', '1127 STORY', 'BOONE', '50036', 'POINT(-93.880068 42.067645)', 8, 'BOONE', 1031100.0, 'AMERICAN VODKAS', 297.0, 'LAIRD & COMPANY', 35916, 'FIVE O''CLOCK VODKA', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19222000020', '2019-05-07', 4588, 'SAM''S MINI MART / SIOUX CITY', '923 W 7TH ST', 'SIOUX CITY', '51103', 'POINT(-96.419074 42.503495)', 97, 'WOODBURY', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35916, 'FIVE O''CLOCK VODKA', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-37767400017', '2021-06-24', 3629, 'WAL-MART 1965 / COUNCIL BLUFFS', '3200 MANAWA DR', 'COUNCIL BLUFFS', '51503.0', NULL, 78, 'POTTAWATTAMIE', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35916, 'FIVE O''CLOCK VODKA', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18474600013', '2019-04-01', 2507, 'HY-VEE FOOD STORE #1 / BURLINGTON', '939 ANGULAR', 'BURLINGTON', '52601', 'POINT(-91.110752 40.801889)', 29, 'DES MOINES', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35916, 'FIVE O''CLOCK VODKA', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27020000001', '2020-05-05', 3942, 'TWIN TOWN LIQUOR', '104 HIGHWAY 30 WEST', 'TOLEDO', '52342.0', 'POINT(-92.579446 41.985985)', 86, 'TAMA', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19586800007', '2019-05-24', 4937, 'ROCSTOP', '1310 W SHERIDAN AVE', 'SHENANDOAH', '51601', 'POINT(-95.38464 40.765869)', 73, 'PAGE', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-20113000005', '2019-06-20', 2587, 'HY-VEE FOOD STORE / JOHNSTON', '5750 MERLE HAY ROAD', 'JOHNSTON', '50131', 'POINT(-93.697731 41.665172)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26377800006', '2020-04-07', 4500, 'CASEY''S GENERAL STORE #2788 / NORTH LIBERTY', '595 N KANSAS AVE', 'NORTH LIBERTY', '52317.0', 'POINT(-91.636952 41.751925)', 52, 'JOHNSON', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18146900005', '2019-03-14', 4338, 'RANDHAWA''S TRAVEL CENTER', '1659D MARSHALLTOWN BLVD', 'MELBOURNE', '50162', 'POINT(-93.100117 41.953843)', 64, 'MARSHALL', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34665500011', '2021-03-01', 5176, 'SMOKIN'' JOE''S #15 TOBACCO AND LIQUOR OUTLET', '455 EDGEWOOD RD NW', 'CEDAR RAPIDS', '52405.0', 'POINT(-91.715903 41.97805)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 297.0, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31405800007', '2020-10-27', 4657, 'CASEY''S GENERAL STORE #2526 / WELLSBURG', '308 N WASHINGTON', 'WELLSBURG', '50680.0', 'POINT(-92.925287 42.43855)', 38, 'GRUNDY', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18197400003', '2019-03-18', 5040, 'WILTON EXPRESS', '1300 NICOLAUS ST', 'WILTON', '52778', 'POINT(-91.034817 41.589962)', 70, 'MUSCATINE', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18241500041', '2019-03-20', 2606, 'HY-VEE WINE AND SPIRITS / HUMBOLDT', '1011  13TH ST NORTH', 'HUMBOLDT', '50548', 'POINT(-94.227116 42.733221)', 46, 'HUMBOLDT', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-32376200001', '2020-12-02', 3990, 'CORK AND BOTTLE / OSKALOOSA', '309 A AVE WEST', 'OSKALOOSA', '52577.0', 'POINT(-92.648153 41.296228)', 62, 'MAHASKA', 1031100.0, 'AMERICAN VODKAS', 297.0, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-17617800019', '2019-02-18', 2601, 'HY-VEE FOOD STORE / FAIRFIELD', '1300 WEST BURLINGTON AVE', 'FAIRFIELD', '52556.0', 'POINT(-91.978702 41.006456)', 51, 'JEFFERSON', 1031100.0, 'AMERICAN VODKAS', 297.0, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23917300003', '2019-12-13', 5737, 'SUPER STOP & SHOP / BALDWIN', '5358 HWY 64', 'BALDWIN', '52207', 'POINT(-90.834314 42.073361)', 49, 'JACKSON', 1031100.0, 'AMERICAN VODKAS', 297.0, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31227400010', '2020-10-21', 5075, 'PRONTO MARKET  / NEW SHARON', '202, S MAIN ST', 'NEW SHARON', '50207.0', 'POINT(-92.651525 41.468516)', 62, 'MAHASKA', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29384600010', '2020-08-11', 5446, 'PUMP N PAK', '1004 MAIN ST.', 'ROCK VALLEY', '51247.0', 'POINT(-96.294824 43.200164)', 84, 'SIOUX', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-17363400002', '2019-02-05', 4777, 'CASEY''S GENERAL STORE #1365 / PAULLINA', '319 E GRAND AVE', 'PAULLINA', '51046.0', 'POINT(-95.68472 42.982805)', 71, 'O''BRIEN', 1031100.0, 'AMERICAN VODKAS', 297.0, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-14527200013', '2018-09-19', 4774, 'CASEY''S GENERAL STORE #3034 / ESTHERVILLE', '1615, CENTRAL AVE', 'ESTHERVILLE', '51334', 'POINT(-94.822033 43.402229)', 32, 'EMMET', 1031100.0, 'AMERICAN VODKAS', 297, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK PET VODKA', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-22139900035', '2019-09-25', 5633, 'HOME TOWN WINE & SPIRITS', '1202 A AVE E', 'OSKALOOSA', '52577', 'POINT(-92.631487 41.296286)', 62, 'MAHASKA', 1031100.0, 'AMERICAN VODKAS', 297.0, 'LAIRD & COMPANY', 35926, 'FIVE O''CLOCK VODKA PET', 12, 750, 3.37, 5.06, 24, 121.44, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-41999200005', '2021-11-15', 5597, 'LIQUOR TOBACCO & GAS', '1401 CENTRAL AVE', 'DUBUQUE', '52001.0', 'POINT(-90.66784 42.50649)', 31, 'DUBUQUE', 1031100.0, 'AMERICAN VODKAS', 421, 'SAZERAC COMPANY  INC', 35944, 'FLEISCHMANNS 80PRF VODKA', 24, 375, 1.74, 2.61, 48, 125.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29857300001', '2020-08-31', 3952, 'LOT-A-SPIRITS', '3780 STATE ST', 'BETTENDORF', '52722.0', 'POINT(-90.48065 41.529655)', 82, 'SCOTT', 1031100.0, 'AMERICAN VODKAS', 259.0, 'HEAVEN HILL BRANDS', 36122, 'DEEP EDDY 80PRF', 12, 750, 8.5, 12.75, 24, 306.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-47125500011', '2022-05-05', 4453, 'SID''S GAS AND GROCERIES', '1116, HWY 69 SOUTH', 'FOREST CITY', '50436.0', 'POINT(-93.637202 43.248981)', 95, 'WINNEBAGO', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31888700002', '2020-11-12', 5428, 'CASEY''S GENERAL STORE # 2789/ CEDAR RAPIDS', '888 VERNON VALLEY DRIVE SE', 'CEDAR RAPIDS', '52403.0', 'POINT(-91.553516 41.977177)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-58811600013', '2023-05-25', 4505, 'CASEY''S GENERAL STORE #2816 / JOHNSTON', '6417 NORTHGLEN DR', 'JOHNSTON', '50131.0', 'POINT(-93.70535596 41.688044999)', NULL, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 2.0, 3.0, 48, 144.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-20235600082', '2019-06-26', 2512, 'HY-VEE WINE AND SPIRITS / IOWA CITY', '1720 WATERFRONT DR', 'IOWA CITY', '52240', 'POINT(-91.530463 41.642764)', 52, 'JOHNSON', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26312500002', '2020-04-03', 4817, 'CASEY''S GENERAL STORE #3217 / KNOXVILLE', '1201, E MAIN ST', 'KNOXVILLE', '50138.0', 'POINT(-93.086255 41.318981)', 63, 'MARION', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-22997000004', '2019-11-04', 5339, 'PRIME STAR', '395 WESTERN AVENUE', 'MARENGO', '52301', 'POINT(-92.074374 41.792953)', 48, 'IOWA', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-58979200007', '2023-06-01', 5073, 'WILLIAMS BOULEVARD SERVICE, INC.', '2601, WILLIAMS BLVD SW', 'CEDAR RAPIDS', '52404.0', 'POINT(-91.706605401 41.964278287)', NULL, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 2.0, 3.0, 48, 144.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53276400001', '2022-11-22', 5582, 'CASEY''S GENERAL STORE #1398 / ROLAND', '201 E MAPLE', 'ROLAND', '50236.0', 'POINT(-93.50007 42.1664)', NULL, 'STORY', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31185200008', '2020-10-20', 5988, 'CASEY''S GENERAL STORE #1527 / GRINNELL', '312 WEST ST', 'GRINNELL', '50112.0', 'POINT(-92.727347 41.73523)', 79, 'POWESHIEK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25677300001', '2020-03-06', 4823, 'CASEY''S GENERAL STORE #3223 / CRESTON', '903 N SUMNER AVE', 'CRESTON', '50801.0', 'POINT(-94.372568 41.066824)', 88, 'UNION', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-17945500004', '2019-03-06', 4817, 'CASEY''S GENERAL STORE #3217 / KNOXVILLE', '1201, E MAIN ST', 'KNOXVILLE', '50138', 'POINT(-93.086255 41.318981)', 63, 'MARION', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27555300035', '2020-05-28', 5870, 'KEYSTONE LIQUOR', '517 2ND ST', 'CORALVILLE', '52241.0', 'POINT(-91.574095 41.671543)', 52, 'JOHNSON', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-59312000004', '2023-06-12', 6031, 'CASEY''S GENERAL STORE #2846 / MAQUOKETA', '104 WESTGATE DR', 'MAQUOKETA', '52060.0', 'POINT(-90.681439969 42.068018002)', NULL, 'JACKSON', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 2.0, 3.0, 48, 144.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-59439500004', '2023-06-15', 5073, 'WILLIAMS BOULEVARD SERVICE, INC.', '2601, WILLIAMS BLVD SW', 'CEDAR RAPIDS', '52404.0', 'POINT(-91.706605401 41.964278287)', NULL, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 2.0, 3.0, 48, 144.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-52141800012', '2022-10-17', 2689, 'HY-VEE C-STORE - DOUGLAS', '8607 DOUGLAS AVE', 'URBANDALE', '50322', 'POINT(-93.736831 41.629333)', NULL, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-20913100027', '2019-07-29', 4566, 'KUM & GO #508 / CEDAR RAPIDS', '30 FOUR OAKS DR SW', 'CEDAR RAPIDS', '52404', 'POINT(-91.658073 41.923446)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23995000020', '2019-12-17', 4588, 'SAM''S MINI MART / SIOUX CITY', '923 W 7TH ST', 'SIOUX CITY', '51103', 'POINT(-96.419074 42.503495)', 97, 'WOODBURY', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-46483600023', '2022-04-14', 4517, 'CASEY''S GENERAL STORE #2767 / CEDAR RAPIDS', '3434 1ST AVE NE', 'CEDAR RAPIDS', '52402', 'POINT(-91.635028 42.013063)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-22040400019', '2019-09-20', 4605, 'KUM & GO #509 / MARION', '1203 BLAIRS FERRY RD', 'MARION', '52302', 'POINT(-91.624929 42.032437)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-55099000002', '2023-01-19', 5073, 'WILLIAMS BOULEVARD SERVICE, INC.', '2601, WILLIAMS BLVD SW', 'CEDAR RAPIDS', '52404', 'POINT(-91.7069 41.96458)', NULL, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 2.0, 3.0, 48, 144.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23768600002', '2019-12-09', 5646, 'IOWA SMOKE AND LIQUOR', '70 KIRKWOOD COURT SW', 'CEDAR RAPIDS', '52404', 'POINT(-91.655473 41.921351)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-56298700015', '2023-03-02', 5035, 'CASEY''S GENERAL STORE #3205 / COUNCI', '19900 VIRGINIA HILLS RD', 'COUNCIL BLUFFS', '51503.0', 'POINT(-95.80528 41.23195)', NULL, 'POTTAWATTAMIE', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 2.0, 3.0, 48, 144.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-55375100003', '2023-01-27', 6053, 'CASEY''S GENERAL STORE #2307 / MELCHER-DALLAS', '101B SW A STREET', 'MELCHER-DALLAS', '50163', NULL, NULL, 'MARION', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 2.0, 3.0, 48, 144.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-37220800003', '2021-06-05', 5572, 'CASEY''S GENERAL STORE #2790 / CEDAR RAPIDS', '588 BOYSON RD NE #110', 'CEDAR RAPIDS', '52402.0', 'POINT(-91.641223 42.046733)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-48410500005', '2022-06-16', 5539, 'CASEY''S GENERAL STORE #1901 / DES MOINES', '2541 NW 66TH AVE', 'DES MOINES', '50313', 'POINT(-93.652641 41.680392)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-35826900002', '2021-04-15', 5783, 'CASEY''S GENERAL STORE #2319 / FT MADISON', '1428 38TH ST', 'FORT MADISON', '52627.0', 'POINT(-91.361802 40.624094)', 56, 'LEE', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29296100001', '2020-08-07', 5935, 'CASEY''S GENERAL STORE #2364 / URBANDALE', '3935 NW URBANDALE DR', 'URBANDALE', '50322.0', 'POINT(-93.756964 41.632801)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23654100012', '2019-12-03', 4558, 'KUM & GO #226 / SIOUX CITY', '1373 PIERCE ST', 'SIOUX CITY', '51105', 'POINT(-96.405013 42.504732)', 97, 'WOODBURY', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27720500019', '2020-06-04', 4077, 'XO FOOD AND LIQUOR', '428 FRANKLIN ST', 'WATERLOO', '50703.0', 'POINT(-92.334641 42.501602)', 7, 'BLACK HAWK', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36304, 'HAWKEYE VODKA', 24, 375, 1.86, 2.79, 48, 133.92, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-38794400036', '2021-07-30', 5126, 'PRICE CHOPPER  /  MERLE HAY #1315', '4343 MERLE HAY RD', 'DES MOINES', '50310.0', 'POINT(-93.697647 41.637408)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-22734600019', '2019-10-22', 4819, 'SUPER STOP 2 / ALTOONA', '2635 ADVENTURELAND DR', 'ALTOONA', '50009', 'POINT(-93.494642 41.65854)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-56259600010', '2023-02-28', 5519, 'CASEY''S GENERAL STORE #3648 / AKRON', '80 SOUTH ST', 'AKRON', '51001.0', 'POINT(-96.56297 42.82309)', NULL, 'PLYMOUTH', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-37042500001', '2021-05-28', 5513, 'RICHMOND & FERRY BP', '720 RICHMOND AVE', 'OTTUMWA', '52501.0', 'POINT(-92.432517 41.007272)', 90, 'WAPELLO', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-45249300018', '2022-07-26', 5582, 'CASEY''S GENERAL STORE #1398 / ROLAND', '201 E MAPLE', 'ROLAND', '50236', 'POINT(-93.500045 42.166382)', NULL, 'STORY', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.35, 5.03, 24, 120.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-32793400073', '2020-12-16', 2647, 'HY-VEE #7 / CEDAR RAPIDS', '5050 EDGEWOOD RD', 'CEDAR RAPIDS', '52411.0', 'POINT(-91.701581 42.030129)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31641200006', '2020-11-03', 4910, 'PRIME MART #3 / WATERLOO', '1008 LAPORTE RD', 'WATERLOO', '50702.0', 'POINT(-92.322988 42.47658)', 7, 'BLACK HAWK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26438900011', '2020-04-10', 2696, 'HY-VEE C-STORE / SE ARMY POST', '1113 SE ARMY POST RD', 'DES MOINES', '50315.0', 'POINT(-93.600993 41.526276)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-52892900062', '2022-11-09', 2590, 'HY-VEE FOOD STORE #5 / CEDAR RAPIDS', '3235 OAKLAND ROAD NE', 'CEDAR RAPIDS', '52402.0', 'POINT(-91.65818 42.01089)', NULL, 'LINN', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.35, 5.03, 24, 120.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19941500012', '2019-06-11', 5096, 'WALGREENS #11710 / NORTH LIBERTY', '625 PACHA PARKWAY', 'NORTH LIBERTY', '52317', 'POINT(-91.606273 41.752793)', 52, 'JOHNSON', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-52923000052', '2022-11-10', 2626, 'HY-VEE DRUGSTORE / UNIVERSITY / DSM', '4100 UNIVERSITY AVE', 'DES MOINES', '50311.0', 'POINT(-93.67321 41.59983)', NULL, 'POLK', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.35, 5.03, 24, 120.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-61685800017', '2023-08-29', 2709, 'HY-VEE FAST AND FRESH - DUBUQUE', '2435 NW ARTERIAL', 'DUBUQUE', '52002', 'POINT(-90.742075998 42.517432013)', NULL, 'DUBUQUE', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29980400012', '2020-09-04', 5716, 'BIG 10 MART #69', '2480 EAST 53RD', 'BETTENDORF', '52722.0', 'POINT(-90.498167 41.575178)', 82, 'SCOTT', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-47508600032', '2022-05-17', 4728, 'WALGREENS #05077 / IOWA CITY', '2214 MUSCATINE AVE', 'IOWA CITY', '52240.0', 'POINT(-91.502717 41.649538)', 52, 'JOHNSON', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-40648400016', '2021-10-04', 4715, 'WALGREENS #06678 / WEST DES MOINES', '1999 GRAND AVE', 'WEST DES MOINES', '50265.0', 'POINT(-93.731469 41.571398)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-21165800063', '2019-08-12', 2614, 'HY-VEE #3 FOOD & DRUGSTORE / DAVENPORT', '1823 E KIMBERLY RD', 'DAVENPORT', '52807', 'POINT(-90.548919 41.556781)', 82, 'SCOTT', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36305, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31019600006', '2020-10-14', 4501, 'KUM & GO #134 / FAIRFIELD', '1601 W BURLINGTON AVE', 'FAIRFIELD', '52556.0', 'POINT(-91.981752 41.006447)', 51, 'JEFFERSON', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29751300015', '2020-08-26', 4767, 'CASEY''S GENERAL STORE #3075 / ANKENY', '6981 NE 14TH ST', 'ANKENY', '50023.0', 'POINT(-93.600659 41.687793)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-41315600003', '2021-10-25', 4982, 'KIMMES COUNTRY STORE ALTA 05', '101 E  HWY 7', 'ALTA', '51002.0', 'POINT(-95.303734 42.675619)', 11, 'BUENA VISTA', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-20726300073', '2019-07-19', 4180, 'SMOKIN'' JOE''S #10 TOBACCO AND LIQUOR OUTLET', '480 7TH AVE', 'MARION', '52302', 'POINT(-91.605094 42.033366)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-51986100009', '2022-10-11', 4524, 'CASEY''S GENERAL STORE #1139 / NORA SPRINGS', '14 E CONGRESS', 'NORA SPRINGS', '50458', 'POINT(-93.005225 43.142731)', NULL, 'FLOYD', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.35, 5.03, 24, 120.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18316800002', '2019-03-25', 4736, 'WALGREENS #03876 / MARION', '1225 7TH AVE', 'MARION', '52302', 'POINT(-91.596312 42.033295)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-22127900022', '2019-09-25', 4726, 'WALGREENS #07454 / ANKENY', '901 N ANKENY BLVD', 'ANKENY', '50021', NULL, 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31092700012', '2020-10-16', 4736, 'WALGREENS #03876 / MARION', '1225 7TH AVE', 'MARION', '52302.0', 'POINT(-91.596312 42.033295)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-40587500037', '2021-09-30', 5126, 'PRICE CHOPPER  /  MERLE HAY #1315', '4343 MERLE HAY RD', 'DES MOINES', '50310.0', 'POINT(-93.697647 41.637408)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-46450500009', '2022-04-13', 4591, 'CASEY''S GENERAL STORE #3052 / CLARION', '222, CENTRAL AVE', 'CLARION', '50525.0', 'POINT(-94.194823 42.504085)', 99, 'WRIGHT', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-39572700002', '2021-08-26', 4491, 'CASEY''S GENERAL STORE #2772 / CEDAR RAPIDS', '3349 MT VERNON RD SE', 'CEDAR RAPIDS', '52403.0', 'POINT(-91.619027 41.976807)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53983200009', '2022-12-14', 5877, 'CASEY''S GENERAL STORE #1659 / ANKENY', '302 S ANKENY BLVD', 'ANKENY', '50023.0', 'POINT(-93.60078 41.72912)', NULL, 'POLK', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.5, 5.25, 24, 120.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18800300018', '2019-04-16', 4604, 'PIT STOP LIQUORS / NEWTON', '1324, 1ST AVE E', 'NEWTON', '50208', 'POINT(-93.035654 41.699173)', 50, 'JASPER', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-56464000117', '2023-03-08', 2502, 'HY-VEE WINE AND SPIRITS (1022) / ANKENY', '410 NORTH ANKENY BLVD', 'ANKENY', '50021.0', 'POINT(-93.60044 41.73464)', NULL, 'POLK', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-17579700034', '2019-02-15', 4369, 'KUM & GO #28 / NORWALK', '2992 SUNSET DR', 'NORWALK', '50211.0', 'POINT(-93.674051 41.494857)', 91, 'WARREN', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36305, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29313400010', '2020-08-07', 5583, 'CASEY''S GENERAL STORE #2498 / WAPELLO', '710 HWY 61 N', 'WAPELLO', '52653.0', 'POINT(-91.195863 41.185676)', 58, 'LOUISA', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-48407800022', '2022-06-16', 6116, 'TOBACCO OUTLET PLUS #561 / CEDAR FALLS', '4116 UNIVERSITY AVE  STE 104-105', 'CEDAR FALLS', '50613', 'POINT(-92.407111 42.505909)', 7, 'BLACK HAWK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.35, 5.03, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27665900005', '2020-06-02', 5780, 'CASEY''S GENERAL STORE #2630 / CEDAR FALLS', '5226 UNIVERSITY AVE', 'CEDAR FALLS', '50613.0', 'POINT(-92.420894 42.509791)', 7, 'BLACK HAWK', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-15760100004', '2018-11-16', 4938, 'PRONTO MARKET', '201 S MAIN ST', 'HAZLETON', '50641.0', 'POINT(-91.905522 42.615596)', 10, 'BUCHANAN', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36305, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-37600400009', '2021-06-17', 5280, 'YESWAY STORE # 10011/ MASON CITY', '1920 FEDERAL AVE S', 'MASON CITY', '50401.0', 'POINT(-93.201072 43.133204)', 17, 'CERRO GORDO', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-56384900001', '2023-03-06', 5725, 'EXPRESS LANE GAS & FOOD MART #79', '17948 GREAT RIVER RD', 'PLEASANT VALLEY', '52767.0', 'POINT(-90.42779 41.56774)', NULL, 'SCOTT', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-24163000002', '2019-12-26', 5302, 'YESWAY STORE # 10034/ BELMOND', '112 RIVER AVE S', 'BELMOND', '50421.0', 'POINT(-93.616821 42.84535)', 99, 'WRIGHT', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-35481200090', '2021-03-31', 2521, 'HY-VEE FOOD AND DRUG / GRAND / WDM', '1990 GRAND AVENUE', 'WEST DES MOINES', '50265.0', 'POINT(-93.73162 41.571127)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53983700003', '2022-12-14', 5845, 'CASEY''S GENERAL STORE #3827- ANKENY', '3605 NW IRVINEDALE DRIVE', 'ANKENY', '50023.0', 'POINT(-93.63896 41.7601)', NULL, 'POLK', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.5, 5.25, 24, 120.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-35994800017', '2021-04-21', 2521, 'HY-VEE FOOD AND DRUG / GRAND / WDM', '1990 GRAND AVENUE', 'WEST DES MOINES', '50265.0', 'POINT(-93.73162 41.571127)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-58048000004', '2023-05-02', 5421, 'YESWAY # 1009/ HARLAN', '618 DURANT STREET', 'HARLAN', '51537.0', 'POINT(-95.318509971 41.657070011)', NULL, 'SHELBY', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-58327900002', '2023-05-11', 2689, 'HY-VEE C-STORE - DOUGLAS', '8607 DOUGLAS AVE', 'URBANDALE', '50322.0', 'POINT(-93.737139382 41.6297310510001)', NULL, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-55072800004', '2023-01-18', 5246, 'CASEY''S GENERAL STORE #3476 / FOREST', '1132 HWY  69 SOUTH', 'FOREST CITY', '50436', 'POINT(-93.63441 43.25574)', NULL, 'HANCOCK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29408900009', '2020-08-11', 4604, 'PIT STOP LIQUORS / NEWTON', '1324, 1ST AVE E', 'NEWTON', '50208.0', 'POINT(-93.035654 41.699173)', 50, 'JASPER', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23828400051', '2019-12-11', 2521, 'HY-VEE FOOD AND DRUG / GRAND / WDM', '1990 GRAND AVENUE', 'WEST DES MOINES', '50265', 'POINT(-93.73162 41.571127)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36305, 'HAWKEYE VODKA PET', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-45713700030', '2022-03-18', 5041, 'CASEY''S GENERAL STORE #3309 / MONTEZ', '106 N FRONT ST', 'MONTEZUMA', '50171.0', 'POINT(-92.52723 41.58587)', 79, 'POWESHIEK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-13605000007', '2018-08-02', 4136, 'FAREWAY STORES #983 / GRIMES', '351 GATEWAY DR', 'GRIMES', '50111.0', NULL, 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-24252800018', '2019-12-30', 2568, 'HY-VEE FOOD STORE #4 / CEDAR RAPIDS', '1556 FIRST AVENUE NE', 'CEDAR RAPIDS', '52402.0', 'POINT(-91.650755 41.988967)', 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-32879600037', '2020-12-21', 4228, 'FAREWAY STORES #462 / VINTON', '501 A AVE', 'VINTON', '52349.0', 'POINT(-92.025603 42.166166)', 6, 'BENTON', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-16500100045', '2018-12-21', 2553, 'HY-VEE FOOD STORE / CRESTON', '600 SHELDON', 'CRESTON', '50801.0', 'POINT(-94.372552 41.051462)', 88, 'UNION', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-58975200029', '2023-06-01', 3622, 'WAL-MART 1415 / SPIRIT LAKE', '2600 HWY 71', 'SPIRIT LAKE', '51360.0', 'POINT(-95.126499925 43.415723503)', NULL, 'DICKINSON', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19773700011', '2019-06-04', 4131, 'FAREWAY STORES #933 / URBANDALE', '8450 MEREDITH DR', 'URBANDALE', '50322', 'POINT(-93.734312 41.643829)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-21235700004', '2019-08-14', 5301, 'YESWAY STORE # 10012/ OTTUMWA', '2508 COURT ST N', 'OTTUMWA', '52501', 'POINT(-92.409169 41.051858)', 90, 'WAPELLO', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29727700018', '2020-08-25', 5389, 'CASEY''S GENERAL STORE # 2511/ CRESCO', '601 2ND AVE. S.W.', 'CRESCO', '52136.0', 'POINT(-92.125702 43.371147)', 45, 'HOWARD', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-17420300004', '2019-02-07', 4373, 'KUM & GO #74 / WEST DES MOINES', '141 S JORDAN CREEK PKWY', 'WEST DES MOINES', '50266.0', 'POINT(-93.809458 41.567246)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18116300029', '2019-03-13', 4588, 'SAM''S MINI MART / SIOUX CITY', '923 W 7TH ST', 'SIOUX CITY', '51103', 'POINT(-96.419074 42.503495)', 97, 'WOODBURY', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-44535900029', '2022-02-08', 5186, 'CASEY''S GENERAL STORE #3452 / WEST U', '102, E  BRADFORD ST', 'WEST UNION', '52175.0', 'POINT(-91.806405 42.964219)', 33, 'FAYETTE', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26099300019', '2020-03-24', 4157, 'FAREWAY STORES #993 / NORTH LIBERTY', '615 WESTWOOD DR   P.O BOX 96', 'NORTH LIBERTY', '52317.0', 'POINT(-91.608385 41.741097)', 52, 'JOHNSON', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25773900019', '2020-03-10', 5605, 'CASEY''S GENERAL STORE #1416 / NEW HAMPTON', '615 N LINN AVE', 'NEW HAMPTON', '50659.0', 'POINT(-92.317835 43.065235)', 19, 'CHICKASAW', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-54702200004', '2023-01-06', 5858, 'TAYLOR QUIK PIK - SHELBY', '12 EAST STREET', 'SHELBY', '51570.0', 'POINT(-95.45117 41.501)', NULL, 'POTTAWATTAMIE', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-15549700016', '2018-11-07', 4805, 'LIQUOR TOBACCO & GROCERY / FORT DODGE', '902 1ST AVE N', 'FORT DODGE', '50501.0', 'POINT(-94.186138 42.506332)', 94, 'WEBSTER', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-55893100015', '2023-02-15', 5761, 'CASEY''S GENERAL STORE #1315 / ARNOLDS PARK', '357 HWY 71 S', 'ARNOLDS PARK', '51331.0', 'POINT(-95.13854 43.36305)', NULL, 'DICKINSON', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-18685700024', '2019-04-10', 3592, 'WAL-MART 0886 / FORT DODGE', '3036 1ST AVE SOUTH', 'FORT DODGE', '50501', 'POINT(-94.153456 42.505334)', 42, 'HARDIN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19148500031', '2019-05-03', 3592, 'WAL-MART 0886 / FORT DODGE', '3036 1ST AVE SOUTH', 'FORT DODGE', '50501', 'POINT(-94.153456 42.505334)', 42, 'HARDIN', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-22215800010', '2019-09-30', 4968, 'CASEY''S GENERAL STORE #3042 / BROOKLYN', '106, W 2ND ST', 'BROOKLYN', '52211', 'POINT(-92.445853 41.7301)', 79, 'POWESHIEK', 1031100.0, 'AMERICAN VODKAS', 434.0, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-55066700036', '2023-01-18', 10089, 'CASEY''S #4306 / FAIRFIELD', '1601 WEST BURLINGTON AVENUE', 'FAIRFIELD', '52556', 'POINT(-91.98309 41.00646)', NULL, 'JEFFERSON', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.5, 5.25, 24, 126.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-54022200022', '2022-12-15', 5489, 'CASEY''S GENERAL STORE #1550 / WINFIELD', '201 N LOCUST', 'WINFIELD', '52659.0', 'POINT(-91.43792 41.12993)', NULL, 'HENRY', 1031100, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.5, 5.25, 24, 120.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-14277600002', '2018-09-06', 4405, 'KUM & GO #92 / ANKENY', '1025 E  1ST ST', 'ANKENY', '50021', 'POINT(-93.58166 41.731869)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.34, 5.01, 24, 120.24, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-50083200070', '2022-08-05', 4678, 'FAREWAY STORES #124 / ADEL', '804 NILE KINNICK DR', 'ADEL', '50003', 'POINT(-94.016796 41.61025)', NULL, 'DALLAS', 1031100.0, 'AMERICAN VODKAS', 434, 'LUXCO INC', 36306, 'HAWKEYE VODKA', 12, 750, 3.35, 5.03, 24, 120.72, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-14484200130', '2018-09-17', 2613, 'HY-VEE FOOD STORE #1 / COUNCIL BLUFFS', '2323 W BROADWAY', 'COUNCIL BLUFFS', '51501', 'POINT(-95.879662 41.261925)', 78, 'POTTAWATTAMIE', 1032200.0, 'IMPORTED FLAVORED VODKA', 65, 'JIM BEAM BRANDS', 36468, 'EFFEN BLOOD ORANGE', 6, 750, 12.5, 18.75, 24, 450.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53551600062', '2022-12-01', 2201, 'HAPPY''S WINE & SPIRITS WHOLESALE', '5925 UNIVERSITY AVE', 'CEDAR FALLS', '50613.0', 'POINT(-92.42851 42.51302)', NULL, 'BLACK HAWK', 1031200, 'AMERICAN FLAVORED VODKA', 259, 'HEAVEN HILL BRANDS', 36606, 'DEEP EDDY ORANGE', 12, 750, 9.0, 13.5, 24, 306.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-61514700086', '2023-08-23', 2501, 'HY-VEE  #2 (1018) / AMES', '640 LINCOLNWAY', 'AMES', '50010', 'POINT(-93.619668015 42.020044011)', NULL, 'STORY', 1031200.0, 'AMERICAN FLAVORED VODKA', 205, 'E & J GALLO WINERY', 36618, 'NEW AMSTERDAM RASPBERRY', 12, 750, 8.0, 12.0, 24, 288.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-45422400058', '2022-08-02', 2619, 'HY-VEE WINE AND SPIRITS / WDM', '1725  74TH ST', 'WEST DES MOINES', '50266.0', 'POINT(-93.808855 41.598515)', NULL, 'POLK', 1031200.0, 'AMERICAN FLAVORED VODKA', 205, 'E & J GALLO WINERY', 36618, 'NEW AMSTERDAM RASPBERRY', 12, 750, 7.5, 11.25, 24, 270.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19725100049', '2019-05-31', 3830, 'WAL-MART 1435 / CRESTON', '806 LAUREL ST', 'CRESTON', '50801', 'POINT(-94.372786 41.047714)', 88, 'UNION', 1031100.0, 'AMERICAN VODKAS', 55, 'SAZERAC NORTH AMERICA', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-36949800014', '2021-05-25', 3888, 'WAL-MART 0647 / GRINNELL', '415 INDUSTRIAL AVE', 'GRINNELL', '50112.0', 'POINT(-92.730259 41.720919)', 79, 'POWESHIEK', 1031100.0, 'AMERICAN VODKAS', 55, 'SAZERAC NORTH AMERICA', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-28537100020', '2020-07-07', 3888, 'WAL-MART 0647 / GRINNELL', '415 INDUSTRIAL AVE', 'GRINNELL', '50112', 'POINT(-92.730259 41.720919)', 79, 'POWESHIEK', 1031100.0, 'AMERICAN VODKAS', 55, 'SAZERAC NORTH AMERICA', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-27267300070', '2020-05-15', 3562, 'WAL-MART 0797 / W BURLINGTON', '324 WEST AGENCY RD', 'WEST BURLINGTON', '52655.0', 'POINT(-91.158407 40.813125)', 29, 'DES MOINES', 1031100.0, 'AMERICAN VODKAS', 55.0, 'SAZERAC NORTH AMERICA', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-28728600020', '2020-07-15', 3789, 'WAL-MART 1393 / OSKALOOSA', '2203 A AVENUE WEST', 'OSKALOOSA', '52577', 'POINT(-92.669924 41.298516)', 62, 'MAHASKA', 1031100.0, 'AMERICAN VODKAS', 55, 'SAZERAC NORTH AMERICA', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23000600036', '2019-11-04', 4001, 'WAL-MART 1787 / CARROLL', '2014 KITTY HAWK AVE', 'CARROLL', '51401', 'POINT(-94.893501 42.081312)', 14, 'CARROLL', 1031100.0, 'AMERICAN VODKAS', 55.0, 'SAZERAC NORTH AMERICA', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-24956000021', '2020-01-31', 4027, 'WAL-MART 1621 / CENTERVILLE', '23148 HWY 5', 'CENTERVILLE', '52544.0', 'POINT(-92.867849 40.70856)', 4, 'APPANOOSE', 1031100.0, 'AMERICAN VODKAS', 55, 'SAZERAC NORTH AMERICA', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-57204700029', '2023-04-04', 3651, 'WAL-MART 1491 / INDIANOLA', '1500 NORTH JEFFERSON', 'INDIANOLA', '50125.0', 'POINT(-93.555810989 41.373346989)', NULL, 'WARREN', 1031100.0, 'AMERICAN VODKAS', 421, 'SAZERAC COMPANY  INC', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53475000048', '2022-11-29', 3731, 'WAL-MART 1241 / DAVENPORT', '5811 ELMORE AVE', 'DAVENPORT', '52807.0', 'POINT(-90.52905 41.58027)', NULL, 'SCOTT', 1031100, 'AMERICAN VODKAS', 421, 'SAZERAC COMPANY  INC', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-50084300030', '2022-08-05', 3632, 'WAL-MART 2004 / DUBUQUE', '4200 DODGE ST', 'DUBUQUE', '52003', 'POINT(-90.73647 42.489179)', NULL, 'DUBUQUE', 1031100.0, 'AMERICAN VODKAS', 421, 'SAZERAC COMPANY  INC', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-16651600051', '2018-12-31', 3868, 'WAL-MART 3630 / MARION', '5491 BUSINESS HWY 151', 'MARION', '52302.0', NULL, 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 55.0, 'SAZERAC NORTH AMERICA', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-17958200036', '2019-03-06', 4004, 'WAL-MART 4256 / AMES', '534 S DUFF AVE', 'AMES', '50010', 'POINT(-93.610343 42.017115)', 85, 'STORY', 1031100.0, 'AMERICAN VODKAS', 55, 'SAZERAC NORTH AMERICA', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-26091200035', '2020-03-24', 3859, 'WAL-MART 0750 / INDEPENDENCE', '302 ENTERPRISE DR SW', 'INDEPENDENCE', '50644.0', 'POINT(-91.892924 42.450709)', 10, 'BUCHANAN', 1031100.0, 'AMERICAN VODKAS', 55, 'SAZERAC NORTH AMERICA', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23851300043', '2019-12-11', 3811, 'WAL-MART 1431 / KEOKUK', '300 NORTH PARK DR', 'KEOKUK', '52632', 'POINT(-91.407263 40.418589)', 56, 'LEE', 1031100.0, 'AMERICAN VODKAS', 55.0, 'SAZERAC NORTH AMERICA', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19277400054', '2019-05-10', 3868, 'WAL-MART 3630 / MARION', '5491 BUSINESS HWY 151', 'MARION', '52302', NULL, 57, 'LINN', 1031100.0, 'AMERICAN VODKAS', 55, 'SAZERAC NORTH AMERICA', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-43188900020', '2021-12-22', 3949, 'WAL-MART 0751 / PELLA', '1650 WASHINGTON ST', 'PELLA', '50219.0', 'POINT(-92.934358 41.410511)', 63, 'MARION', 1031100.0, 'AMERICAN VODKAS', 421, 'SAZERAC COMPANY  INC', 36648, 'CALIBER VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-23390500005', '2019-11-21', 2536, 'HY-VEE / PLEASANT HILL', '4815 MAPLE DRIVE', 'PLEASANT HILL', '50317', 'POINT(-93.519187 41.598109)', 77, 'POLK', 1032200.0, 'IMPORTED FLAVORED VODKA', 370.0, 'PERNOD RICARD USA', 36769, 'ABSOLUT GRAPEFRUIT', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29538600043', '2020-08-18', 2663, 'HY-VEE FOOD STORE / URBANDALE', '8701 DOUGLAS', 'URBANDALE', '50322.0', 'POINT(-93.739105 41.629364)', 77, 'POLK', 1032200.0, 'IMPORTED FLAVORED VODKA', 370, 'PERNOD RICARD USA', 36769, 'ABSOLUT GRAPEFRUIT', 12, 750, 9.99, 14.99, 24, 359.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31883100002', '2020-11-12', 2548, 'HY-VEE FOOD STORE / ALTOONA', '100 8TH STREET SW', 'ALTOONA', '50009.0', 'POINT(-93.465301 41.644041)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 626, 'JDSO INC / RED BOOT DISTILLERY', 36873, 'BLUE OX VODKA', 12, 750, 3.3, 4.95, 24, 118.8, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-48829000021', '2022-06-30', 4382, 'KUM & GO #8 / 8TH ST / WDM', '1293 8TH ST.', 'WEST DES MOINES', '50265', 'POINT(-93.71325 41.590709)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 777, 'BLUE OX SPIRITS, INC.', 36873, 'BLUE OX VODKA', 12, 750, 3.66, 5.49, 24, 122.88, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-19885800026', '2019-06-10', 2528, 'HY-VEE FOOD STORE #3 / DES MOINES', '3221 SE 14TH ST', 'DES MOINES', '50315', NULL, 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 229, 'DEHNER DISTILLERY', 36873, 'BLUE OX VODKA', 12, 750, 3.2, 4.8, 24, 115.2, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-59026500011', '2023-06-03', 5610, 'CASEY''S GENERAL STORE #2690 / ANAMOSA', '500 E MAIN ST', 'ANAMOSA', '52205.0', 'POINT(-91.280185967 42.10851898)', NULL, 'JONES', 1031100.0, 'AMERICAN VODKAS', 777, 'BLUE OX SPIRITS, INC.', 36873, 'BLUE OX VODKA', 12, 750, 3.66, 5.49, 24, 131.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-43775000099', '2022-01-13', 2548, 'HY-VEE FOOD STORE / ALTOONA', '100 8TH STREET SW', 'ALTOONA', '50009.0', 'POINT(-93.465301 41.644041)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 626, 'JDSO INC / RED BOOT DISTILLERY', 36873, 'BLUE OX VODKA', 12, 750, 3.41, 5.12, 24, 122.88, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-42363900003', '2021-11-26', 5698, 'CASEY''S #3746 / GRIMES', '1650 NE BEAVER BROOKE BLVD', 'GRIMES', '50111.0', NULL, 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 626, 'JDSO INC / RED BOOT DISTILLERY', 36873, 'BLUE OX VODKA', 12, 750, 3.41, 5.12, 24, 122.88, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-56266200037', '2023-03-01', 2532, 'HY-VEE FOOD STORE #2 (1138) / DES MOINES', '2540 E EUCLID', 'DES MOINES', '50317.0', 'POINT(-93.56944 41.62835)', NULL, 'POLK', 1031100, 'AMERICAN VODKAS', 777, 'BLUE OX SPIRITS, INC.', 36873, 'BLUE OX VODKA', 12, 750, 3.66, 5.49, 24, 131.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-25213500019', '2020-02-13', 2626, 'HY-VEE DRUGSTORE / UNIVERSITY / DSM', '4100 UNIVERSITY AVE', 'DES MOINES', '50311', 'POINT(-93.673222 41.600361)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 626, 'RED BOOT DISTILLERY', 36873, 'BLUE OX VODKA', 12, 750, 3.2, 4.8, 24, 115.2, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-29601900042', '2020-08-19', 2620, 'HY-VEE / WINDSOR HEIGHTS', '7101 UNIVERSITY AVE', 'WINDSOR HEIGHTS', '50311.0', NULL, 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 626, 'JDSO INC / RED BOOT DISTILLERY', 36873, 'BLUE OX VODKA', 12, 750, 3.3, 4.95, 24, 118.8, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-38493300104', '2021-07-20', 2665, 'HY-VEE / WAUKEE', '1005 E HICKMAN RD', 'WAUKEE', '50263.0', 'POINT(-93.854477 41.615059)', 25, 'DALLAS', 1031100.0, 'AMERICAN VODKAS', 626, 'JDSO INC / RED BOOT DISTILLERY', 36873, 'BLUE OX VODKA', 12, 750, 3.38, 5.07, 24, 121.68, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-34011300050', '2021-02-03', 2611, 'HY-VEE DRUGSTORE / OTTUMWA', '1140 NORTH JEFFERSON ST', 'OTTUMWA', '52501.0', 'POINT(-92.401538 41.026754)', 90, 'WAPELLO', 1031100.0, 'AMERICAN VODKAS', 626.0, 'JDSO INC / RED BOOT DISTILLERY', 36873, 'BLUE OX VODKA', 12, 750, 3.3, 4.95, 24, 118.8, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-53895000004', '2022-12-12', 5620, 'CASEY''S GENERAL STORE #2874 / RICEVILLE', '208 W MAIN ST', 'RICEVILLE', '50466.0', 'POINT(-92.55645 43.36381)', NULL, 'HOWARD', 1031100, 'AMERICAN VODKAS', 777, 'BLUE OX SPIRITS, INC.', 36873, 'BLUE OX VODKA', 12, 750, 3.66, 5.49, 24, 131.76, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-36807300061', '2021-05-20', 2626, 'HY-VEE DRUGSTORE / UNIVERSITY / DSM', '4100 UNIVERSITY AVE', 'DES MOINES', '50311.0', 'POINT(-93.673222 41.600361)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 626, 'JDSO INC / RED BOOT DISTILLERY', 36873, 'BLUE OX VODKA', 12, 750, 3.33, 5.0, 24, 120.0, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-48678000024', '2022-06-24', 5964, 'CASEY''S GENERAL STORE #3032 / CHARITON', '335 N MAIN ST', 'CHARITON', '50049', 'POINT(-93.308367 41.017872)', 59, 'LUCAS', 1031100.0, 'AMERICAN VODKAS', 777, 'BLUE OX SPIRITS, INC.', 36873, 'BLUE OX VODKA', 12, 750, 3.66, 5.49, 24, 122.88, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-15986000068', '2018-11-29', 2521, 'HY-VEE FOOD AND DRUG / GRAND / WDM', '1990 GRAND AVENUE', 'WEST DES MOINES', '50265.0', 'POINT(-93.73162 41.571127)', 77, 'POLK', 1031100.0, 'AMERICAN VODKAS', 566.0, 'FOUNDRY DISTILLING COMPANY, LLC', 36878, 'FOUNDRY VODKA', 6, 750, 7.93, 11.9, 24, 285.6, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-31830100003', '2020-11-10', 4588, 'SAM''S MINI MART / SIOUX CITY', '923 W 7TH ST', 'SIOUX CITY', '51103.0', 'POINT(-96.419074 42.503495)', 97, 'WOODBURY', 1031100.0, 'AMERICAN VODKAS', 300, 'MCCORMICK DISTILLING CO.', 36886, 'MCCORMICK 80PRF VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-33208600014', '2021-01-05', 5444, 'MARSHALL BEER WINE SPIRITS', '11 N 3RD AVE', 'MARSHALLTOWN', '50158.0', 'POINT(-92.908013 42.050021)', 64, 'MARSHALL', 1031100.0, 'AMERICAN VODKAS', 300.0, 'MCCORMICK DISTILLING CO.', 36886, 'MCCORMICK 80PRF VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);
INSERT INTO public.staging_liquor_sales VALUES ('INV-16530400019', '2018-12-21', 5198, 'RIVERSIDE LIQUOR', '826 E RIVER DR', 'DAVENPORT', '52803.0', 'POINT(-90.561741 41.524926)', 82, 'SCOTT', 1031100.0, 'AMERICAN VODKAS', 300.0, 'MCCORMICK DISTILLING CO.', 36886, 'MCCORMICK VODKA', 12, 750, 3.31, 4.97, 24, 119.28, 18.0, 4.75);


--
-- Data for Name: store; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (1, 2106, 'HILLSTREET NEWS AND TOBACCO', '2217 COLLEGE', 'CEDAR FALLS', '50613', 'POINT(-92.455796 42.517182)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (3, 2130, 'SYCAMORE CONVENIENCE', '617 SYCAMORE', 'WATERLOO', '50703', 'POINT(-92.335358 42.497854)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (5, 2190, 'CENTRAL CITY LIQUOR, INC.', '1460 2ND AVE', 'DES MOINES', '50314.0', 'POINT(-93.619788 41.605706)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (6, 2191, 'KEOKUK SPIRITS', '1013 MAIN', 'KEOKUK', '52632.0', 'POINT(-91.38774 40.40001)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (8, 2201, 'HAPPY''S WINE & SPIRITS WHOLESALE', '5925 UNIVERSITY AVE', 'CEDAR FALLS', '50613.0', 'POINT(-92.42851 42.51302)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (9, 2285, 'JOHN''S GROCERY', '401 EAST MARKET ST', 'IOWA CITY', '52240', 'POINT(-91.52984 41.6636)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (10, 2478, 'PRAIRIE MEADOWS', 'ONE PRAIRIE MEADOWS DRIVE', 'ALTOONA', '50009.0', NULL, 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (11, 2501, 'HY-VEE  #2 (1018) / AMES', '640 LINCOLNWAY', 'AMES', '50010', 'POINT(-93.619668015 42.020044011)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (13, 2502, 'HY-VEE WINE AND SPIRITS (1022) / ANKENY', '410 NORTH ANKENY BLVD', 'ANKENY', '50021.0', 'POINT(-93.60044 41.73464)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (14, 2505, 'HY-VEE WINE AND SPIRITS / BOONE', '1111  8TH ST', 'BOONE', '50036.0', 'POINT(-93.876107 42.063831)', 56);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (15, 2506, 'HY-VEE #1044 / BURLINGTON', '3140 AGENCY', 'BURLINGTON', '52601', 'POINT(-91.136655 40.814666)', 29);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (16, 2507, 'HY-VEE FOOD STORE #1 / BURLINGTON', '939 ANGULAR', 'BURLINGTON', '52601', 'POINT(-91.110752 40.801889)', 29);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (18, 2509, 'HY-VEE / DRUGTOWN #1 / CEDAR RAPIDS', '1520 6TH ST SW', 'CEDAR RAPIDS', '52404.0', 'POINT(-91.67706 41.962419)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (19, 2512, 'HY-VEE WINE AND SPIRITS / IOWA CITY', '1720 WATERFRONT DR', 'IOWA CITY', '52240', 'POINT(-91.530439 41.642724)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (23, 2513, 'HY-VEE FOOD STORE #2 / IOWA CITY', '812 S 1ST AVE', 'IOWA CITY', '52240.0', NULL, 45);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (24, 2515, 'HY-VEE FOOD STORE #1 / MASON CITY', '2400 4TH ST SW', 'MASON CITY', '50401', 'POINT(-93.235588 43.148451)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (26, 2517, 'HY-VEE FOOD STORE #1 (1449) / NEWTON', '1501 FIRST AVENUE EAST', 'NEWTON', '50208', 'POINT(-93.033984961 41.696758993)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (28, 2518, 'HY-VEE WINE AND SPIRITS / RED OAK', '1607 NORTH BROADWAY', 'RED OAK', '51566.0', 'POINT(-95.83539 41.279189)', 21);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (29, 2521, 'HY-VEE FOOD AND DRUG / GRAND / WDM', '1990 GRAND AVENUE', 'WEST DES MOINES', '50265', 'POINT(-93.73162 41.571127)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (31, 2524, 'HY-VEE FOOD STORE / DUBUQUE', '3500 DODGE ST', 'DUBUQUE', '52001.0', NULL, 50);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (32, 2527, 'HY-VEE FOOD STORE #5 / DES MOINES', '1107 SE ARMY POST RD', 'DES MOINES', '50315', 'POINT(-93.602372 41.526289)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (34, 2528, 'HY-VEE FOOD STORE #3 / DES MOINES', '3221 SE 14TH ST', 'DES MOINES', '50315', NULL, 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (36, 2532, 'HY-VEE FOOD STORE #2 (1138) / DES MOINES', '2540 E EUCLID', 'DES MOINES', '50317.0', 'POINT(-93.56944 41.62835)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (37, 2535, 'HY-VEE FOOD STORE #1 / WDM', '1700 VALLEY WEST DR', 'WEST DES MOINES', '50265.0', NULL, 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (39, 2536, 'HY-VEE / PLEASANT HILL', '4815 MAPLE DRIVE', 'PLEASANT HILL', '50317', 'POINT(-93.519187 41.598109)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (43, 2544, 'HY-VEE FOOD STORE / MARSHALLTOWN', '802 SOUTH CENTER', 'MARSHALLTOWN', '50158.0', 'POINT(-92.912817 42.039205)', 48);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (44, 2548, 'HY-VEE FOOD STORE / ALTOONA', '100 8TH STREET SW', 'ALTOONA', '50009.0', 'POINT(-93.465301 41.644041)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (45, 2549, 'HY-VEE FOOD STORE / INDIANOLA', '910 N JEFFERSON', 'INDIANOLA', '50125', NULL, NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (46, 2550, 'HY-VEE FOOD STORE / OSCEOLA', '510 WEST MCLANE', 'OSCEOLA', '50213', 'POINT(-93.77321 41.030569)', 19);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (47, 2552, 'HY-VEE FOOD STORE #3 / CEDAR RAPIDS', '20 WILSON AVENUE WEST', 'CEDAR RAPIDS', '52404', 'POINT(-91.658576 41.955859)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (48, 2553, 'HY-VEE FOOD STORE / CRESTON', '600 SHELDON', 'CRESTON', '50801.0', 'POINT(-94.372552 41.051462)', 5);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (49, 2555, 'HY-VEE FOOD STORE / KEOKUK', '3111 MAIN', 'KEOKUK', '52632.0', 'POINT(-91.403673 40.415303)', 58);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (50, 2558, 'HY-VEE FOOD STORE / MOUNT PLEASANT', '1700 E WASHINGTON', 'MOUNT PLEASANT', '52641.0', 'POINT(-91.52888 40.962331)', 51);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (51, 2560, 'HY-VEE FOOD STORE / MARION', '3600 BUSINESS HWY 151 EAST', 'MARION', '52302', NULL, 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (52, 2561, 'HY-VEE FOOD STORE (1148) / FLEUR / DSM', '4605 FLEUR DRIVE', 'DES MOINES', '50321.0', 'POINT(-93.64495 41.54275)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (53, 2566, 'HY-VEE FOOD STORE / KNOXVILLE', '813 N LINCOLN STE 1', 'KNOXVILLE', '50138.0', NULL, 28);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (54, 2568, 'HY-VEE FOOD STORE #4 / CEDAR RAPIDS', '1556 FIRST AVENUE NE', 'CEDAR RAPIDS', '52402', 'POINT(-91.650755 41.988967)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (56, 2572, 'HY-VEE FOOD STORE / CEDAR FALLS', '6301 UNIVERSITY', 'CEDAR FALLS', '50613', 'POINT(-92.435236 42.512789)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (59, 2573, 'HY-VEE FOOD STORE / MUSCATINE', '2400 2ND AVE', 'MUSCATINE', '52761', 'POINT(-91.035301 41.450849)', 33);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (61, 2575, 'HY-VEE FOOD STORE #1 / WATERLOO', '2834 ANSBOROUGH AVE', 'WATERLOO', '50702.0', 'POINT(-92.376624 42.471767)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (62, 2585, 'HY-VEE WINE AND SPIRITS / ALGONA', '1502 HIGHWAY 169 N SUITE 1', 'ALGONA', '50511.0', 'POINT(-94.235955 43.08091)', 22);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (63, 2587, 'HY-VEE FOOD STORE / JOHNSTON', '5750 MERLE HAY ROAD', 'JOHNSTON', '50131', 'POINT(-93.697731 41.665172)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (65, 2590, 'HY-VEE FOOD STORE #5 / CEDAR RAPIDS', '3235 OAKLAND ROAD NE', 'CEDAR RAPIDS', '52402', 'POINT(-91.658111 42.010962)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (67, 2593, 'HY-VEE FOOD STORE / CARROLL', '905 US HIGHWAY 30 WEST', 'CARROLL', '51401.0', 'POINT(-94.853591 42.064155)', 52);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (68, 2594, 'HY-VEE FOOD STORE / SIOUX CITY', '4500 SERGEANT ROAD', 'SIOUX CITY', '51106.0', 'POINT(-96.346969 42.447396)', 30);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (69, 2595, 'HY-VEE WINE AND SPIRITS / DENISON', '1620  4TH AVE, SOUTH', 'DENISON', '51442.0', 'POINT(-95.348601 42.012395)', 35);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (70, 2597, 'HY-VEE FOOD STORE / CHEROKEE', '1300 N. SECOND', 'CHEROKEE', '51012.0', 'POINT(-95.55262 42.76552)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (71, 2601, 'HY-VEE FOOD STORE / FAIRFIELD', '1300 WEST BURLINGTON AVE', 'FAIRFIELD', '52556.0', 'POINT(-91.978702 41.006456)', 20);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (72, 2603, 'HY-VEE WINE AND SPIRITS / BETTENDORF', '2890 DEVILS GLEN ROAD', 'BETTENDORF', '52722', 'POINT(-90.483753 41.552389)', 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (74, 2606, 'HY-VEE WINE AND SPIRITS / HUMBOLDT', '1011  13TH ST NORTH', 'HUMBOLDT', '50548', 'POINT(-94.227116 42.733221)', 55);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (76, 2611, 'HY-VEE DRUGSTORE / OTTUMWA', '1140 NORTH JEFFERSON ST', 'OTTUMWA', '52501.0', 'POINT(-92.401538 41.026754)', 43);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (77, 2613, 'HY-VEE FOOD STORE #1 / COUNCIL BLUFFS', '2323 W BROADWAY', 'COUNCIL BLUFFS', '51501', 'POINT(-95.879662 41.261925)', 6);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (78, 2614, 'HY-VEE #3 FOOD & DRUGSTORE / DAVENPORT', '1823 E KIMBERLY RD', 'DAVENPORT', '52807', 'POINT(-90.548919 41.556781)', 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (80, 2618, 'HY-VEE DRUGSTORE #6 / CEDAR RAPIDS', '505 BOYSON RD NE', 'CEDAR RAPIDS', '52402.0', 'POINT(-91.63913 42.04671)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (81, 2619, 'HY-VEE WINE AND SPIRITS / WDM', '1725  74TH ST', 'WEST DES MOINES', '50266', 'POINT(-93.808855 41.598515)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (85, 2620, 'HY-VEE / WINDSOR HEIGHTS', '7101 UNIVERSITY AVE', 'WINDSOR HEIGHTS', '50311', NULL, 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (87, 2621, 'HY-VEE FOOD STORE #3 / SIOUX CITY', '3301 GORDON DR', 'SIOUX CITY', '51105', 'POINT(-96.362866022 42.488984001)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (89, 2622, 'HY-VEE FOOD STORE / IOWA CITY', '1125 N DODGE ST', 'IOWA CITY', '52240', 'POINT(-91.518868 41.676095)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (90, 2623, 'HY-VEE FOOD STORE #4 / SIOUX CITY', '2827 HAMILTON BLVD', 'SIOUX CITY', '51104', 'POINT(-96.417783 42.519886)', 30);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (92, 2624, 'HY-VEE #2 / DUBUQUE', '2395 NW ARTERIAL RD', 'DUBUQUE', '52002', 'POINT(-90.744462996 42.516845992)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (93, 2625, 'HY-VEE WINE & SPIRITS #2 / DAVENPORT', '3301 W KIMBERLY RD', 'DAVENPORT', '52804', 'POINT(-90.62426399 41.557819979)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (251, 4726, 'WALGREENS #07454 / ANKENY', '901 N ANKENY BLVD', 'ANKENY', '50021', NULL, 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (95, 2626, 'HY-VEE DRUGSTORE / UNIVERSITY / DSM', '4100 UNIVERSITY AVE', 'DES MOINES', '50311', 'POINT(-93.673222 41.600361)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (98, 2629, 'HY-VEE FOOD STORE #2 / COUNCIL BLUFFS', '1745 MADISON AVE', 'COUNCIL BLUFFS', '51503.0', 'POINT(-95.825137 41.242732)', 6);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (99, 2633, 'HY-VEE #3 / BDI / DES MOINES', '3221 SE 14TH ST', 'DES MOINES', '50320', 'POINT(-93.596754 41.554101)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (100, 2635, 'HY-VEE #4 / DAVENPORT', '4064 E 53RD ST', 'DAVENPORT', '52807.0', 'POINT(-90.513769 41.574973)', 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (102, 2642, 'HY-VEE WINE AND SPIRITS / PELLA', '512 E OSKALOOSA', 'PELLA', '50219.0', 'POINT(-92.899277 41.396961)', 28);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (103, 2643, 'HY-VEE WINE AND SPIRITS / WATERLOO', '2126 KIMBALL AVE', 'WATERLOO', '50701.0', NULL, 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (104, 2644, 'HY-VEE FORT DODGE WINE AND SPIRITS', '1511 2ND AVE NORTH', 'FORT DODGE', '50501.0', 'POINT(-94.1775684149999 42.5082341500001)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (105, 2647, 'HY-VEE #7 / CEDAR RAPIDS', '5050 EDGEWOOD RD', 'CEDAR RAPIDS', '52411.0', 'POINT(-91.701581 42.030129)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (106, 2648, 'HY-VEE #4 / WDM', '555 S 51ST ST', 'WEST DES MOINES', '50265', 'POINT(-93.77358 41.561217)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (109, 2650, 'HY-VEE WINE AND SPIRITS / HARLAN', '1808 23RD ST', 'HARLAN', '51537', 'POINT(-95.339881 41.650658)', 8);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (110, 2651, 'HY-VEE / WAVERLY', '1311 4 STREET SW', 'WAVERLY', '50677.0', 'POINT(-92.475403 42.712263)', 25);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (111, 2658, 'HY-VEE FOOD STORE / MOUNT AYR', '201 N FILLMORE ST', 'MOUNT AYR', '50854', 'POINT(-94.238795 40.715937)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (112, 2663, 'HY-VEE FOOD STORE / URBANDALE', '8701 DOUGLAS', 'URBANDALE', '50322', 'POINT(-93.739105 41.629364)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (115, 2665, 'HY-VEE / WAUKEE', '1005 E HICKMAN RD', 'WAUKEE', '50263', 'POINT(-93.85433 41.61507)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (118, 2666, 'HY-VEE FOOD STORE #2 / STATE ANKENY', '2510 SW STATE ST', 'ANKENY', '50023.0', 'POINT(-93.621824 41.705188)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (121, 2673, 'HY-VEE # 6/ DES MOINES', '420 COURT AVE', 'DES MOINES', '50309', 'POINT(-93.622454 41.584842)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (123, 2675, 'HY-VEE #2 / CORALVILLE', '3285 CROSSPARK RD', 'CORALVILLE', '52241', 'POINT(-91.604094893 41.72215222)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (126, 2677, 'HY-VEE FAST & FRESH EXPRESS / CENTERVILLE', '607 N 18TH ST', 'CENTERVILLE', '52544', 'POINT(-92.867967 40.737617)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (127, 2689, 'HY-VEE C-STORE - DOUGLAS', '8607 DOUGLAS AVE', 'URBANDALE', '50322', 'POINT(-93.736831 41.629333)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (129, 2696, 'HY-VEE C-STORE / SE ARMY POST', '1113 SE ARMY POST RD', 'DES MOINES', '50315.0', 'POINT(-93.600993 41.526276)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (130, 2709, 'HY-VEE FAST AND FRESH - DUBUQUE', '2435 NW ARTERIAL', 'DUBUQUE', '52002', 'POINT(-90.742075998 42.517432013)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (131, 3354, 'SAM''S CLUB 8238 / DAVENPORT', '3845 ELMORE AVE.', 'DAVENPORT', '52807', 'POINT(-90.527081 41.559731)', 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (132, 3385, 'SAM''S CLUB 8162 / CEDAR RAPIDS', '2605 BLAIRS FERRY RD NE', 'CEDAR RAPIDS', '52402', 'POINT(-91.67969 42.031819)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (134, 3390, 'OKOBOJI AVENUE LIQUOR', '1610 OKOBOJI AVENUE', 'MILFORD', '51351', 'POINT(-95.149955 43.331525)', 17);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (135, 3420, 'SAM''S CLUB 6344 / WINDSOR HEIGHTS', '1101  73RD ST', 'WINDSOR HEIGHTS', '50311', 'POINT(-93.718027 41.599172)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (137, 3443, 'SUPER SAVER IV', '1141 N BROADWAY', 'COUNCIL BLUFFS', '51503.0', 'POINT(-95.836515 41.270824)', 6);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (138, 3456, 'QUICK SHOP / CLEAR LAKE', '904 N 8TH ST', 'CLEARLAKE', '50428.0', 'POINT(-93.378772 43.142868)', 23);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (139, 3494, 'SAM''S CLUB 6514 / WATERLOO', '210 EAST TOWER PARK DR', 'WATERLOO', '50702.0', 'POINT(-92.353103 42.456374)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (140, 3562, 'WAL-MART 0797 / W BURLINGTON', '324 WEST AGENCY RD', 'WEST BURLINGTON', '52655.0', 'POINT(-91.158407 40.813125)', 29);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (141, 3592, 'WAL-MART 0886 / FORT DODGE', '3036 1ST AVE SOUTH', 'FORT DODGE', '50501', 'POINT(-94.153456 42.505334)', 18);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (143, 3618, 'WAL-MART 2716 / CEDAR RAPIDS', '3601 29TH AVE SW', 'CEDAR RAPIDS', '52404', 'POINT(-91.718042 41.949215)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (144, 3622, 'WAL-MART 1415 / SPIRIT LAKE', '2600 HWY 71', 'SPIRIT LAKE', '51360.0', 'POINT(-95.126499925 43.415723503)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (146, 3625, 'WAL-MART 0892 / ANKENY', '1002 SE NATIONAL DR', 'ANKENY', '50021.0', 'POINT(-93.582348 41.704864)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (147, 3629, 'WAL-MART 1965 / COUNCIL BLUFFS', '3200 MANAWA DR', 'COUNCIL BLUFFS', '51503.0', NULL, 6);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (148, 3632, 'WAL-MART 2004 / DUBUQUE', '4200 DODGE ST', 'DUBUQUE', '52003', 'POINT(-90.73647 42.489179)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (149, 3651, 'WAL-MART 1491 / INDIANOLA', '1500 NORTH JEFFERSON', 'INDIANOLA', '50125', NULL, 16);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (151, 3663, 'WAL-MART 1496 / WATERLOO', '1334 FLAMMANG DR', 'WATERLOO', '50702.0', 'POINT(-92.330801 42.460238)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (152, 3670, 'WAL-MART 2827 / CORALVILLE', '2801 COMMERCE DR', 'CORALVILLE', '52241.0', 'POINT(-91.610774 41.695806)', 45);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (153, 3707, 'TARGET STORE T-1768 / CEDAR RAPIDS', '1030 BLAIRS FERRY RD', 'CEDAR RAPIDS', '52402.0', 'POINT(-91.65109 42.03521)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (154, 3731, 'WAL-MART 1241 / DAVENPORT', '5811 ELMORE AVE', 'DAVENPORT', '52807.0', 'POINT(-90.525525 41.580212)', 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (156, 3742, 'WAL-MART 1625 / LEMARS', '1111 HOLTON DR', 'LE MARS', '51031.0', 'POINT(-96.185499 42.780675)', 9);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (157, 3757, 'WAL-MART 3590 / SIOUX CITY', '3101 FLOYD BLVD', 'SIOUX CITY', '51108.0', 'POINT(-96.37287 42.530454)', 30);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (158, 3769, 'WAL-MART 0753 / CEDAR FALL', '525 BRANDILYNN BLVD', 'CEDAR FALLS', '50613.0', 'POINT(-92.440394 42.485042)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (159, 3773, 'BENZ DISTRIBUTING', '501 7TH AVE SE', 'CEDAR RAPIDS', '52401', 'POINT(-91.659875 41.97574)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (163, 3789, 'WAL-MART 1393 / OSKALOOSA', '2203 A AVENUE WEST', 'OSKALOOSA', '52577', 'POINT(-92.669924 41.298516)', 27);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (165, 3790, 'WAL-MART 0784 / MT PLEASAN', '1045 N GRAND AVE', 'MT PLEASANT', '52641.0', 'POINT(-91.539034 40.978416)', 51);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (166, 3805, 'WASHINGTON STREET MINI MART', '1601 WASHINGTON ST', 'DAVENPORT', '52804.0', 'POINT(-90.596253 41.535982)', 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (167, 3811, 'WAL-MART 1431 / KEOKUK', '300 NORTH PARK DR', 'KEOKUK', '52632', 'POINT(-91.407263 40.418589)', 58);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (168, 3830, 'WAL-MART 1435 / CRESTON', '806 LAUREL ST', 'CRESTON', '50801', 'POINT(-94.372786 41.047714)', 5);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (169, 3831, 'THE MARKET OF MADRID', '301 ANNEX RD', 'MADRID', '50156', 'POINT(-93.815365 41.87894)', 56);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (170, 3833, 'WAL-MART 3394 / ATLANTIC', '1905 EAST 7TH ST', 'ATLANTIC', '50022', 'POINT(-94.98571 41.403853)', 26);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (172, 3859, 'WAL-MART 0750 / INDEPENDENCE', '302 ENTERPRISE DR SW', 'INDEPENDENCE', '50644.0', 'POINT(-91.892924 42.450709)', 34);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (173, 3868, 'WAL-MART 3630 / MARION', '5491 BUSINESS HWY 151', 'MARION', '52302', NULL, 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (175, 3871, 'TARGET STORE T-0069 / WDM', '1800  35TH ST', 'WEST DES MOINES', '50266.0', 'POINT(-93.751998 41.598813)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (176, 3877, 'TARGET STORE T-2041 / DES MOINES', '5901 DOUGLAS AVE', 'DES MOINES', '50322.0', 'POINT(-93.699818 41.62953)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (177, 3888, 'WAL-MART 0647 / GRINNELL', '415 INDUSTRIAL AVE', 'GRINNELL', '50112', 'POINT(-92.730259 41.720919)', 65);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (179, 3889, 'WAL-MART 1005 / WAVERLY', '700  29 ST SW', 'WAVERLY', '50677', 'POINT(-92.478899 42.700321)', 25);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (180, 3899, 'WAL-MART 3762 / WDM', '6365 STAGECOACH DR', 'WEST DES MOINES', '50266.0', 'POINT(-93.795512 41.558107)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (181, 3942, 'TWIN TOWN LIQUOR', '104 HIGHWAY 30 WEST', 'TOLEDO', '52342.0', 'POINT(-92.579446 41.985985)', 1);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (182, 3944, 'SAM''S CLUB 4973 / DUBUQUE', '4400 ASBURY RD', 'DUBUQUE', '52002.0', 'POINT(-90.737821 42.515289)', 50);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (183, 3949, 'WAL-MART 0751 / PELLA', '1650 WASHINGTON ST', 'PELLA', '50219.0', 'POINT(-92.933577976 41.412726008)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (185, 3952, 'LOT-A-SPIRITS', '3780 STATE ST', 'BETTENDORF', '52722.0', 'POINT(-90.48065 41.529655)', 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (186, 3980, 'WAL-MART 1721 / IOWA CITY', '919 HWY 1 WEST', 'IOWA CITY', '52246.0', 'POINT(-91.551315641 41.644087616)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (187, 3990, 'CORK AND BOTTLE / OSKALOOSA', '309 A AVE WEST', 'OSKALOOSA', '52577.0', 'POINT(-92.648153 41.296228)', 27);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (188, 3997, 'WAL-MART 4606 / OSCEOLA', '2400 COLLEGE DR', 'OSCEOLA', '50213.0', 'POINT(-93.800214 41.024891)', 19);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (189, 4001, 'WAL-MART 1787 / CARROLL', '2014 KITTY HAWK AVE', 'CARROLL', '51401', 'POINT(-94.893501 42.081312)', 52);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (191, 4004, 'WAL-MART 4256 / AMES', '534 S DUFF AVE', 'AMES', '50010', 'POINT(-93.610343 42.017115)', 13);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (192, 4027, 'WAL-MART 1621 / CENTERVILLE', '23148 HWY 5', 'CENTERVILLE', '52544.0', 'POINT(-92.867849 40.70856)', 24);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (193, 4077, 'XO FOOD AND LIQUOR', '428 FRANKLIN ST', 'WATERLOO', '50703.0', 'POINT(-92.334641 42.501602)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (194, 4091, 'FAREWAY STORES #705 / CLEAR LAKE', '910 HWY 18 W', 'CLEAR LAKE', '50428', 'POINT(-93.613385 43.105949)', 23);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (195, 4129, 'CYCLONE LIQUORS', '626 LINCOLN WAY', 'AMES', '50010.0', 'POINT(-93.618911 42.022854)', 13);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (196, 4131, 'FAREWAY STORES #933 / URBANDALE', '8450 MEREDITH DR', 'URBANDALE', '50322', 'POINT(-93.734312 41.643829)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (197, 4136, 'FAREWAY STORES #983 / GRIMES', '351 GATEWAY DR', 'GRIMES', '50111.0', NULL, 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (198, 4137, 'FAREWAY STORES #989 / WAUKEE', '200 SE LAUREL ST', 'WAUKEE', '50263.0', 'POINT(-93.86786 41.614033)', 4);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (199, 4157, 'FAREWAY STORES #993 / NORTH LIBERTY', '615 WESTWOOD DR   P.O BOX 96', 'NORTH LIBERTY', '52317.0', 'POINT(-91.608385 41.741097)', 45);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (200, 4161, 'FAREWAY STORES #950 / IOWA CITY', '2530 WESTWINDS DR', 'IOWA CITY', '52246.0', 'POINT(-91.575636 41.650842)', 45);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (201, 4180, 'SMOKIN'' JOE''S #10 TOBACCO AND LIQUOR OUTLET', '480 7TH AVE', 'MARION', '52302', 'POINT(-91.605094 42.033366)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (202, 4182, 'FAREWAY STORES #008 / DYERSVILLE', '1207  12TH AVE SE', 'DYERSVILLE', '52040.0', 'POINT(-91.111904 42.475277)', 50);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (203, 4183, 'FAREWAY STORES #589 / DECORAH', '103 E MAIN', 'DECORAH', '52101.0', 'POINT(-91.78528 43.30329)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (204, 4192, 'FAREWAY STORES #044 / BETTENDORF', '3800 BELMONT RD', 'BETTENDORF', '52722.0', NULL, 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (205, 4196, 'FAREWAY STORES #987 / DAVENPORT', '1635 WEST 53RD ST', 'DAVENPORT', '52806.0', 'POINT(-90.598528027 41.573777991)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (206, 4197, 'FAREWAY STORES #014 / SERGEANT BLUFF', '700  1ST ST', 'SERGEANT BLUFF', '51054.0', 'POINT(-96.353078 42.400504)', 30);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (207, 4200, 'FAREWAY STORES #019 / SIOUX CITY', '4016 INDIAN HILLS DR', 'SIOUX CITY', '51108', 'POINT(-96.373252 42.538578)', 30);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (208, 4203, 'LIQUOR AND TOBACCO OUTLET /', '620 W BREMER AVE', 'WAVERLY', '50677.0', 'POINT(-92.47898 42.725694)', 25);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (209, 4228, 'FAREWAY STORES #462 / VINTON', '501 A AVE', 'VINTON', '52349.0', 'POINT(-92.025603 42.166166)', 40);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (210, 4236, 'FAREWAY STORES #551 / EAGLE GROVE', '205 NW  1ST ST', 'EAGLE GROVE', '50533.0', 'POINT(-93.903801 42.665165)', 61);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (211, 4254, 'FAREWAY STORES #849 / EMMETSBURG', '2008  12TH ST', 'EMMETSBURG', '50536.0', NULL, 59);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (212, 4255, 'FAREWAY STORES #058 / ORANGE CITY', '512  8TH SE', 'ORANGE CITY', '51041.0', NULL, 36);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (213, 4291, 'FAREWAY STORES #597 / CRESTON', '105 E ADAMS ST', 'CRESTON', '50801.0', 'POINT(-94.237509 40.715722)', 5);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (215, 4312, 'I-80 LIQUOR / COUNCIL BLUFFS', '2411 S 24TH ST #1', 'COUNCIL BLUFFS', '51501.0', 'POINT(-95.8792 41.238092)', 6);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (216, 4315, 'FAREWAY STORES #554 / WASHINGTON', '301 NORTH MARION AVE', 'WASHINGTON', '52353.0', 'POINT(-91.692985 41.301967)', 38);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (217, 4334, 'FAREWAY STORES #114 / DUBUQUE', '2050 JOHN F KENNEDY RD', 'DUBUQUE', '52001.0', NULL, 50);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (218, 4338, 'RANDHAWA''S TRAVEL CENTER', '1659D MARSHALLTOWN BLVD', 'MELBOURNE', '50162', 'POINT(-93.100117 41.953843)', 48);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (219, 4369, 'KUM & GO #28 / NORWALK', '2992 SUNSET DR', 'NORWALK', '50211.0', 'POINT(-93.674051 41.494857)', 16);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (220, 4373, 'KUM & GO #74 / WEST DES MOINES', '141 S JORDAN CREEK PKWY', 'WEST DES MOINES', '50266.0', 'POINT(-93.809458 41.567246)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (221, 4382, 'KUM & GO #8 / 8TH ST / WDM', '1293 8TH ST.', 'WEST DES MOINES', '50265', 'POINT(-93.71325 41.590709)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (222, 4405, 'KUM & GO #92 / ANKENY', '1025 E  1ST ST', 'ANKENY', '50021', 'POINT(-93.58166 41.731869)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (223, 4453, 'SID''S GAS AND GROCERIES', '1116, HWY 69 SOUTH', 'FOREST CITY', '50436.0', 'POINT(-93.637202 43.248981)', 49);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (224, 4472, 'QUICK SHOP FOODS / CENTERVILLE', '1023 SOUTH MAIN', 'CENTERVILLE', '52544.0', 'POINT(-92.874182 40.724175)', 24);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (225, 4491, 'CASEY''S GENERAL STORE #2772 / CEDAR RAPIDS', '3349 MT VERNON RD SE', 'CEDAR RAPIDS', '52403.0', 'POINT(-91.619027 41.976807)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (226, 4500, 'CASEY''S GENERAL STORE #2788 / NORTH LIBERTY', '595 N KANSAS AVE', 'NORTH LIBERTY', '52317.0', 'POINT(-91.636952 41.751925)', 45);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (227, 4501, 'KUM & GO #134 / FAIRFIELD', '1601 W BURLINGTON AVE', 'FAIRFIELD', '52556.0', 'POINT(-91.981752 41.006447)', 20);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (228, 4503, 'CASEY''S GENERAL STORE #38 / TREYNOR', '102 W MAIN ST', 'TREYNOR', '51575', 'POINT(-95.617322 41.232472)', 6);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (229, 4505, 'CASEY''S GENERAL STORE #2816 / JOHNSTON', '6417 NORTHGLEN DR', 'JOHNSTON', '50131.0', 'POINT(-93.70535596 41.688044999)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (230, 4509, 'AJ''S LIQUOR II', '2515 CHAMBERLAIN', 'AMES', '50010.0', 'POINT(-93.65084 42.02144)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (231, 4517, 'CASEY''S GENERAL STORE #2767 / CEDAR RAPIDS', '3434 1ST AVE NE', 'CEDAR RAPIDS', '52402', 'POINT(-91.635028 42.013063)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (232, 4523, 'CASEY''S GENERAL STORE #2563 / EXIRA', '312 W WASHINGTON ST', 'EXIRA', '50076.0', 'POINT(-94.879847 41.591142)', 60);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (233, 4524, 'CASEY''S GENERAL STORE #1139 / NORA SPRINGS', '14 E CONGRESS', 'NORA SPRINGS', '50458', 'POINT(-93.005225 43.142731)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (234, 4558, 'KUM & GO #226 / SIOUX CITY', '1373 PIERCE ST', 'SIOUX CITY', '51105', 'POINT(-96.405013 42.504732)', 30);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (235, 4566, 'KUM & GO #508 / CEDAR RAPIDS', '30 FOUR OAKS DR SW', 'CEDAR RAPIDS', '52404', 'POINT(-91.658073 41.923446)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (236, 4573, 'CASEY''S GENERAL STORE #1330 / HAMBURG', '1211 WASHINGTON ST', 'HAMBURG', '51640.0', 'POINT(-95.654604 40.605217)', 66);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (237, 4575, 'CASEY''S GENERAL STORE #2304 / SLATER', '200 6TH AVE', 'SLATER', '50244', 'POINT(-93.679675 41.877859)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (238, 4588, 'SAM''S MINI MART / SIOUX CITY', '923 W 7TH ST', 'SIOUX CITY', '51103', 'POINT(-96.419074 42.503495)', 30);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (240, 4591, 'CASEY''S GENERAL STORE #3052 / CLARION', '222, CENTRAL AVE', 'CLARION', '50525.0', 'POINT(-94.194823 42.504085)', 61);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (241, 4604, 'PIT STOP LIQUORS / NEWTON', '1324, 1ST AVE E', 'NEWTON', '50208', 'POINT(-93.035654 41.699173)', 12);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (243, 4605, 'KUM & GO #509 / MARION', '1203 BLAIRS FERRY RD', 'MARION', '52302', 'POINT(-91.624929 42.032437)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (244, 4657, 'CASEY''S GENERAL STORE #2526 / WELLSBURG', '308 N WASHINGTON', 'WELLSBURG', '50680.0', 'POINT(-92.925287 42.43855)', 7);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (245, 4660, 'HILL BROTHERS JIFFY MART / CEDAR RAPIDS', '1904, MT VERNON RD SE', 'CEDAR RAPIDS', '52403.0', 'POINT(-91.642557 41.977226)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (246, 4664, 'CASEY''S GENERAL STORE #24 / BOONE', '1127 STORY', 'BOONE', '50036', 'POINT(-93.880068 42.067645)', 56);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (247, 4674, 'KUM & GO #227 / AMES', '2108 ISAAC NEWTON DR', 'AMES', '50010', 'POINT(-93.585891 42.009586)', 13);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (248, 4678, 'FAREWAY STORES #124 / ADEL', '804 NILE KINNICK DR', 'ADEL', '50003', 'POINT(-94.016796 41.61025)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (249, 4715, 'WALGREENS #06678 / WEST DES MOINES', '1999 GRAND AVE', 'WEST DES MOINES', '50265.0', 'POINT(-93.731469 41.571398)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (250, 4720, 'CHARITON BP', '107, EAST GRACE', 'CHARITON', '50049.0', 'POINT(-93.293312 41.005258)', 14);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (252, 4728, 'WALGREENS #05077 / IOWA CITY', '2214 MUSCATINE AVE', 'IOWA CITY', '52240.0', 'POINT(-91.502717 41.649538)', 45);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (253, 4730, 'WALGREENS #05944 / JOHNSTON', '6200 MERLE HAY RD', 'JOHNSTON', '50131', 'POINT(-93.697684 41.673355)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (254, 4736, 'WALGREENS #03876 / MARION', '1225 7TH AVE', 'MARION', '52302', 'POINT(-91.596312 42.033295)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (256, 4738, 'CASEY''S GENERAL STORE #2284 / COUNCIL BLUFFS', '1030, VETERAN MEMORIAL HWY', 'COUNCIL BLUFFS', '51501', 'POINT(-95.860337 41.219703)', 6);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (257, 4752, 'GASLAND / BURLINGTON', '1003 SUMMER ST', 'BURLINGTON', '52655', NULL, 29);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (258, 4767, 'CASEY''S GENERAL STORE #3075 / ANKENY', '6981 NE 14TH ST', 'ANKENY', '50023.0', 'POINT(-93.600659 41.687793)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (259, 4774, 'CASEY''S GENERAL STORE #3034 / ESTHERVILLE', '1615, CENTRAL AVE', 'ESTHERVILLE', '51334', 'POINT(-94.822033 43.402229)', 2);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (260, 4777, 'CASEY''S GENERAL STORE #1365 / PAULLINA', '319 E GRAND AVE', 'PAULLINA', '51046.0', 'POINT(-95.68472 42.982805)', 37);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (261, 4781, 'CASEY''S GENERAL STORE #3079 / EARLY', '2245, US HWY 71', 'EARLY', '50535.0', 'POINT(-95.14876 42.47362)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (262, 4782, 'CASEY''S GENERAL STORE #2529 / LAMONI', '406 E MAIN ST', 'LAMONI', '50140.0', 'POINT(-93.92909 40.62366)', 47);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (263, 4795, 'WALGREENS #00359 / DES MOINES', '2545 E EUCLID AVE', 'DES MOINES', '50317', 'POINT(-93.568668 41.627702)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (265, 4805, 'LIQUOR TOBACCO & GROCERY / FORT DODGE', '902 1ST AVE N', 'FORT DODGE', '50501.0', 'POINT(-94.186138 42.506332)', 62);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (266, 4817, 'CASEY''S GENERAL STORE #3217 / KNOXVILLE', '1201, E MAIN ST', 'KNOXVILLE', '50138', 'POINT(-93.086255 41.318981)', 28);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (268, 4819, 'SUPER STOP 2 / ALTOONA', '2635 ADVENTURELAND DR', 'ALTOONA', '50009', 'POINT(-93.494642 41.65854)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (269, 4823, 'CASEY''S GENERAL STORE #3223 / CRESTON', '903 N SUMNER AVE', 'CRESTON', '50801.0', 'POINT(-94.372568 41.066824)', 5);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (270, 4828, 'CASEY''S GENERAL STORE #3228 / MARSHALLTOWN', '916 E MAIN ST', 'MARSHALLTOWN', '50158.0', 'POINT(-92.896215 42.049237)', 48);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (271, 4829, 'CENTRAL CITY 2', '1501 MICHIGAN AVE', 'DES MOINES', '50314', 'POINT(-93.613739 41.60572)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (277, 4854, 'CASEY''S GENERAL STORE #3029 / ARMSTRONG', '307, S 4TH AVE', 'ARMSTRONG', '50514.0', 'POINT(-94.48294 43.39274)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (279, 4857, 'WESTLAND FAST BREAK', '1108 W AGENCY RD', 'WEST BURLINGTON', '52655', 'POINT(-91.169516 40.811817)', 29);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (280, 4876, 'QUICK MART / HIAWATHA', '655, ROBBINS RD', 'HIAWATHA', '52233.0', 'POINT(-91.672961 42.044452)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (281, 4884, 'TOBACCO HUT #11 / SIOUX CITY', '4523, MORNINGSIDE AVE', 'SIOUX CITY', '51106.0', 'POINT(-96.348659 42.470479)', 30);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (282, 4907, 'PRIME MART / CEDAR FALLS', '2323 MAIN ST', 'CEDAR FALLS', '50613.0', 'POINT(-92.44586 42.516198)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (283, 4910, 'PRIME MART #3 / WATERLOO', '1008 LAPORTE RD', 'WATERLOO', '50702.0', 'POINT(-92.322988 42.47658)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (284, 4929, 'CASEY''S GENERAL STORE #1680 / ADEL', '816 GREENE ST', 'ADEL', '50003.0', 'POINT(-94.018348 41.614408)', 4);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (285, 4937, 'ROCSTOP', '1310 W SHERIDAN AVE', 'SHENANDOAH', '51601', 'POINT(-95.38464 40.765869)', 44);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (287, 4938, 'PRONTO MARKET', '201 S MAIN ST', 'HAZLETON', '50641.0', 'POINT(-91.905522 42.615596)', 34);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (288, 4944, 'JIFFY EXPRESS / MARTENSDALE', '290, HWY 28', 'MARTENSDALE', '50160.0', 'POINT(-93.737459 41.373366)', 48);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (289, 4968, 'CASEY''S GENERAL STORE #3042 / BROOKLYN', '106, W 2ND ST', 'BROOKLYN', '52211', 'POINT(-92.445853 41.7301)', 65);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (290, 4971, 'FAREWAY STORES #138 / PLEASANT HILL', '5500, E UNIVERSITY AVE', 'PLEASANT HILL', '50327.0', 'POINT(-93.505732 41.599274)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (291, 4982, 'KIMMES COUNTRY STORE ALTA 05', '101 E  HWY 7', 'ALTA', '51002.0', 'POINT(-95.303734 42.675619)', 15);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (292, 4988, 'HAPPY''S WINE & SPIRITS', '5925 UNIVERSITY AVE', 'CEDAR FALLS', '50613.0', 'POINT(-92.429331 42.512766)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (294, 4993, 'SITE FOOD MART', '1301, MAIN ST', 'KEOKUK', '52632', 'POINT(-91.390063 40.402224)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (295, 4997, 'DOWNTOWN PANTRY', '218, 6TH AVE #101', 'DES MOINES', '50309', 'POINT(-93.62452 41.585651)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (296, 5028, 'MIDTOWN LIQUOR', '1100 E 5TH ST', 'STORM LAKE', '50588', 'POINT(-95.186938 42.644563)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (298, 5035, 'CASEY''S GENERAL STORE #3205 / COUNCI', '19900 VIRGINIA HILLS RD', 'COUNCIL BLUFFS', '51503.0', 'POINT(-95.80528 41.23195)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (299, 5040, 'WILTON EXPRESS', '1300 NICOLAUS ST', 'WILTON', '52778', 'POINT(-91.034817 41.589962)', 33);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (300, 5041, 'CASEY''S GENERAL STORE #3309 / MONTEZ', '106 N FRONT ST', 'MONTEZUMA', '50171.0', 'POINT(-92.52723 41.58587)', 65);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (301, 5057, 'KUM & GO #535 / DES MOINES', '4960 E BROADWAY AVE', 'DES MOINES', '50317.0', NULL, 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (302, 5073, 'WILLIAMS BOULEVARD SERVICE, INC.', '2601, WILLIAMS BLVD SW', 'CEDAR RAPIDS', '52404', 'POINT(-91.7069 41.96458)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (304, 5075, 'PRONTO MARKET  / NEW SHARON', '202, S MAIN ST', 'NEW SHARON', '50207.0', 'POINT(-92.651525 41.468516)', 27);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (305, 5077, 'WAL-MART 3150 / COUNCIL BLUFFS', '1800 N 16TH ST', 'COUNCIL BLUFFS', '51501', 'POINT(-95.867459 41.27737)', 6);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (306, 5096, 'WALGREENS #11710 / NORTH LIBERTY', '625 PACHA PARKWAY', 'NORTH LIBERTY', '52317', 'POINT(-91.606273 41.752793)', 45);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (307, 5102, 'WILKIE LIQUORS', '724 1ST  ST  SE', 'MOUNT VERNON', '52314.0', 'POINT(-91.410401 41.918328)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (308, 5126, 'PRICE CHOPPER  /  MERLE HAY #1315', '4343 MERLE HAY RD', 'DES MOINES', '50310.0', 'POINT(-93.697647 41.637408)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (309, 5129, 'CASH SAVER  /  FLEUR', '4121 FLEUR DR', 'DES MOINES', '50321.0', 'POINT(-93.64492 41.546838)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (310, 5135, 'FAREWAY STORES #155 / HUXLEY', '911 HWY 69', 'HUXLEY', '50124.0', NULL, 13);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (311, 5151, 'BREW IDA GROVE', '500, HWY 175', 'IDA GROVE', '51445.0', NULL, 46);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (312, 5153, 'OAK STREET STATION LLC', '2403 US HWY 18', 'INWOOD', '51240.0', NULL, 42);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (313, 5171, 'GARY''S LIQUOR & WINE LTD', '110, E JEFFERSON ST', 'DELAWARE', '52036', 'POINT(-91.344117 42.473764)', 3);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (315, 5176, 'SMOKIN'' JOE''S #15 TOBACCO AND LIQUOR OUTLET', '455 EDGEWOOD RD NW', 'CEDAR RAPIDS', '52405.0', 'POINT(-91.715903 41.97805)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (316, 5186, 'CASEY''S GENERAL STORE #3452 / WEST U', '102, E  BRADFORD ST', 'WEST UNION', '52175.0', 'POINT(-91.806405 42.964219)', 11);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (317, 5190, 'GUPPY''S ON THE GO / WALFORD', '200 HWY 151 E', 'WALFORD', '52351.0', 'POINT(-91.828571 41.881821)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (318, 5198, 'RIVERSIDE LIQUOR', '826 E RIVER DR', 'DAVENPORT', '52803.0', 'POINT(-90.561741 41.524926)', 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (319, 5226, 'KC BROTHERS', '214 MYRTLE ST', 'DAVENPORT', '52802', 'POINT(-90.589149 41.521586)', 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (320, 5230, 'POINT LIQUOR & TOBACCO', '3221, CENTER POINT RD NE', 'CEDAR RAPIDS', '52402', 'POINT(-91.663629 42.01133)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (321, 5236, 'GIGGLE JUICE LIQUOR STATION, LLC', '600 W MAIN ST', 'ANAMOSA', '52205.0', 'POINT(-91.290834 42.108203)', 64);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (322, 5246, 'CASEY''S GENERAL STORE #3476 / FOREST', '1132 HWY  69 SOUTH', 'FOREST CITY', '50436', 'POINT(-93.63441 43.25574)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (323, 5251, 'NORTHSIDE LIQUOR', '1303 NORTH FEDERAL', 'MASON CITY', '50401.0', 'POINT(-93.201061 43.163663)', 23);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (325, 5269, 'LEFTY''S CONVENIENCE STORE INC', '105 S MAIN AVE', 'ALBURNETT', '52202', 'POINT(-91.618537 42.148)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (326, 5280, 'YESWAY STORE # 10011/ MASON CITY', '1920 FEDERAL AVE S', 'MASON CITY', '50401.0', 'POINT(-93.201072 43.133204)', 23);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (327, 5296, 'YESWAY STORE # 10021/ WEBSTER CITY', '1102 2ND ST', 'WEBSTER CITY', '50595', 'POINT(-93.831461 42.469524)', 67);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (328, 5300, 'YESWAY STORE # 10013/ OTTUMWA', '534 CHURCH ST', 'OTTUMWA', '52501.0', 'POINT(-92.418553 41.009435)', 43);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (329, 5301, 'YESWAY STORE # 10012/ OTTUMWA', '2508 COURT ST N', 'OTTUMWA', '52501', 'POINT(-92.409169 41.051858)', 43);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (330, 5302, 'YESWAY STORE # 10034/ BELMOND', '112 RIVER AVE S', 'BELMOND', '50421.0', 'POINT(-93.616821 42.84535)', 61);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (331, 5326, 'ALS LIQUOR', '215 W. MILWAUKEE AVE', 'STORM LAKE', '50588.0', 'POINT(-95.202405 42.647492)', 15);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (332, 5327, 'MEGA SAVER', '3540 W BROADWAY', 'COUNCIL BLUFFS', '51501.0', 'POINT(-95.903766 41.261908)', 6);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (333, 5339, 'PRIME STAR', '395 WESTERN AVENUE', 'MARENGO', '52301', 'POINT(-92.074374 41.792953)', 53);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (334, 5350, 'CASEY''S GENERAL STORE # 3562/ MARION', '680 LINDALE DR.', 'MARION', '52302', 'POINT(-91.621476 42.033645)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (335, 5351, 'DOWNTOWN LIQUOR', '1203 5TH ST.', 'SIOUX CITY', '51101', 'POINT(-96.39468 42.49535)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (336, 5353, 'NEW STAR / PELLA', '977 198TH PL.', 'PELLA', '50219', 'POINT(-92.953534 41.381055)', 28);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (337, 5359, 'FAREWAY STORES #168/ PEOSTA', '8400 NICC DRIVE', 'PEOSTA', '52068.0', NULL, 50);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (338, 5374, 'IOWA LIQUOR & TOBACCO', '1021 EAST MAIN STREET', 'OTTUMWA', '52501', 'POINT(-92.400693 41.010401)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (339, 5378, 'CASEY''S GENERAL STORE # 2543/ ALBION', '201 S MAIN ST.', 'ALBION', '50005.0', 'POINT(-92.990038 42.110344)', 48);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (340, 5389, 'CASEY''S GENERAL STORE # 2511/ CRESCO', '601 2ND AVE. S.W.', 'CRESCO', '52136.0', 'POINT(-92.125702 43.371147)', 32);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (341, 5393, 'CASEY''S GENERAL STORE # 1799/ OSAGE', '309 MAIN ST.', 'OSAGE', '50461', 'POINT(-92.817696 43.28407)', 68);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (342, 5397, 'CASEY''S GENERAL STORE # 2774/AMANA', '617 42ND AVE', 'AMANA', '52203', 'POINT(-91.874686 41.801173)', 53);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (344, 5415, 'PRIME MART 7 / WATERLOO', '1309 LAFAYETTE ST', 'WATERLOO', '50703.0', 'POINT(-92.3272 42.494092)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (345, 5421, 'YESWAY # 1009/ HARLAN', '618 DURANT STREET', 'HARLAN', '51537.0', 'POINT(-95.318509971 41.657070011)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (347, 5428, 'CASEY''S GENERAL STORE # 2789/ CEDAR RAPIDS', '888 VERNON VALLEY DRIVE SE', 'CEDAR RAPIDS', '52403.0', 'POINT(-91.553516 41.977177)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (348, 5431, 'BREW COFFEE WINE SPIRIT AND CIGARS', '346 PLYMOUTH ST SW', 'LE MARS', '51031.0', 'POINT(-96.171858 42.793075)', 9);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (349, 5443, '1ST STOP BEVERAGE SHOP', '2839 EAST UNIVERSITY AVE.', 'DES MOINES', '50317', 'POINT(-93.561474976 41.600294016)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (350, 5444, 'MARSHALL BEER WINE SPIRITS', '11 N 3RD AVE', 'MARSHALLTOWN', '50158.0', 'POINT(-92.908013 42.050021)', 48);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (351, 5445, 'CASEY''S GENERAL STORE # 2781/ IOWA CITY', '1410 WILLOW CREEK DR.', 'IOWA CITY', '52246', 'POINT(-91.560034161 41.641961337)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (352, 5446, 'PUMP N PAK', '1004 MAIN ST.', 'ROCK VALLEY', '51247.0', 'POINT(-96.294824 43.200164)', 36);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (353, 5458, 'R&L FOODS', '213 MAIN ST.', 'DOON', '51235.0', 'POINT(-96.234214 43.279316)', 42);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (354, 5462, '7STAR LIQUOR & TOBACCO OUTLET', '502 E AVE NW', 'CEDAR RAPIDS', '52405.0', 'POINT(-91.680323 41.977958)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (355, 5482, 'IOWA MINI MART', '234 W 3RD ST', 'DAVENPORT', '52801', 'POINT(-90.576054 41.522413)', 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (356, 5489, 'CASEY''S GENERAL STORE #1550 / WINFIELD', '201 N LOCUST', 'WINFIELD', '52659.0', 'POINT(-91.43792 41.12993)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (357, 5513, 'RICHMOND & FERRY BP', '720 RICHMOND AVE', 'OTTUMWA', '52501.0', 'POINT(-92.432517 41.007272)', 43);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (358, 5519, 'CASEY''S GENERAL STORE #3648 / AKRON', '80 SOUTH ST', 'AKRON', '51001.0', 'POINT(-96.56297 42.82309)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (359, 5530, 'YESWAY #1148 / MARSHALLTOWN', '1701 IOWA AVE E', 'MARSHALLTOWN', '50158', 'POINT(-92.88592 42.006852)', 48);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (360, 5539, 'CASEY''S GENERAL STORE #1901 / DES MOINES', '2541 NW 66TH AVE', 'DES MOINES', '50313', 'POINT(-93.652641 41.680392)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (361, 5557, 'CASEY''S GENERAL STORE #2014 / FORT DODGE', '2206 2ND AVE N', 'FORT DODGE', '50501.0', 'POINT(-94.16753 42.5084)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (362, 5572, 'CASEY''S GENERAL STORE #2790 / CEDAR RAPIDS', '588 BOYSON RD NE #110', 'CEDAR RAPIDS', '52402.0', 'POINT(-91.641223 42.046733)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (363, 5581, 'CASEY''S GENERAL STORE #2488 / N ENGLISH', '504 S MAIN ST', 'NORTH ENGLISH', '52316', 'POINT(-92.076463 41.51122)', 53);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (364, 5582, 'CASEY''S GENERAL STORE #1398 / ROLAND', '201 E MAPLE', 'ROLAND', '50236', 'POINT(-93.500045 42.166382)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (366, 5583, 'CASEY''S GENERAL STORE #2498 / WAPELLO', '710 HWY 61 N', 'WAPELLO', '52653.0', 'POINT(-91.195863 41.185676)', 63);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (367, 5597, 'LIQUOR TOBACCO & GAS', '1401 CENTRAL AVE', 'DUBUQUE', '52001.0', 'POINT(-90.66784 42.50649)', 50);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (368, 5605, 'CASEY''S GENERAL STORE #1416 / NEW HAMPTON', '615 N LINN AVE', 'NEW HAMPTON', '50659.0', 'POINT(-92.317835 43.065235)', 39);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (369, 5607, 'CASEY''S GENERAL STORE #3294 / URBANA', '5350 31ST AVE', 'URBANA', '52345.0', 'POINT(-91.889529038 42.2465789840001)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (370, 5610, 'CASEY''S GENERAL STORE #2690 / ANAMOSA', '500 E MAIN ST', 'ANAMOSA', '52205.0', 'POINT(-91.280185967 42.10851898)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (371, 5612, 'CASEY''S GENERAL STORE #66 / LAPORTE CITY', '402 HWY 218 N', 'LA PORTE CITY', '50651', 'POINT(-92.196899965 42.318655011)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (372, 5619, 'CASEY''S GENERAL STORE #3041 / ELK RUN HEIGHTS', '5202 LAFAYETTE RD', 'EVANSDALE', '50707', 'POINT(-92.257902 42.469069)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (374, 5620, 'CASEY''S GENERAL STORE #2874 / RICEVILLE', '208 W MAIN ST', 'RICEVILLE', '50466.0', 'POINT(-92.55645 43.36381)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (375, 5624, 'CASEY''S GENERAL STORE #1065 / ASBURY', '5505 ASBURY RD', 'DUBUQUE', '52002.0', 'POINT(-90.758554 42.510488)', 50);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (376, 5633, 'HOME TOWN WINE & SPIRITS', '1202 A AVE E', 'OSKALOOSA', '52577', 'POINT(-92.631487 41.296286)', 27);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (377, 5636, 'BIG DISCOUNT LIQUOR', '5427  CENTER POINT RD', 'CEDAR RAPIDS', '52402.0', 'POINT(-91.66808 42.03348)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (378, 5646, 'IOWA SMOKE AND LIQUOR', '70 KIRKWOOD COURT SW', 'CEDAR RAPIDS', '52404', 'POINT(-91.655473 41.921351)', 57);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (379, 5660, 'NORTH SIDE LIQUOR & TOBACCO / DUBUQUE', '2013 CENTRAL AVE', 'DUBUQUE', '52001.0', 'POINT(-90.670151 42.5116)', 50);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (380, 5691, 'LOGAN AVE CONVENIENCE STORE / WATERLOO', '735 LOGAN AVE', 'WATERLOO', '50703.0', 'POINT(-92.337744 42.510453)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (381, 5698, 'CASEY''S #3746 / GRIMES', '1650 NE BEAVER BROOKE BLVD', 'GRIMES', '50111.0', NULL, 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (382, 5716, 'BIG 10 MART #69', '2480 EAST 53RD', 'BETTENDORF', '52722.0', 'POINT(-90.498167 41.575178)', 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (383, 5722, 'PETRO STOP - NEWTON', '404 SOUTH 11TH AVENUE WEST', 'NEWTON', '50208.0', 'POINT(-93.058352 41.690355)', 12);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (384, 5725, 'EXPRESS LANE GAS & FOOD MART #79', '17948 GREAT RIVER RD', 'PLEASANT VALLEY', '52767.0', 'POINT(-90.42779 41.56774)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (385, 5726, 'EHLINGER''S VINTON EXPRESS', '310 K AVENUE SOUTH', 'VINTON', '52349.0', 'POINT(-92.037532 42.168297)', 40);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (386, 5737, 'SUPER STOP & SHOP / BALDWIN', '5358 HWY 64', 'BALDWIN', '52207', 'POINT(-90.834314 42.073361)', 31);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (387, 5740, 'NEW STAR / KNOXVILLE', '901 WEST PLEASANT ST', 'KNOXVILLE', '50138', 'POINT(-93.107862 41.320744)', 28);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (388, 5745, 'CASEY''S GENERAL STORE #3292', '1906 3RD AVE SE', 'INDEPENDENCE', '50644', 'POINT(-91.89032 42.45416)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (389, 5761, 'CASEY''S GENERAL STORE #1315 / ARNOLDS PARK', '357 HWY 71 S', 'ARNOLDS PARK', '51331.0', 'POINT(-95.13854 43.36305)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (390, 5780, 'CASEY''S GENERAL STORE #2630 / CEDAR FALLS', '5226 UNIVERSITY AVE', 'CEDAR FALLS', '50613.0', 'POINT(-92.420894 42.509791)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (391, 5783, 'CASEY''S GENERAL STORE #2319 / FT MADISON', '1428 38TH ST', 'FORT MADISON', '52627.0', 'POINT(-91.361802 40.624094)', 58);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (392, 5807, 'CASEY''S GENERAL STORE #1028 / MIDDLETOWN', '75 MAIN ST', 'MIDDLETOWN', '52638', NULL, 29);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (394, 5816, 'CASEY''S GENERAL STORE #2916 / ALTOONA', '170 36TH AVE SW', 'ALTOONA', '50009.0', 'POINT(-93.50931 41.64919)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (395, 5831, 'CASEY''S GENERAL STORE #1828 / WEBSTER CITY', '1300 2ND ST', 'WEBSTER CITY', '50595', 'POINT(-93.835808967 42.469290007)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (396, 5845, 'CASEY''S GENERAL STORE #3827- ANKENY', '3605 NW IRVINEDALE DRIVE', 'ANKENY', '50023.0', 'POINT(-93.63896 41.7601)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (397, 5849, 'SUPER QUICK STOP - COUNCIL BLUFFS', '2800 TWIN CITY DR. SUITE 10', 'COUNCIL BLUFFS', '51501.0', 'POINT(-95.889605 41.216413)', 6);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (398, 5858, 'TAYLOR QUIK PIK - SHELBY', '12 EAST STREET', 'SHELBY', '51570.0', 'POINT(-95.45117 41.501)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (399, 5859, 'LIQUOR TOBACCO & GROCERY - MASON CITY', '18 NORTH MONROE AVENUE', 'MASON CITY', '50401.0', 'POINT(-93.208614 43.152301)', 23);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (400, 5870, 'KEYSTONE LIQUOR', '517 2ND ST', 'CORALVILLE', '52241.0', 'POINT(-91.574095 41.671543)', 45);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (401, 5877, 'CASEY''S GENERAL STORE #1659 / ANKENY', '302 S ANKENY BLVD', 'ANKENY', '50023.0', 'POINT(-93.60078 41.72912)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (402, 5916, 'ANOTHER ROUND / DEWITT', '622 S 6TH AVE', 'DEWITT', '52742.0', 'POINT(-90.539095 41.808535)', 41);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (403, 5926, 'GOPUFF / IOWA CITY', '1907 STEVENS DR  UNITS C-E', 'IOWA CITY', '52240.0', 'POINT(-91.534512 41.641762)', 45);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (405, 5934, 'CITY LIQUOR / IOWA CITY', '425 S GILBERT ST', 'IOWA CITY', '52240.0', 'POINT(-91.530225 41.656031)', 45);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (406, 5935, 'CASEY''S GENERAL STORE #2364 / URBANDALE', '3935 NW URBANDALE DR', 'URBANDALE', '50322.0', 'POINT(-93.756964 41.632801)', 54);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (407, 5964, 'CASEY''S GENERAL STORE #3032 / CHARITON', '335 N MAIN ST', 'CHARITON', '50049', 'POINT(-93.308367 41.017872)', 14);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (408, 5988, 'CASEY''S GENERAL STORE #1527 / GRINNELL', '312 WEST ST', 'GRINNELL', '50112.0', 'POINT(-92.727347 41.73523)', 65);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (409, 6008, 'TARGET STORE T-3374 / IOWA CITY', '113 E WASHINGTON ST', 'IOWA CITY', '52240', 'POINT(-91.53395 41.66008)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (410, 6027, 'EDDYVILLE TRAVEL PLAZA BP', '500 S MERINO AVE', 'EDDYVILLE', '52553', 'POINT(-92.628767 41.154584)', 43);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (411, 6031, 'CASEY''S GENERAL STORE #2846 / MAQUOKETA', '104 WESTGATE DR', 'MAQUOKETA', '52060.0', 'POINT(-90.681439969 42.068018002)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (412, 6053, 'CASEY''S GENERAL STORE #2307 / MELCHER-DALLAS', '101B SW A STREET', 'MELCHER-DALLAS', '50163', NULL, NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (413, 6116, 'TOBACCO OUTLET PLUS #561 / CEDAR FALLS', '4116 UNIVERSITY AVE  STE 104-105', 'CEDAR FALLS', '50613', 'POINT(-92.407111 42.505909)', 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (414, 6147, 'BANI''S / CEDAR FALLS', '2128 COLLEGE ST', 'CEDAR FALLS', '50613.0', NULL, 10);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (415, 6190, 'HAWKS LIQUOR & TOBACCO / CORALVILLE', '2425 2ND STREET', 'CORALVILLE', '52241', 'POINT(-91.600443903 41.684719562)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (416, 6229, 'BEER THIRTY STORM LAKE / STORM LAKE', '205 E 7TH STREET', 'STORM LAKE', '50588.0', 'POINT(-95.198584 42.646794)', 15);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (417, 6242, 'WALL TO WALL WINE AND SPIRITS / WEST DES MOINES', '375 SOUTH JORDAN CREEK PARKWAY', 'WEST DES MOINES', '50266', 'POINT(-93.80947 41.56317)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (421, 6283, 'KIMMES CARROLL COUNTRY STORE 1 / CARROLL', '1511 US 71', 'CARROLL', '51401', 'POINT(-94.87861 42.075224)', 52);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (422, 6285, 'CASEY''S #3954 / NEWTON', '4343 SOUTH 15TH AVE EAST', 'NEWTON', '50208.0', NULL, 12);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (423, 6328, 'BEST DEALS / RAYMOND', '101 COMMERCIAL STREET', 'RAYMOND', '50667', 'POINT(-92.219401 42.466286)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (424, 9001, 'CEDAR RIDGE VINEYARDS', '1441 MARAK RD NW', 'SWISHER', '52338.0', 'POINT(-91.67744 41.83213)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (427, 9002, 'MISSISSIPPI RIVER DISTILLERY', '303 N CODY RD', 'LECLAIRE', '52753', 'POINT(-90.343594 41.599733)', 69);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (428, 10089, 'CASEY''S #4306 / FAIRFIELD', '1601 WEST BURLINGTON AVENUE', 'FAIRFIELD', '52556', 'POINT(-91.98309 41.00646)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (429, 10097, 'CASEY''S #6127 / COUNCIL BLUFFS', '2711 SOUTH 24TH STREET', 'COUNCIL BLUFFS', '51501.0', 'POINT(-95.878434012 41.234538984)', NULL);
INSERT INTO public.store OVERRIDING SYSTEM VALUE VALUES (430, 10125, 'BREW #54 / CEDAR RAPIDS', '3301 J STREET SOUTHWEST', 'CEDAR RAPIDS', '52404.0', 'POINT(-91.666314179 41.94469594)', NULL);


--
-- Data for Name: superstore_raw; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: vendor; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (1, 184, 'FOUR ROSES DISTILLERY');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (2, 266, 'EDRINGTON GROUP USA LLC');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (3, 260, 'DIAGEO AMERICAS');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (4, 125, 'CEDAR RIDGE VINEYARDS LL');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (5, 777, 'BLUE OX SPIRITS, INC.');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (6, 306, 'MISSISSIPPI RIVER DISTIL');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (7, 255, 'INFINIUM SPIRITS');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (8, 239, 'RUSSIAN STANDARD VODKA');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (9, 420, 'MOET HENNESSY USA');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (10, 259, 'HEAVEN HILL BRANDS');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (11, 65, 'JIM BEAM BRANDS');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (12, 566, 'FOUNDRY DISTILLING COMPANY, LLC');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (13, 357, 'PALM BAY INTERNATIONAL');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (14, 380, 'PHILLIPS BEVERAGE');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (15, 297, 'LAIRD & COMPANY');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (16, 305, 'MHW LTD');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (17, 240, 'WILLIAM GRANT & SONS INC');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (18, 35, 'BACARDI USA INC');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (19, 421, 'SAZERAC COMPANY  INC');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (20, 395, 'PROXIMO');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (21, 55, 'SAZERAC NORTH AMERICA');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (22, 626, 'JDSO INC / RED BOOT DISTILLERY');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (23, 85, 'BROWN FORMAN CORP.');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (24, 277, 'STOLI GROUP');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (25, 370, 'PERNOD RICARD USA');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (26, 154, 'DUNKEL CORPORATION / IOWA DISTILLING');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (27, 115, 'CONSTELLATION BRANDS INC');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (28, 229, 'DEHNER DISTILLERY');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (29, 434, 'LUXCO INC');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (31, 300, 'MCCORMICK DISTILLING CO.');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (32, 492, 'WESTERN SPIRITS BEVERAGE');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (33, 619, 'CAMPARI AMERICA');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (34, 772, 'INTERCONTINENTAL PACKAGING COMPANY/PRESTIGE BEVERAGE GROUP');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (35, 192, 'MAST-JAGERMEISTER US, INC');
INSERT INTO public.vendor OVERRIDING SYSTEM VALUE VALUES (36, 205, 'E & J GALLO WINERY');


--
-- Name: category_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.category_category_id_seq', 20, true);


--
-- Name: county_county_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.county_county_id_seq', 69, true);


--
-- Name: dim_customer_customer_sk_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_customer_customer_sk_seq', 1, false);


--
-- Name: dim_date_date_key_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_date_date_key_seq', 408, true);


--
-- Name: dim_location_location_sk_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_location_location_sk_seq', 1, false);


--
-- Name: dim_product_product_key_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_product_product_key_seq', 137, true);


--
-- Name: dim_ship_mode_ship_mode_sk_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_ship_mode_ship_mode_sk_seq', 1, false);


--
-- Name: dim_store_store_key_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_store_store_key_seq', 338, true);


--
-- Name: fact_sales_sales_key_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fact_sales_sales_key_seq', 500, true);


--
-- Name: item_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.item_item_id_seq', 196, true);


--
-- Name: sales_sales_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sales_sales_id_seq', 500, true);


--
-- Name: store_store_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.store_store_id_seq', 430, true);


--
-- Name: vendor_vendor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vendor_vendor_id_seq', 36, true);


--
-- Name: category category_category_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_category_number_key UNIQUE (category_number);


--
-- Name: category category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pkey PRIMARY KEY (category_id);


--
-- Name: county county_county_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.county
    ADD CONSTRAINT county_county_number_key UNIQUE (county_number);


--
-- Name: county county_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.county
    ADD CONSTRAINT county_pkey PRIMARY KEY (county_id);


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
    ADD CONSTRAINT dim_date_pkey PRIMARY KEY (date_key);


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
    ADD CONSTRAINT dim_product_pkey PRIMARY KEY (product_key);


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
-- Name: dim_store dim_store_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_store
    ADD CONSTRAINT dim_store_pkey PRIMARY KEY (store_key);


--
-- Name: dim_store dim_store_store_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_store
    ADD CONSTRAINT dim_store_store_id_key UNIQUE (store_id);


--
-- Name: fact_sales fact_sales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_pkey PRIMARY KEY (sales_key);


--
-- Name: item item_item_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item
    ADD CONSTRAINT item_item_number_key UNIQUE (item_number);


--
-- Name: item item_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item
    ADD CONSTRAINT item_pkey PRIMARY KEY (item_id);


--
-- Name: sales sales_invoice_and_item_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT sales_invoice_and_item_number_key UNIQUE (invoice_and_item_number);


--
-- Name: sales sales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT sales_pkey PRIMARY KEY (sales_id);


--
-- Name: store store_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store
    ADD CONSTRAINT store_pkey PRIMARY KEY (store_id);


--
-- Name: store store_store_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store
    ADD CONSTRAINT store_store_number_key UNIQUE (store_number);


--
-- Name: vendor vendor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendor
    ADD CONSTRAINT vendor_pkey PRIMARY KEY (vendor_id);


--
-- Name: vendor vendor_vendor_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendor
    ADD CONSTRAINT vendor_vendor_number_key UNIQUE (vendor_number);


--
-- Name: fact_sales fact_sales_date_key_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_date_key_fkey FOREIGN KEY (date_key) REFERENCES public.dim_date(date_key);


--
-- Name: fact_sales fact_sales_product_key_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_product_key_fkey FOREIGN KEY (product_key) REFERENCES public.dim_product(product_key);


--
-- Name: fact_sales fact_sales_store_key_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_sales
    ADD CONSTRAINT fact_sales_store_key_fkey FOREIGN KEY (store_key) REFERENCES public.dim_store(store_key);


--
-- Name: item fk_category; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item
    ADD CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES public.category(category_id);


--
-- Name: store fk_county; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store
    ADD CONSTRAINT fk_county FOREIGN KEY (county_id) REFERENCES public.county(county_id);


--
-- Name: sales fk_item; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT fk_item FOREIGN KEY (item_id) REFERENCES public.item(item_id);


--
-- Name: sales fk_store; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT fk_store FOREIGN KEY (store_id) REFERENCES public.store(store_id);


--
-- Name: item fk_vendor; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item
    ADD CONSTRAINT fk_vendor FOREIGN KEY (vendor_id) REFERENCES public.vendor(vendor_id);


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;


--
-- PostgreSQL database dump complete
--

\unrestrict ELzNQEo0nibt3NQazoajCwa3977BFfOEQHZQYB6N3EH2kXJpgBYgctZGndMhOEf

