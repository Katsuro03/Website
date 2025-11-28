--
-- PostgreSQL database dump
--

\restrict VoLAPbwp2r26jRvNiS2c7MAKOZOcF4Dl1gew3fe3cIJocReFp2mVlHJkOudpC8y

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2025-11-27 19:55:24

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
-- TOC entry 6 (class 2615 OID 16677)
-- Name: auditoria; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA auditoria;


ALTER SCHEMA auditoria OWNER TO postgres;

--
-- TOC entry 238 (class 1255 OID 16689)
-- Name: fn_log_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_log_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF (TG_OP = 'DELETE') THEN
    INSERT INTO "auditoria".tb_auditoria ("tabla_aud", "operacion_aud", "valoranterior_aud", "valornuevo_aud", "fecha_aud", "usuario_aud")
           VALUES (TG_TABLE_NAME, 'D', OLD, NULL, now(), USER);
    RETURN OLD;
  ELSIF (TG_OP = 'UPDATE') THEN
    INSERT INTO "auditoria".tb_auditoria ("tabla_aud", "operacion_aud", "valoranterior_aud", "valornuevo_aud", "fecha_aud", "usuario_aud")
           VALUES (TG_TABLE_NAME, 'U', OLD, NEW, now(), USER);
    RETURN NEW;
  ELSIF (TG_OP = 'INSERT') THEN
    INSERT INTO "auditoria".tb_auditoria ("tabla_aud", "operacion_aud", "valoranterior_aud", "valornuevo_aud", "fecha_aud", "usuario_aud")
           VALUES (TG_TABLE_NAME, 'I', NULL, NEW, now(), USER);
    RETURN NEW;
  END IF;
  RETURN NULL;
END;
$$;


ALTER FUNCTION public.fn_log_audit() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 237 (class 1259 OID 16679)
-- Name: tb_auditoria; Type: TABLE; Schema: auditoria; Owner: postgres
--

CREATE TABLE auditoria.tb_auditoria (
    id_aud integer NOT NULL,
    tabla_aud text,
    operacion_aud text,
    valoranterior_aud text,
    valornuevo_aud text,
    fecha_aud date,
    usuario_aud text,
    esquema_aud text,
    activar_aud boolean,
    trigger_aud boolean
);


ALTER TABLE auditoria.tb_auditoria OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 16678)
-- Name: tb_auditoria_id_aud_seq; Type: SEQUENCE; Schema: auditoria; Owner: postgres
--

CREATE SEQUENCE auditoria.tb_auditoria_id_aud_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE auditoria.tb_auditoria_id_aud_seq OWNER TO postgres;

--
-- TOC entry 5111 (class 0 OID 0)
-- Dependencies: 236
-- Name: tb_auditoria_id_aud_seq; Type: SEQUENCE OWNED BY; Schema: auditoria; Owner: postgres
--

ALTER SEQUENCE auditoria.tb_auditoria_id_aud_seq OWNED BY auditoria.tb_auditoria.id_aud;


--
-- TOC entry 220 (class 1259 OID 16467)
-- Name: tb_categoria; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_categoria (
    id_cat integer NOT NULL,
    descripcion_cat text NOT NULL
);


ALTER TABLE public.tb_categoria OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16474)
-- Name: tb_categoria_id_cat_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_categoria_id_cat_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_categoria_id_cat_seq OWNER TO postgres;

--
-- TOC entry 5112 (class 0 OID 0)
-- Dependencies: 221
-- Name: tb_categoria_id_cat_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_categoria_id_cat_seq OWNED BY public.tb_categoria.id_cat;


--
-- TOC entry 222 (class 1259 OID 16475)
-- Name: tb_estadocivil; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_estadocivil (
    id_est integer NOT NULL,
    descripcion_est text NOT NULL
);


ALTER TABLE public.tb_estadocivil OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16482)
-- Name: tb_estadocivil_id_est_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_estadocivil_id_est_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_estadocivil_id_est_seq OWNER TO postgres;

--
-- TOC entry 5113 (class 0 OID 0)
-- Dependencies: 223
-- Name: tb_estadocivil_id_est_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_estadocivil_id_est_seq OWNED BY public.tb_estadocivil.id_est;


