--
-- PostgreSQL database dump
--

-- Dumped from database version 16.11
-- Dumped by pg_dump version 16.9

-- Started on 2026-01-28 23:14:39 UTC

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
-- TOC entry 3475 (class 0 OID 16574)
-- Dependencies: 219
-- Data for Name: Cargo; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

INSERT INTO public."Cargo" VALUES ('cargo-001', 'Project Lead', 'Lidera el proyecto', '2026-01-28 23:03:27.852');
INSERT INTO public."Cargo" VALUES ('cargo-002', 'Backend Developer', 'Desarrollo backend', '2026-01-28 23:03:27.852');
INSERT INTO public."Cargo" VALUES ('cargo-003', 'Frontend Developer', 'Desarrollo frontend', '2026-01-28 23:03:27.852');
INSERT INTO public."Cargo" VALUES ('cargo-004', 'Full Stack Developer', 'Desarrollo completo', '2026-01-28 23:03:27.852');
INSERT INTO public."Cargo" VALUES ('cargo-005', 'UI/UX Designer', 'Diseño de interfaces', '2026-01-28 23:03:27.852');
INSERT INTO public."Cargo" VALUES ('cargo-006', 'QA Engineer', 'Control de calidad', '2026-01-28 23:03:27.852');
INSERT INTO public."Cargo" VALUES ('cargo-007', 'DevOps Engineer', 'Infraestructura y deployment', '2026-01-28 23:03:27.852');


--
-- TOC entry 3474 (class 0 OID 16566)
-- Dependencies: 218
-- Data for Name: Company; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

INSERT INTO public."Company" VALUES ('comp-001', 'LVL Consulting', 'https://example.com/logos/lvl.png', 'Av. Arica 398, Barranca', '+51980303121', 'https://lvlconsulting.com', '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852');
INSERT INTO public."Company" VALUES ('comp-002', 'TechCorp Solutions', 'https://example.com/logos/techcorp.png', 'Calle Innovación 456, Huacho', '+51980303122', 'https://techcorp.com', '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852');
INSERT INTO public."Company" VALUES ('comp-003', 'Digital Ventures', NULL, 'Boulevard 789, Supe', '+51980303123', 'https://digitalventures.com', '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852');


--
-- TOC entry 3473 (class 0 OID 16415)
-- Dependencies: 217
-- Data for Name: Project; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

INSERT INTO public."Project" VALUES ('proj-001', 'LVL-001', 'App Mobile LVL', 'Aplicación móvil para gestión de proyectos internos', '📱', 'EN_PROGRESO', '2026-01-15 00:00:00', '2026-06-30 00:00:00', 'Mobile Development', true, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'user-002', 'comp-001');
INSERT INTO public."Project" VALUES ('proj-002', 'LVL-002', 'Portal Web Corporativo', 'Sitio web institucional de la empresa', '🌐', 'EN_REVISION', '2026-01-10 00:00:00', '2026-03-15 00:00:00', 'Web Development', false, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'user-002', 'comp-001');
INSERT INTO public."Project" VALUES ('proj-003', 'LVL-003', 'Sistema CRM', 'Sistema de gestión de relaciones con clientes', '💼', 'PLANIFICACION', '2026-02-01 00:00:00', '2026-08-31 00:00:00', 'Business Software', false, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'user-001', 'comp-001');
INSERT INTO public."Project" VALUES ('proj-004', 'TECH-001', 'E-commerce Platform', 'Plataforma de comercio electrónico escalable', '🛒', 'EN_PROGRESO', '2025-12-01 00:00:00', '2026-05-31 00:00:00', 'E-commerce', true, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'user-005', 'comp-002');
INSERT INTO public."Project" VALUES ('proj-005', 'TECH-002', 'API Gateway', 'Gateway unificado para microservicios', '🔌', 'FINALIZADO', '2025-10-01 00:00:00', '2026-01-15 00:00:00', 'Backend Infrastructure', false, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'user-006', 'comp-002');
INSERT INTO public."Project" VALUES ('proj-006', 'TECH-003', 'Dashboard Analytics', 'Dashboard de analytics en tiempo real', '📊', 'CANCELADO', '2025-11-01 00:00:00', NULL, 'Data Analytics', false, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'user-005', 'comp-002');
INSERT INTO public."Project" VALUES ('proj-007', 'DV-001', 'Blockchain Wallet', 'Wallet para criptomonedas', '🔐', 'EN_PROGRESO', '2026-01-20 00:00:00', '2026-07-20 00:00:00', 'Blockchain', false, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'user-009', 'comp-003');


--
-- TOC entry 3476 (class 0 OID 16582)
-- Dependencies: 220
-- Data for Name: ProjectMember; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

