--
-- PostgreSQL database dump
--

-- Dumped from database version 16.11
-- Dumped by pg_dump version 16.9

-- Started on 2026-01-28 23:20:32 UTC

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
-- TOC entry 849 (class 1247 OID 16397)
-- Name: ProjectStatus; Type: TYPE; Schema: public; Owner: lvl_user
--

CREATE TYPE public."ProjectStatus" AS ENUM (
    'PLANIFICACION',
    'EN_REVISION',
    'EN_PROGRESO',
    'FINALIZADO',
    'CANCELADO'
);


ALTER TYPE public."ProjectStatus" OWNER TO lvl_user;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 16574)
-- Name: Cargo; Type: TABLE; Schema: public; Owner: lvl_user
--

CREATE TABLE public."Cargo" (
    id text NOT NULL,
    name text NOT NULL,
    description text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Cargo" OWNER TO lvl_user;

--
-- TOC entry 218 (class 1259 OID 16566)
-- Name: Company; Type: TABLE; Schema: public; Owner: lvl_user
--

CREATE TABLE public."Company" (
    id text NOT NULL,
    name text NOT NULL,
    logo text,
    address text,
    phone text,
    website text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Company" OWNER TO lvl_user;

--
-- TOC entry 217 (class 1259 OID 16415)
-- Name: Project; Type: TABLE; Schema: public; Owner: lvl_user
--

CREATE TABLE public."Project" (
    id text NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    description text,
    icon text,
    status public."ProjectStatus" DEFAULT 'PLANIFICACION'::public."ProjectStatus" NOT NULL,
    "startDate" timestamp(3) without time zone,
    "endDate" timestamp(3) without time zone,
    category text,
    "isShared" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "ownerId" text NOT NULL,
    "companyId" text
);


ALTER TABLE public."Project" OWNER TO lvl_user;

--
-- TOC entry 220 (class 1259 OID 16582)
-- Name: ProjectMember; Type: TABLE; Schema: public; Owner: lvl_user
--

CREATE TABLE public."ProjectMember" (
    id text NOT NULL,
    "userId" text NOT NULL,
    "projectId" text NOT NULL,
    "cargoId" text,
    "joinedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."ProjectMember" OWNER TO lvl_user;

--
-- TOC entry 221 (class 1259 OID 16835)
-- Name: Role; Type: TABLE; Schema: public; Owner: lvl_user
--

CREATE TABLE public."Role" (
    id text NOT NULL,
    name text NOT NULL,
    description text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Role" OWNER TO lvl_user;

--
-- TOC entry 216 (class 1259 OID 16407)
-- Name: User; Type: TABLE; Schema: public; Owner: lvl_user
--

CREATE TABLE public."User" (
    id text NOT NULL,
    email text NOT NULL,
    password text NOT NULL,
    "firstName" text NOT NULL,
    "lastName" text NOT NULL,
    "phoneNumber" text,
    "profileImage" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "companyId" text,
    "roleId" text
);


ALTER TABLE public."User" OWNER TO lvl_user;

--
-- TOC entry 215 (class 1259 OID 16387)
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: lvl_user
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO lvl_user;

--
-- TOC entry 3475 (class 0 OID 16574)
-- Dependencies: 219
-- Data for Name: Cargo; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

COPY public."Cargo" (id, name, description, "createdAt") FROM stdin;
cargo-001	Project Lead	Lidera el proyecto	2026-01-28 23:03:27.852
cargo-002	Backend Developer	Desarrollo backend	2026-01-28 23:03:27.852
cargo-003	Frontend Developer	Desarrollo frontend	2026-01-28 23:03:27.852
cargo-004	Full Stack Developer	Desarrollo completo	2026-01-28 23:03:27.852
cargo-005	UI/UX Designer	Diseño de interfaces	2026-01-28 23:03:27.852
cargo-006	QA Engineer	Control de calidad	2026-01-28 23:03:27.852
cargo-007	DevOps Engineer	Infraestructura y deployment	2026-01-28 23:03:27.852
\.


--
-- TOC entry 3474 (class 0 OID 16566)
-- Dependencies: 218
-- Data for Name: Company; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

COPY public."Company" (id, name, logo, address, phone, website, "createdAt", "updatedAt") FROM stdin;
comp-001	LVL Consulting	https://example.com/logos/lvl.png	Av. Arica 398, Barranca	+51980303121	https://lvlconsulting.com	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852
comp-002	TechCorp Solutions	https://example.com/logos/techcorp.png	Calle Innovación 456, Huacho	+51980303122	https://techcorp.com	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852
comp-003	Digital Ventures	\N	Boulevard 789, Supe	+51980303123	https://digitalventures.com	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852
\.


--
-- TOC entry 3473 (class 0 OID 16415)
-- Dependencies: 217
-- Data for Name: Project; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

COPY public."Project" (id, code, name, description, icon, status, "startDate", "endDate", category, "isShared", "createdAt", "updatedAt", "ownerId", "companyId") FROM stdin;
proj-001	LVL-001	App Mobile LVL	Aplicación móvil para gestión de proyectos internos	📱	EN_PROGRESO	2026-01-15 00:00:00	2026-06-30 00:00:00	Mobile Development	t	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	user-002	comp-001
proj-002	LVL-002	Portal Web Corporativo	Sitio web institucional de la empresa	🌐	EN_REVISION	2026-01-10 00:00:00	2026-03-15 00:00:00	Web Development	f	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	user-002	comp-001
proj-003	LVL-003	Sistema CRM	Sistema de gestión de relaciones con clientes	💼	PLANIFICACION	2026-02-01 00:00:00	2026-08-31 00:00:00	Business Software	f	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	user-001	comp-001
proj-004	TECH-001	E-commerce Platform	Plataforma de comercio electrónico escalable	🛒	EN_PROGRESO	2025-12-01 00:00:00	2026-05-31 00:00:00	E-commerce	t	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	user-005	comp-002
proj-005	TECH-002	API Gateway	Gateway unificado para microservicios	🔌	FINALIZADO	2025-10-01 00:00:00	2026-01-15 00:00:00	Backend Infrastructure	f	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	user-006	comp-002
proj-006	TECH-003	Dashboard Analytics	Dashboard de analytics en tiempo real	📊	CANCELADO	2025-11-01 00:00:00	\N	Data Analytics	f	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	user-005	comp-002
proj-007	DV-001	Blockchain Wallet	Wallet para criptomonedas	🔐	EN_PROGRESO	2026-01-20 00:00:00	2026-07-20 00:00:00	Blockchain	f	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	user-009	comp-003
\.


--
-- TOC entry 3476 (class 0 OID 16582)
-- Dependencies: 220
-- Data for Name: ProjectMember; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

COPY public."ProjectMember" (id, "userId", "projectId", "cargoId", "joinedAt") FROM stdin;
pm-001	user-002	proj-001	cargo-001	2026-01-28 23:03:27.852
pm-002	user-003	proj-001	cargo-004	2026-01-28 23:03:27.852
pm-003	user-004	proj-001	cargo-005	2026-01-28 23:03:27.852
pm-004	user-003	proj-002	cargo-003	2026-01-28 23:03:27.852
pm-005	user-005	proj-004	cargo-001	2026-01-28 23:03:27.852
pm-006	user-006	proj-004	cargo-002	2026-01-28 23:03:27.852
pm-007	user-007	proj-004	cargo-003	2026-01-28 23:03:27.852
pm-008	user-008	proj-004	cargo-006	2026-01-28 23:03:27.852
pm-009	user-006	proj-005	cargo-007	2026-01-28 23:03:27.852
pm-010	user-007	proj-005	cargo-002	2026-01-28 23:03:27.852
\.


--
-- TOC entry 3477 (class 0 OID 16835)
-- Dependencies: 221
-- Data for Name: Role; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

COPY public."Role" (id, name, description, "createdAt", "updatedAt") FROM stdin;
role-001	Administrador	Acceso total al sistema	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852
role-002	Project Manager	Gestiona proyectos y equipos	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852
role-003	Desarrollador	Desarrolla funcionalidades	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852
role-004	Diseñador	Diseña interfaces y experiencias	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852
role-005	QA Tester	Pruebas de calidad	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852
\.


--
-- TOC entry 3472 (class 0 OID 16407)
-- Dependencies: 216
-- Data for Name: User; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

COPY public."User" (id, email, password, "firstName", "lastName", "phoneNumber", "profileImage", "createdAt", "updatedAt", "companyId", "roleId") FROM stdin;
user-001	admin@lvl.com	$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.	Carlos	Sipan	+51980303113	\N	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	comp-001	role-001
user-002	manager@lvl.com	$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.	Yhamille	Asencio	+51980303114	\N	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	comp-001	role-002
user-003	developer@lvl.com	$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.	Alejandro	Rivera	+51980303115	\N	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	comp-001	role-003
user-004	designer@lvl.com	$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.	Valentina	Sipan	+51980303116	\N	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	comp-001	role-004
user-005	director@techcorp.com	$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.	Nicolas	Requena	+51980303117	\N	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	comp-002	role-001
user-006	dev1@techcorp.com	$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.	Rafael	Flores	+51980303118	\N	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	comp-002	role-003
user-007	dev2@techcorp.com	$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.	Diego	Go	+51980303119	\N	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	comp-002	role-003
user-008	qa@techcorp.com	$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.	Carmen	Castillo	+51980303101	\N	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	comp-002	role-005
user-009	ceo@digital.com	$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.	Miguel	Liberato	+51980303102	\N	2026-01-28 23:03:27.852	2026-01-28 23:03:27.852	comp-003	role-001
\.


--
-- TOC entry 3471 (class 0 OID 16387)
-- Dependencies: 215
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
49a3d832-4bce-4321-900f-5f603ba58fe1	9cf3d5442f0b0cd7641ab8b04fa81dd167e340b4369f2b5cfe647407f5d83a17	2026-01-26 21:12:12.514603+00	20260126211212_init	\N	\N	2026-01-26 21:12:12.487434+00	1
d7e2d3ba-9565-4889-9014-7b8b3fc450d6	ef08b2a2d49d80059e0d61184a24e0ba969e328bdb9a25fe5525f9fe48e98b00	2026-01-27 15:42:08.561346+00	20260127154208_prueba	\N	\N	2026-01-27 15:42:08.515062+00	1
c85f5db4-dc49-41b7-b890-add1678a8762	96334b1098143ee604d6a784a619b1a0ac93183774198bc2dc54fa2e75fface8	2026-01-28 01:45:59.155523+00	20260128014559_add_roles	\N	\N	2026-01-28 01:45:59.132091+00	1
fbc93511-0019-4c93-a677-f208b88e8057	40474cfcfd52bc1644d85be50d5b81d517126b1cdcd5c71bcb8b59643dd38d89	2026-01-28 16:13:44.223819+00	20260128161344_make_cargo_optional_in_project_member	\N	\N	2026-01-28 16:13:44.21184+00	1
\.


--
-- TOC entry 3312 (class 2606 OID 16581)
-- Name: Cargo Cargo_pkey; Type: CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."Cargo"
    ADD CONSTRAINT "Cargo_pkey" PRIMARY KEY (id);


--
-- TOC entry 3309 (class 2606 OID 16573)
-- Name: Company Company_pkey; Type: CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."Company"
    ADD CONSTRAINT "Company_pkey" PRIMARY KEY (id);


--
-- TOC entry 3314 (class 2606 OID 16589)
-- Name: ProjectMember ProjectMember_pkey; Type: CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."ProjectMember"
    ADD CONSTRAINT "ProjectMember_pkey" PRIMARY KEY (id);


--
-- TOC entry 3307 (class 2606 OID 16424)
-- Name: Project Project_pkey; Type: CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."Project"
    ADD CONSTRAINT "Project_pkey" PRIMARY KEY (id);


--
-- TOC entry 3320 (class 2606 OID 16842)
-- Name: Role Role_pkey; Type: CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."Role"
    ADD CONSTRAINT "Role_pkey" PRIMARY KEY (id);


--
-- TOC entry 3304 (class 2606 OID 16414)
-- Name: User User_pkey; Type: CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_pkey" PRIMARY KEY (id);


--
-- TOC entry 3301 (class 2606 OID 16395)
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 3310 (class 1259 OID 16590)
-- Name: Cargo_name_key; Type: INDEX; Schema: public; Owner: lvl_user
--

CREATE UNIQUE INDEX "Cargo_name_key" ON public."Cargo" USING btree (name);


--
-- TOC entry 3315 (class 1259 OID 16591)
-- Name: ProjectMember_projectId_idx; Type: INDEX; Schema: public; Owner: lvl_user
--

CREATE INDEX "ProjectMember_projectId_idx" ON public."ProjectMember" USING btree ("projectId");


--
-- TOC entry 3316 (class 1259 OID 16592)
-- Name: ProjectMember_userId_idx; Type: INDEX; Schema: public; Owner: lvl_user
--

CREATE INDEX "ProjectMember_userId_idx" ON public."ProjectMember" USING btree ("userId");


--
-- TOC entry 3317 (class 1259 OID 16593)
-- Name: ProjectMember_userId_projectId_key; Type: INDEX; Schema: public; Owner: lvl_user
--

CREATE UNIQUE INDEX "ProjectMember_userId_projectId_key" ON public."ProjectMember" USING btree ("userId", "projectId");


--
-- TOC entry 3305 (class 1259 OID 16433)
-- Name: Project_code_key; Type: INDEX; Schema: public; Owner: lvl_user
--

CREATE UNIQUE INDEX "Project_code_key" ON public."Project" USING btree (code);


--
-- TOC entry 3318 (class 1259 OID 16843)
-- Name: Role_name_key; Type: INDEX; Schema: public; Owner: lvl_user
--

CREATE UNIQUE INDEX "Role_name_key" ON public."Role" USING btree (name);


--
-- TOC entry 3302 (class 1259 OID 16432)
-- Name: User_email_key; Type: INDEX; Schema: public; Owner: lvl_user
--

CREATE UNIQUE INDEX "User_email_key" ON public."User" USING btree (email);


--
-- TOC entry 3325 (class 2606 OID 17093)
-- Name: ProjectMember ProjectMember_cargoId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."ProjectMember"
    ADD CONSTRAINT "ProjectMember_cargoId_fkey" FOREIGN KEY ("cargoId") REFERENCES public."Cargo"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- TOC entry 3326 (class 2606 OID 16609)
-- Name: ProjectMember ProjectMember_projectId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."ProjectMember"
    ADD CONSTRAINT "ProjectMember_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES public."Project"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 3327 (class 2606 OID 16604)
-- Name: ProjectMember ProjectMember_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."ProjectMember"
    ADD CONSTRAINT "ProjectMember_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 3323 (class 2606 OID 16599)
-- Name: Project Project_companyId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."Project"
    ADD CONSTRAINT "Project_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES public."Company"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- TOC entry 3324 (class 2606 OID 16435)
-- Name: Project Project_ownerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."Project"
    ADD CONSTRAINT "Project_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 3321 (class 2606 OID 16594)
-- Name: User User_companyId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES public."Company"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- TOC entry 3322 (class 2606 OID 16844)
-- Name: User User_roleId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: lvl_user
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_roleId_fkey" FOREIGN KEY ("roleId") REFERENCES public."Role"(id) ON UPDATE CASCADE ON DELETE SET NULL;


-- Completed on 2026-01-28 23:20:32 UTC

--
-- PostgreSQL database dump complete
--