--
-- TOC entry 224 (class 1259 OID 16483)
-- Name: tb_pagina; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_pagina (
    id_pag integer NOT NULL,
    descripcion_pag text,
    path_pag text
);


ALTER TABLE public.tb_pagina OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16489)
-- Name: tb_pagina_id_pag_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_pagina_id_pag_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_pagina_id_pag_seq OWNER TO postgres;

--
-- TOC entry 5114 (class 0 OID 0)
-- Dependencies: 225
-- Name: tb_pagina_id_pag_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_pagina_id_pag_seq OWNED BY public.tb_pagina.id_pag;


--
-- TOC entry 226 (class 1259 OID 16490)
-- Name: tb_parametros; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_parametros (
    id_par integer NOT NULL,
    descripcion_par text,
    valor_par text
);


ALTER TABLE public.tb_parametros OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16496)
-- Name: tb_parametros_id_par_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_parametros_id_par_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_parametros_id_par_seq OWNER TO postgres;

--
-- TOC entry 5115 (class 0 OID 0)
-- Dependencies: 227
-- Name: tb_parametros_id_par_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_parametros_id_par_seq OWNED BY public.tb_parametros.id_par;


--
-- TOC entry 228 (class 1259 OID 16497)
-- Name: tb_perfil; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_perfil (
    id_per integer NOT NULL,
    descripcion_per text
);


ALTER TABLE public.tb_perfil OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16503)
-- Name: tb_perfil_id_per_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_perfil_id_per_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_perfil_id_per_seq OWNER TO postgres;

--
-- TOC entry 5116 (class 0 OID 0)
-- Dependencies: 229
-- Name: tb_perfil_id_per_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_perfil_id_per_seq OWNED BY public.tb_perfil.id_per;


--
-- TOC entry 230 (class 1259 OID 16504)
-- Name: tb_perfilpagina; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_perfilpagina (
    id_perpag integer NOT NULL,
    id_per integer,
    id_pag integer
);


ALTER TABLE public.tb_perfilpagina OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 16508)
-- Name: tb_perfilpagina_id_perpag_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_perfilpagina_id_perpag_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_perfilpagina_id_perpag_seq OWNER TO postgres;

--
-- TOC entry 5117 (class 0 OID 0)
-- Dependencies: 231
-- Name: tb_perfilpagina_id_perpag_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_perfilpagina_id_perpag_seq OWNED BY public.tb_perfilpagina.id_perpag;


--
-- TOC entry 235 (class 1259 OID 16582)
-- Name: tb_producto; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_producto (
    id_prod integer NOT NULL,
    nombre character varying(100) NOT NULL,
    precio numeric(10,2) NOT NULL,
    stock integer NOT NULL,
    descripcion character varying(255),
    imagen character varying(200),
    estado integer DEFAULT 1
);


ALTER TABLE public.tb_producto OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 16581)
-- Name: tb_producto_id_prod_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_producto_id_prod_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_producto_id_prod_seq OWNER TO postgres;

--
-- TOC entry 5118 (class 0 OID 0)
-- Dependencies: 234
-- Name: tb_producto_id_prod_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_producto_id_prod_seq OWNED BY public.tb_producto.id_prod;


--
-- TOC entry 232 (class 1259 OID 16519)
-- Name: tb_usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_usuario (
    id_us integer NOT NULL,
    id_per integer,
    id_est integer,
    nombre_us text NOT NULL,
    cedula_us text NOT NULL,
    correo_us text NOT NULL,
    clave_us text NOT NULL,
    ultimo_acceso timestamp without time zone
);


ALTER TABLE public.tb_usuario OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 16529)
-- Name: tb_usuario_id_us_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_usuario_id_us_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_usuario_id_us_seq OWNER TO postgres;

--
-- TOC entry 5119 (class 0 OID 0)
-- Dependencies: 233
-- Name: tb_usuario_id_us_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_usuario_id_us_seq OWNED BY public.tb_usuario.id_us;


--
-- TOC entry 4907 (class 2604 OID 16682)
-- Name: tb_auditoria id_aud; Type: DEFAULT; Schema: auditoria; Owner: postgres
--

ALTER TABLE ONLY auditoria.tb_auditoria ALTER COLUMN id_aud SET DEFAULT nextval('auditoria.tb_auditoria_id_aud_seq'::regclass);


