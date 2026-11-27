--
-- PostgreSQL database dump
--

\restrict HxFlaxLuhLxTDvFITTDdblGcdSr1VQvwKpu5tLddCR6Bc5pzlBJxQ05IDTfhhFG

-- Dumped from database version 16.15
-- Dumped by pg_dump version 16.15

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
-- Data for Name: contents; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.contents (content_id, title, description, release_year, content_type, duration_mins, maturity_rating) FROM stdin;
1	Inception	A thief who steals corporate secrets through dream-sharing technology.	2010	MOVIE	148	PG-13
2	Stranger Things	Supernatural forces and secret government exploits in 1980s Hawkins.	2016	SERIES	\N	PG-13
3	Toy Story	A cowboy doll is profoundly threatened when a new spaceman toy arrives.	1995	MOVIE	81	G
4	Interstellar	Explorers travel through a wormhole in space to ensure humanity survival.	2014	MOVIE	169	PG-13
5	The Dark Knight	Batman faces the Joker, a criminal mastermind plunging Gotham into chaos.	2008	MOVIE	152	PG-13
6	Dark	A missing child sets four families on a frantic hunt across time loops.	2017	SERIES	\N	TV-MA
7	Breaking Bad	A chemistry teacher diagnosed with cancer turns to manufacturing meth.	2008	SERIES	\N	TV-MA
8	Inside Out	Personified emotions guide a young girl through a difficult life transition.	2015	MOVIE	95	PG
9	Planet Earth II	Wildlife documentary exploring how animals survive in diverse habitats.	2016	SERIES	\N	G
10	Dune: Part Two	Paul Atreides unites with the Fremen to avenge his family on Arrakis.	2024	MOVIE	166	PG-13
11	Money Heist	A criminal mastermind recruits eight thieves to execute an ambitious heist.	2017	SERIES	\N	TV-MA
12	Spider-Man: Into the Spider-Verse	Teen Miles Morales becomes the Spider-Man of his reality across dimensions.	2018	MOVIE	117	PG
\.


--
-- Data for Name: genres; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.genres (genre_id, name) FROM stdin;
1	Action
2	Sci-Fi
3	Drama
4	Animation
5	Thriller
6	Crime
7	Documentary
8	Mystery
9	Adventure
10	Family
\.


--
-- Data for Name: content_genres; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.content_genres (content_id, genre_id) FROM stdin;
1	1
1	2
1	5
2	2
2	3
2	5
2	8
3	4
3	9
3	10
4	2
4	3
4	9
5	1
5	3
5	6
6	2
6	5
6	8
7	3
7	5
7	6
8	3
8	4
8	10
9	7
9	10
10	1
10	2
10	9
11	1
11	5
11	6
12	1
12	4
12	9
\.


--
-- Data for Name: episodes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.episodes (episode_id, content_id, season_number, episode_number, title, duration_mins) FROM stdin;
1	2	1	1	Chapter One: The Vanishing of Will Byers	48
2	2	1	2	Chapter Two: The Weirdo on Maple Street	55
3	2	1	3	Chapter Three: Holly, Jolly	51
4	2	2	1	Chapter One: MADMAX	48
5	6	1	1	Secrets	51
6	6	1	2	Lies	44
7	6	2	1	Beginnings and Endings	53
8	7	1	1	Pilot	58
9	7	1	2	Cat's in the Bag...	48
10	7	5	14	Ozymandias	48
11	9	1	1	Islands	58
12	9	1	2	Mountains	59
13	11	1	1	Efectuar lo acordado	47
14	11	1	2	Imprudencias letales	41
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (user_id, email, password_hash, country, created_at) FROM stdin;
1	ahsan@example.com	$argon2id$v=19$m=65536,t=3,p=4$c2FsdDEyMzQ1Njc4$9f86d081884c7d659a2feaa0c55ad015	Pakistan	2026-11-27 14:26:43.953888+05
2	sara@example.com	$argon2id$v=19$m=65536,t=3,p=4$c2FsdDg3NjU0MzIx$4b227777d4dd1fc61c6f884f48641d02	Pakistan	2026-11-27 14:26:43.953888+05
3	ali@example.com	$argon2id$v=19$m=65536,t=3,p=4$c2FsdDExMjIzMzQ0$ef2d127de37b942baad06145e54b0c61	UAE	2026-11-27 14:26:43.953888+05
4	zainab.tariq@example.com	$argon2id$v=19$m=65536,t=3,p=4$c2FsdDU1NjY3Nzg4$7902699be42c8a8e46fbbb4501726517	Pakistan	2026-11-27 14:26:43.953888+05
5	omar.farooq@example.com	$argon2id$v=19$m=65536,t=3,p=4$c2FsdDk5MDAxMTIy$2c624232cdd221771294dfbb310aca00	UK	2026-11-27 14:26:43.953888+05
6	hamza.sheikh@example.com	$argon2id$v=19$m=65536,t=3,p=4$c2FsdDMzNDQ1NTY2$19581e27de7ced00ff1ce50b2047e7a5	Saudi Arabia	2026-11-27 14:26:43.953888+05
7	ayesha.khan@example.com	$argon2id$v=19$m=65536,t=3,p=4$c2FsdDc3ODg5OTAw$4a44dc15364204a80fe80e9039455cc1	Canada	2026-11-27 14:26:43.953888+05
8	bilal.ahmed@example.com	$argon2id$v=19$m=65536,t=3,p=4$c2FsdDIyMzM0NDU1$6b86b273ff34fce19d6b804eff5a3f57	USA	2026-11-27 14:26:43.953888+05
\.