INSERT INTO public."ProjectMember" VALUES ('pm-001', 'user-002', 'proj-001', 'cargo-001', '2026-01-28 23:03:27.852');
INSERT INTO public."ProjectMember" VALUES ('pm-002', 'user-003', 'proj-001', 'cargo-004', '2026-01-28 23:03:27.852');
INSERT INTO public."ProjectMember" VALUES ('pm-003', 'user-004', 'proj-001', 'cargo-005', '2026-01-28 23:03:27.852');
INSERT INTO public."ProjectMember" VALUES ('pm-004', 'user-003', 'proj-002', 'cargo-003', '2026-01-28 23:03:27.852');
INSERT INTO public."ProjectMember" VALUES ('pm-005', 'user-005', 'proj-004', 'cargo-001', '2026-01-28 23:03:27.852');
INSERT INTO public."ProjectMember" VALUES ('pm-006', 'user-006', 'proj-004', 'cargo-002', '2026-01-28 23:03:27.852');
INSERT INTO public."ProjectMember" VALUES ('pm-007', 'user-007', 'proj-004', 'cargo-003', '2026-01-28 23:03:27.852');
INSERT INTO public."ProjectMember" VALUES ('pm-008', 'user-008', 'proj-004', 'cargo-006', '2026-01-28 23:03:27.852');
INSERT INTO public."ProjectMember" VALUES ('pm-009', 'user-006', 'proj-005', 'cargo-007', '2026-01-28 23:03:27.852');
INSERT INTO public."ProjectMember" VALUES ('pm-010', 'user-007', 'proj-005', 'cargo-002', '2026-01-28 23:03:27.852');


--
-- TOC entry 3477 (class 0 OID 16835)
-- Dependencies: 221
-- Data for Name: Role; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

INSERT INTO public."Role" VALUES ('role-001', 'Administrador', 'Acceso total al sistema', '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852');
INSERT INTO public."Role" VALUES ('role-002', 'Project Manager', 'Gestiona proyectos y equipos', '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852');
INSERT INTO public."Role" VALUES ('role-003', 'Desarrollador', 'Desarrolla funcionalidades', '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852');
INSERT INTO public."Role" VALUES ('role-004', 'Diseñador', 'Diseña interfaces y experiencias', '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852');
INSERT INTO public."Role" VALUES ('role-005', 'QA Tester', 'Pruebas de calidad', '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852');


--
-- TOC entry 3472 (class 0 OID 16407)
-- Dependencies: 216
-- Data for Name: User; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

INSERT INTO public."User" VALUES ('user-001', 'admin@lvl.com', '$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.', 'Carlos', 'Sipan', '+51980303113', NULL, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'comp-001', 'role-001');
INSERT INTO public."User" VALUES ('user-002', 'manager@lvl.com', '$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.', 'Yhamille', 'Asencio', '+51980303114', NULL, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'comp-001', 'role-002');
INSERT INTO public."User" VALUES ('user-003', 'developer@lvl.com', '$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.', 'Alejandro', 'Rivera', '+51980303115', NULL, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'comp-001', 'role-003');
INSERT INTO public."User" VALUES ('user-004', 'designer@lvl.com', '$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.', 'Valentina', 'Sipan', '+51980303116', NULL, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'comp-001', 'role-004');
INSERT INTO public."User" VALUES ('user-005', 'director@techcorp.com', '$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.', 'Nicolas', 'Requena', '+51980303117', NULL, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'comp-002', 'role-001');
INSERT INTO public."User" VALUES ('user-006', 'dev1@techcorp.com', '$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.', 'Rafael', 'Flores', '+51980303118', NULL, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'comp-002', 'role-003');
INSERT INTO public."User" VALUES ('user-007', 'dev2@techcorp.com', '$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.', 'Diego', 'Go', '+51980303119', NULL, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'comp-002', 'role-003');
INSERT INTO public."User" VALUES ('user-008', 'qa@techcorp.com', '$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.', 'Carmen', 'Castillo', '+51980303101', NULL, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'comp-002', 'role-005');
INSERT INTO public."User" VALUES ('user-009', 'ceo@digital.com', '$2b$10$Z7xENQQg4.R2hS54L2gtLOIW53Lc2OeIfRSeMQoqvP9fVlUrJTXr.', 'Miguel', 'Liberato', '+51980303102', NULL, '2026-01-28 23:03:27.852', '2026-01-28 23:03:27.852', 'comp-003', 'role-001');


--
-- TOC entry 3471 (class 0 OID 16387)
-- Dependencies: 215
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: lvl_user
--

INSERT INTO public._prisma_migrations VALUES ('49a3d832-4bce-4321-900f-5f603ba58fe1', '9cf3d5442f0b0cd7641ab8b04fa81dd167e340b4369f2b5cfe647407f5d83a17', '2026-01-26 21:12:12.514603+00', '20260126211212_init', NULL, NULL, '2026-01-26 21:12:12.487434+00', 1);
INSERT INTO public._prisma_migrations VALUES ('d7e2d3ba-9565-4889-9014-7b8b3fc450d6', 'ef08b2a2d49d80059e0d61184a24e0ba969e328bdb9a25fe5525f9fe48e98b00', '2026-01-27 15:42:08.561346+00', '20260127154208_prueba', NULL, NULL, '2026-01-27 15:42:08.515062+00', 1);
INSERT INTO public._prisma_migrations VALUES ('c85f5db4-dc49-41b7-b890-add1678a8762', '96334b1098143ee604d6a784a619b1a0ac93183774198bc2dc54fa2e75fface8', '2026-01-28 01:45:59.155523+00', '20260128014559_add_roles', NULL, NULL, '2026-01-28 01:45:59.132091+00', 1);
INSERT INTO public._prisma_migrations VALUES ('fbc93511-0019-4c93-a677-f208b88e8057', '40474cfcfd52bc1644d85be50d5b81d517126b1cdcd5c71bcb8b59643dd38d89', '2026-01-28 16:13:44.223819+00', '20260128161344_make_cargo_optional_in_project_member', NULL, NULL, '2026-01-28 16:13:44.21184+00', 1);


-- Completed on 2026-01-28 23:14:40 UTC

--
-- PostgreSQL database dump complete
--