--
-- TOC entry 4898 (class 2604 OID 16530)
-- Name: tb_categoria id_cat; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_categoria ALTER COLUMN id_cat SET DEFAULT nextval('public.tb_categoria_id_cat_seq'::regclass);


--
-- TOC entry 4899 (class 2604 OID 16531)
-- Name: tb_estadocivil id_est; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_estadocivil ALTER COLUMN id_est SET DEFAULT nextval('public.tb_estadocivil_id_est_seq'::regclass);


--
-- TOC entry 4900 (class 2604 OID 16532)
-- Name: tb_pagina id_pag; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_pagina ALTER COLUMN id_pag SET DEFAULT nextval('public.tb_pagina_id_pag_seq'::regclass);


--
-- TOC entry 4901 (class 2604 OID 16533)
-- Name: tb_parametros id_par; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_parametros ALTER COLUMN id_par SET DEFAULT nextval('public.tb_parametros_id_par_seq'::regclass);


--
-- TOC entry 4902 (class 2604 OID 16534)
-- Name: tb_perfil id_per; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_perfil ALTER COLUMN id_per SET DEFAULT nextval('public.tb_perfil_id_per_seq'::regclass);


--
-- TOC entry 4903 (class 2604 OID 16535)
-- Name: tb_perfilpagina id_perpag; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_perfilpagina ALTER COLUMN id_perpag SET DEFAULT nextval('public.tb_perfilpagina_id_perpag_seq'::regclass);


--
-- TOC entry 4905 (class 2604 OID 16585)
-- Name: tb_producto id_prod; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_producto ALTER COLUMN id_prod SET DEFAULT nextval('public.tb_producto_id_prod_seq'::regclass);


--
-- TOC entry 4904 (class 2604 OID 16537)
-- Name: tb_usuario id_us; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_usuario ALTER COLUMN id_us SET DEFAULT nextval('public.tb_usuario_id_us_seq'::regclass);


--
-- TOC entry 5105 (class 0 OID 16679)
-- Dependencies: 237
-- Data for Name: tb_auditoria; Type: TABLE DATA; Schema: auditoria; Owner: postgres
--