--
-- Data for Name: profiles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.profiles (profile_id, user_id, name, is_kids, maturity_level) FROM stdin;
1	1	Ahsan	f	ALL
2	1	Kids Zone	t	PG
3	1	Guest	f	13+
4	2	Sara	f	ALL
5	2	Little Ayaan	t	PG
6	3	Ali	f	ALL
7	3	Family Room	f	16+
8	4	Zainab	f	ALL
9	6	Hamza	f	ALL
10	7	Ayesha	f	ALL
11	7	Junior	t	G
12	8	Bilal	f	ALL
\.


--
-- Data for Name: subscription_plans; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.subscription_plans (plan_id, name, price, max_resolution, max_screens) FROM stdin;
1	Basic	450.00	720p	1
2	Standard	800.00	1080p	2
3	Premium	1100.00	4K + HDR	4
4	Mobile	250.00	480p	1
\.


--
-- Data for Name: subscriptions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.subscriptions (sub_id, user_id, plan_id, start_date, end_date, status) FROM stdin;
1	1	3	2026-11-01	2026-12-01	ACTIVE
2	2	2	2026-11-10	2026-12-10	ACTIVE
3	3	1	2026-09-01	2026-10-01	EXPIRED
4	3	3	2026-11-05	2026-12-05	ACTIVE
5	4	4	2026-11-12	2026-12-12	ACTIVE
6	5	3	2026-10-15	2026-11-15	CANCELLED
7	6	2	2026-11-03	2026-12-03	ACTIVE
8	7	3	2026-11-18	2026-12-18	ACTIVE
9	8	1	2026-08-01	2026-09-01	EXPIRED
\.


--
-- Data for Name: watch_history; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.watch_history (history_id, profile_id, content_id, watched_seconds, is_completed, last_watched_at) FROM stdin;
1	1	1	4440	f	2026-11-27 14:26:43.953888+05
2	1	4	10140	t	2026-11-27 14:26:43.953888+05
3	1	5	9120	t	2026-11-27 14:26:43.953888+05
4	1	10	5400	f	2026-11-27 14:26:43.953888+05
5	2	3	2400	f	2026-11-27 14:26:43.953888+05
6	2	8	5700	t	2026-11-27 14:26:43.953888+05
7	2	12	7020	t	2026-11-27 14:26:43.953888+05
8	4	2	2880	t	2026-11-27 14:26:43.953888+05
9	4	7	3480	f	2026-11-27 14:26:43.953888+05
10	5	9	3480	t	2026-11-27 14:26:43.953888+05
11	6	11	2700	f	2026-11-27 14:26:43.953888+05
12	8	6	3120	f	2026-11-27 14:26:43.953888+05
13	9	5	9120	t	2026-11-27 14:26:43.953888+05
14	10	4	6000	f	2026-11-27 14:26:43.953888+05
\.


--
-- Data for Name: watchlist; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.watchlist (watchlist_id, profile_id, content_id, added_at) FROM stdin;
1	1	4	2026-11-27 14:26:43.953888+05
2	1	6	2026-11-27 14:26:43.953888+05
3	1	10	2026-11-27 14:26:43.953888+05
4	2	8	2026-11-27 14:26:43.953888+05
5	2	9	2026-11-27 14:26:43.953888+05
6	2	12	2026-11-27 14:26:43.953888+05
7	4	1	2026-11-27 14:26:43.953888+05
8	4	5	2026-11-27 14:26:43.953888+05
9	4	7	2026-11-27 14:26:43.953888+05
10	5	3	2026-11-27 14:26:43.953888+05
11	5	8	2026-11-27 14:26:43.953888+05
12	6	10	2026-11-27 14:26:43.953888+05
13	6	11	2026-11-27 14:26:43.953888+05
14	8	2	2026-11-27 14:26:43.953888+05
15	8	6	2026-11-27 14:26:43.953888+05
16	9	5	2026-11-27 14:26:43.953888+05
17	9	7	2026-11-27 14:26:43.953888+05
18	10	4	2026-11-27 14:26:43.953888+05
19	10	12	2026-11-27 14:26:43.953888+05
\.


--
-- Name: contents_content_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.contents_content_id_seq', 12, true);


--
-- Name: episodes_episode_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.episodes_episode_id_seq', 14, true);


--
-- Name: genres_genre_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.genres_genre_id_seq', 10, true);


--
-- Name: profiles_profile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.profiles_profile_id_seq', 12, true);


--
-- Name: subscription_plans_plan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.subscription_plans_plan_id_seq', 4, true);


--
-- Name: subscriptions_sub_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.subscriptions_sub_id_seq', 9, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_user_id_seq', 8, true);


--
-- Name: watch_history_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.watch_history_history_id_seq', 14, true);


--
-- Name: watchlist_watchlist_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.watchlist_watchlist_id_seq', 19, true);


--
-- PostgreSQL database dump complete
--

\unrestrict HxFlaxLuhLxTDvFITTDdblGcdSr1VQvwKpu5tLddCR6Bc5pzlBJxQ05IDTfhhFG