COPY auditoria.tb_auditoria (id_aud, tabla_aud, operacion_aud, valoranterior_aud, valornuevo_aud, fecha_aud, usuario_aud, esquema_aud, activar_aud, trigger_aud) FROM stdin;
1	tb_estadocivil	\N	\N	\N	\N	\N	public	\N	t
2	tb_perfil	\N	\N	\N	\N	\N	public	\N	t
3	tb_parametros	\N	\N	\N	\N	\N	public	\N	f
4	tb_categoria	\N	\N	\N	\N	\N	public	\N	t
5	tb_usuario	\N	\N	\N	\N	\N	public	\N	t
6	tb_pagina	\N	\N	\N	\N	\N	public	\N	t
7	tb_perfilpagina	\N	\N	\N	\N	\N	public	\N	t
8	tb_producto	\N	\N	\N	\N	\N	public	\N	f
9	tb_pagina	I	\N	(9,Bitacora,http://localhost:8081/Mysite/Bitacora.jsp)	2025-11-27	postgres	\N	\N	\N
10	tb_perfilpagina	U	(2,1,4)	(2,1,6)	2025-11-27	postgres	\N	\N	\N
11	tb_perfilpagina	U	(1,1,2)	(1,1,6)	2025-11-27	postgres	\N	\N	\N
12	tb_perfilpagina	U	(2,1,6)	(2,1,7)	2025-11-27	postgres	\N	\N	\N
13	tb_pagina	U	(1,Login,http://localhost:8081/Mysite/login.jsp)	(1,"Carrito de Compras",http://localhost:8081/Mysite/Carrito.jsp)	2025-11-27	postgres	\N	\N	\N
14	tb_pagina	U	(6,administrar,http://localhost:8081/Mysite/usuarios.jsp)	(6,Administrar,http://localhost:8081/Mysite/usuarios.jsp)	2025-11-27	postgres	\N	\N	\N
15	tb_pagina	U	(8,Productos,http://localhost:8081/Mysite/reporteProductos.jsp)	(8,"Gestion de Productos",http://localhost:8081/Mysite/reporteProductos.jsp)	2025-11-27	postgres	\N	\N	\N
16	tb_perfilpagina	U	(3,1,5)	(3,2,1)	2025-11-27	postgres	\N	\N	\N
17	tb_perfilpagina	U	(3,2,1)	(3,1,9)	2025-11-27	postgres	\N	\N	\N
18	tb_perfilpagina	U	(4,2,1)	(4,3,1)	2025-11-27	postgres	\N	\N	\N
19	tb_perfilpagina	U	(4,3,1)	(4,2,1)	2025-11-27	postgres	\N	\N	\N
20	tb_perfilpagina	U	(5,2,5)	(5,3,8)	2025-11-27	postgres	\N	\N	\N
21	tb_perfilpagina	D	(6,1,6)	\N	2025-11-27	postgres	\N	\N	\N
22	tb_perfilpagina	D	(8,2,3)	\N	2025-11-27	postgres	\N	\N	\N
23	tb_perfilpagina	D	(10,1,7)	\N	2025-11-27	postgres	\N	\N	\N
24	tb_perfilpagina	D	(7,3,5)	\N	2025-11-27	postgres	\N	\N	\N
25	tb_perfilpagina	D	(9,1,8)	\N	2025-11-27	postgres	\N	\N	\N
26	tb_usuario	U	(1,1,1,"Carlos Pilatuña",1721633483,cdao@gmail.com,1234,"2025-11-27 17:39:44.024505")	(1,1,1,"Carlos Pilatuña",1721633483,cdao@gmail.com,1234,"2025-11-27 18:52:02.352853")	2025-11-27	postgres	\N	\N	\N
27	tb_usuario	U	(8,2,2,Desiree,1765684846,depao@gmail.com,753159,"2025-11-27 17:38:56.03507")	(8,2,2,Desiree,1765684846,depao@gmail.com,753159,"2025-11-27 18:52:48.385239")	2025-11-27	postgres	\N	\N	\N
28	tb_usuario	U	(1,1,1,"Carlos Pilatuña",1721633483,cdao@gmail.com,1234,"2025-11-27 18:52:02.352853")	(1,1,1,"Carlos Pilatuña",1721633483,cdao@gmail.com,1234,"2025-11-27 18:53:29.427725")	2025-11-27	postgres	\N	\N	\N
29	tb_usuario	D	(3,3,3,admin,41135163,admin@example.com,1234,"2025-11-12 09:34:03.678111")	\N	2025-11-27	postgres	\N	\N	\N
30	tb_usuario	U	(6,1,1,Black,9564541231,cyan@xyz.com,963258,"2025-11-12 09:34:57.685756")	(6,3,1,Black,9564541231,cyan@xyz.com,963258,"2025-11-12 09:34:57.685756")	2025-11-27	postgres	\N	\N	\N
31	tb_usuario	U	(6,3,1,Black,9564541231,cyan@xyz.com,963258,"2025-11-12 09:34:57.685756")	(6,3,1,Black,9564541231,cyan@xyz.com,963258,"2025-11-27 18:55:24.514496")	2025-11-27	postgres	\N	\N	\N
32	tb_usuario	U	(1,1,1,"Carlos Pilatuña",1721633483,cdao@gmail.com,1234,"2025-11-27 18:53:29.427725")	(1,1,1,"Carlos Pilatuña",1721633483,cdao@gmail.com,1234,"2025-11-27 18:57:33.676474")	2025-11-27	postgres	\N	\N	\N
33	tb_usuario	U	(1,1,1,"Carlos Pilatuña",1721633483,cdao@gmail.com,1234,"2025-11-27 18:57:33.676474")	(1,1,1,"Carlos Pilatuña",1721633483,cdao@gmail.com,1234,"2025-11-27 19:48:28.814259")	2025-11-27	postgres	\N	\N	\N
34	tb_usuario	U	(1,1,1,"Carlos Pilatuña",1721633483,cdao@gmail.com,1234,"2025-11-27 19:48:28.814259")	(1,1,1,"Carlos Pilatuña",1721633483,cdao@gmail.com,1234,"2025-11-27 19:48:48.65685")	2025-11-27	postgres	\N	\N	\N
\.


--
-- TOC entry 5088 (class 0 OID 16467)
-- Dependencies: 220
-- Data for Name: tb_categoria; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_categoria (id_cat, descripcion_cat) FROM stdin;
\.


--
-- TOC entry 5090 (class 0 OID 16475)
-- Dependencies: 222
-- Data for Name: tb_estadocivil; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_estadocivil (id_est, descripcion_est) FROM stdin;
3	divorciado
2	soltero
1	casado
\.


--
-- TOC entry 5092 (class 0 OID 16483)
-- Dependencies: 224
-- Data for Name: tb_pagina; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_pagina (id_pag, descripcion_pag, path_pag) FROM stdin;
2	Inicio	http://localhost:8081/Mysite/index.jsp
3	Productos	http://localhost:8081/Mysite/productos.jsp
4	Servicios	http://localhost:8081/Mysite/servicios.jsp
5	Contactos	http://localhost:8081/Mysite/contactos.jsp
7	Reporte	http://localhost:8081/Mysite/reporteUsuarios.jsp
9	Bitacora	http://localhost:8081/Mysite/Bitacora.jsp
1	Carrito de Compras	http://localhost:8081/Mysite/Carrito.jsp
6	Administrar	http://localhost:8081/Mysite/usuarios.jsp
8	Gestion de Productos	http://localhost:8081/Mysite/reporteProductos.jsp
\.


--
-- TOC entry 5094 (class 0 OID 16490)
-- Dependencies: 226
-- Data for Name: tb_parametros; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_parametros (id_par, descripcion_par, valor_par) FROM stdin;
\.


--
-- TOC entry 5096 (class 0 OID 16497)
-- Dependencies: 228
-- Data for Name: tb_perfil; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_perfil (id_per, descripcion_per) FROM stdin;
3	vendedor
2	cliente
1	administrador
\.


--
-- TOC entry 5098 (class 0 OID 16504)
-- Dependencies: 230
-- Data for Name: tb_perfilpagina; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_perfilpagina (id_perpag, id_per, id_pag) FROM stdin;
1	1	6
2	1	7
3	1	9
4	2	1
5	3	8
\.


--
-- TOC entry 5103 (class 0 OID 16582)
-- Dependencies: 235
-- Data for Name: tb_producto; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_producto (id_prod, nombre, precio, stock, descripcion, imagen, estado) FROM stdin;
2	Barra de Chocolate	1.75	35	Barra de chocolate dulce con leche	3D/chocolate_bar.glb	1
3	Galletas Surtidas	2.50	25	Galletas surtidas crujientes y dulces	3D/cookies.glb	1
4	Cupcakes Decorados	3.50	5	Cupcakes decorados artesanalmente	3D/cupcakes.glb	1
5	Regaliz Colorido	2.50	33	Regaliz dulce de colores variados	3D/candy_2.glb	1
6	ChocoBanana	0.75	12	Banana cubierta de chocolate artesanal	3D/candy_3.glb	1
7	Algodón de Azúcar	1.75	40	Algodón de azúcar suave y esponjoso	3D/candy_4.glb	1
8	Ositos de Goma	2.50	18	Gomitas de ositos sabor frutas	3D/gummy_bears.glb	1
9	Gelatina de Frutas	1.25	29	Gelatina sabor frutas tropicales	3D/jelly.glb	1
10	Chupetes Surtidos	0.15	125	Chupetes surtidos de múltiples sabores	3D/lollipop.glb	1
1	Paleta de Caramelo	1.50	20	Paleta de caramelo sabor fresa y colorido	3D/candy.glb	1
\.


--
-- TOC entry 5100 (class 0 OID 16519)
-- Dependencies: 232
-- Data for Name: tb_usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_usuario (id_us, id_per, id_est, nombre_us, cedula_us, correo_us, clave_us, ultimo_acceso) FROM stdin;
2	1	2	Peter Parker	12456213	spiderman@yyz.com	321	2025-11-12 10:03:32.613288
9	2	2	Michael Yanez	1763458956	myanez@gmail.com	753159	2025-11-12 10:16:14.386316
8	2	2	Desiree	1765684846	depao@gmail.com	753159	2025-11-27 18:52:48.385239
6	3	1	Black	9564541231	cyan@xyz.com	963258	2025-11-27 18:55:24.514496
1	1	1	Carlos Pilatuña	1721633483	cdao@gmail.com	1234	2025-11-27 19:48:48.65685
\.


--
-- TOC entry 5120 (class 0 OID 0)
-- Dependencies: 236
-- Name: tb_auditoria_id_aud_seq; Type: SEQUENCE SET; Schema: auditoria; Owner: postgres
--

SELECT pg_catalog.setval('auditoria.tb_auditoria_id_aud_seq', 34, true);


--
-- TOC entry 5121 (class 0 OID 0)
-- Dependencies: 221
-- Name: tb_categoria_id_cat_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_categoria_id_cat_seq', 1, false);


--
-- TOC entry 5122 (class 0 OID 0)
-- Dependencies: 223
-- Name: tb_estadocivil_id_est_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_estadocivil_id_est_seq', 1, false);


--
-- TOC entry 5123 (class 0 OID 0)
-- Dependencies: 225
-- Name: tb_pagina_id_pag_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_pagina_id_pag_seq', 1, false);


--
-- TOC entry 5124 (class 0 OID 0)
-- Dependencies: 227
-- Name: tb_parametros_id_par_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_parametros_id_par_seq', 1, false);


--
-- TOC entry 5125 (class 0 OID 0)
-- Dependencies: 229
-- Name: tb_perfil_id_per_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_perfil_id_per_seq', 1, false);


--
-- TOC entry 5126 (class 0 OID 0)
-- Dependencies: 231
-- Name: tb_perfilpagina_id_perpag_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_perfilpagina_id_perpag_seq', 7, true);


--
-- TOC entry 5127 (class 0 OID 0)
-- Dependencies: 234
-- Name: tb_producto_id_prod_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_producto_id_prod_seq', 10, true);


--
-- TOC entry 5128 (class 0 OID 0)
-- Dependencies: 233
-- Name: tb_usuario_id_us_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_usuario_id_us_seq', 11, true);


--
-- TOC entry 4927 (class 2606 OID 16687)
-- Name: tb_auditoria pk_tb_auditoria; Type: CONSTRAINT; Schema: auditoria; Owner: postgres
--

ALTER TABLE ONLY auditoria.tb_auditoria
    ADD CONSTRAINT pk_tb_auditoria PRIMARY KEY (id_aud);


--
-- TOC entry 4909 (class 2606 OID 16539)
-- Name: tb_categoria tb_categoria_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_categoria
    ADD CONSTRAINT tb_categoria_pkey PRIMARY KEY (id_cat);


--
-- TOC entry 4911 (class 2606 OID 16541)
-- Name: tb_estadocivil tb_estadocivil_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_estadocivil
    ADD CONSTRAINT tb_estadocivil_pkey PRIMARY KEY (id_est);


--
-- TOC entry 4913 (class 2606 OID 16543)
-- Name: tb_pagina tb_pagina_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_pagina
    ADD CONSTRAINT tb_pagina_pkey PRIMARY KEY (id_pag);


--
-- TOC entry 4915 (class 2606 OID 16545)
-- Name: tb_parametros tb_parametros_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_parametros
    ADD CONSTRAINT tb_parametros_pkey PRIMARY KEY (id_par);


--
-- TOC entry 4917 (class 2606 OID 16547)
-- Name: tb_perfil tb_perfil_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_perfil
    ADD CONSTRAINT tb_perfil_pkey PRIMARY KEY (id_per);


--
-- TOC entry 4919 (class 2606 OID 16549)
-- Name: tb_perfilpagina tb_perfilpagina_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_perfilpagina
    ADD CONSTRAINT tb_perfilpagina_pkey PRIMARY KEY (id_perpag);


--
-- TOC entry 4925 (class 2606 OID 16594)
-- Name: tb_producto tb_producto_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_producto
    ADD CONSTRAINT tb_producto_pkey PRIMARY KEY (id_prod);


--
-- TOC entry 4921 (class 2606 OID 16553)
-- Name: tb_usuario tb_usuario_correo_us_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_usuario
    ADD CONSTRAINT tb_usuario_correo_us_key UNIQUE (correo_us);


--
-- TOC entry 4923 (class 2606 OID 16555)
-- Name: tb_usuario tb_usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_usuario
    ADD CONSTRAINT tb_usuario_pkey PRIMARY KEY (id_us);


--
-- TOC entry 4928 (class 1259 OID 16688)
-- Name: tb_auditoria_pk; Type: INDEX; Schema: auditoria; Owner: postgres
--

CREATE UNIQUE INDEX tb_auditoria_pk ON auditoria.tb_auditoria USING btree (id_aud);


--
-- TOC entry 4933 (class 2620 OID 16690)
-- Name: tb_categoria tr_tb_categoria_aud; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER tr_tb_categoria_aud AFTER INSERT OR DELETE OR UPDATE ON public.tb_categoria FOR EACH ROW EXECUTE FUNCTION public.fn_log_audit();


--
-- TOC entry 4934 (class 2620 OID 16695)
-- Name: tb_estadocivil tr_tb_estadocivil_aud; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER tr_tb_estadocivil_aud AFTER INSERT OR DELETE OR UPDATE ON public.tb_estadocivil FOR EACH ROW EXECUTE FUNCTION public.fn_log_audit();


--
-- TOC entry 4935 (class 2620 OID 16696)
-- Name: tb_pagina tr_tb_pagina_aud; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER tr_tb_pagina_aud AFTER INSERT OR DELETE OR UPDATE ON public.tb_pagina FOR EACH ROW EXECUTE FUNCTION public.fn_log_audit();


--
-- TOC entry 4936 (class 2620 OID 16697)
-- Name: tb_parametros tr_tb_parametros_aud; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER tr_tb_parametros_aud AFTER INSERT OR DELETE OR UPDATE ON public.tb_parametros FOR EACH ROW EXECUTE FUNCTION public.fn_log_audit();


--
-- TOC entry 4937 (class 2620 OID 16698)
-- Name: tb_perfil tr_tb_perfil_aud; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER tr_tb_perfil_aud AFTER INSERT OR DELETE OR UPDATE ON public.tb_perfil FOR EACH ROW EXECUTE FUNCTION public.fn_log_audit();


--
-- TOC entry 4938 (class 2620 OID 16699)
-- Name: tb_perfilpagina tr_tb_perfilpagina_aud; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER tr_tb_perfilpagina_aud AFTER INSERT OR DELETE OR UPDATE ON public.tb_perfilpagina FOR EACH ROW EXECUTE FUNCTION public.fn_log_audit();


--
-- TOC entry 4940 (class 2620 OID 16700)
-- Name: tb_producto tr_tb_producto_aud; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER tr_tb_producto_aud AFTER INSERT OR DELETE OR UPDATE ON public.tb_producto FOR EACH ROW EXECUTE FUNCTION public.fn_log_audit();


--
-- TOC entry 4939 (class 2620 OID 16701)
-- Name: tb_usuario tr_tb_usuario_aud; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER tr_tb_usuario_aud AFTER INSERT OR DELETE OR UPDATE ON public.tb_usuario FOR EACH ROW EXECUTE FUNCTION public.fn_log_audit();


--
-- TOC entry 4929 (class 2606 OID 16556)
-- Name: tb_perfilpagina tb_perfilpagina_id_pag_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_perfilpagina
    ADD CONSTRAINT tb_perfilpagina_id_pag_fkey FOREIGN KEY (id_pag) REFERENCES public.tb_pagina(id_pag) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4930 (class 2606 OID 16561)
-- Name: tb_perfilpagina tb_perfilpagina_id_per_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_perfilpagina
    ADD CONSTRAINT tb_perfilpagina_id_per_fkey FOREIGN KEY (id_per) REFERENCES public.tb_perfil(id_per) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4931 (class 2606 OID 16571)
-- Name: tb_usuario tb_usuario_id_est_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_usuario
    ADD CONSTRAINT tb_usuario_id_est_fkey FOREIGN KEY (id_est) REFERENCES public.tb_estadocivil(id_est) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4932 (class 2606 OID 16576)
-- Name: tb_usuario tb_usuario_id_per_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_usuario
    ADD CONSTRAINT tb_usuario_id_per_fkey FOREIGN KEY (id_per) REFERENCES public.tb_perfil(id_per) ON UPDATE CASCADE ON DELETE RESTRICT;


-- Completed on 2025-11-27 19:55:24

--
-- PostgreSQL database dump complete
--

\unrestrict VoLAPbwp2r26jRvNiS2c7MAKOZOcF4Dl1gew3fe3cIJocReFp2mVlHJkOudpC8y

