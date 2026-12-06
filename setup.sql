--
-- PostgreSQL database dump
--

\restrict JFmUNgVaheQ4swc2Oq66ULUO6YtKfoNbysGCwJjkJGh5XjoGl4W6rw7WztYJepl

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: customers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customers (
    customer_id integer NOT NULL,
    customer_name character varying(100) NOT NULL,
    email character varying(150),
    city character varying(50),
    signup_date date
);


--
-- Name: order_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_items (
    order_item_id integer NOT NULL,
    order_id integer,
    product_id integer,
    quantity integer,
    unit_price numeric(10,2),
    CONSTRAINT order_items_quantity_check CHECK ((quantity > 0))
);


--
-- Name: orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    customer_id integer,
    order_date date NOT NULL,
    order_status character varying(30)
);


--
-- Name: payments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.payments (
    payment_id integer NOT NULL,
    order_id integer,
    payment_date date,
    amount numeric(10,2),
    payment_status character varying(30)
);


--
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    product_id integer NOT NULL,
    product_name character varying(100) NOT NULL,
    category character varying(50),
    list_price numeric(10,2)
);


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.customers (customer_id, customer_name, email, city, signup_date) FROM stdin;
1	Aarav Sharma	aarav@email.com	Bangalore	2024-01-10
2	Priya Das	priya@email.com	Kolkata	2024-02-15
3	Rahul Mehta	rahul@email.com	Mumbai	2024-03-20
4	Sneha Roy	\N	Kolkata	2024-04-05
5	Karan Patel	karan@email.com	Delhi	2024-04-18
6	Ananya Sen	ananya@email.com	\N	2024-05-12
7	Vikram Rao	vikram@email.com	Bangalore	2024-06-01
8	Neha Gupta	neha@email.com	Mumbai	2024-06-15
\.


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.order_items (order_item_id, order_id, product_id, quantity, unit_price) FROM stdin;
1	1001	101	2	799.00
2	1001	104	1	299.00
3	1002	102	1	2499.00
4	1002	106	2	999.00
5	1003	103	1	5999.00
6	1003	105	2	1499.00
7	1004	101	1	799.00
8	1005	104	3	299.00
9	1005	105	1	1499.00
10	1006	103	1	5999.00
11	1007	106	3	999.00
12	1008	102	1	2499.00
13	1008	101	1	799.00
14	1009	103	1	5999.00
15	1010	104	5	299.00
16	1012	105	2	1499.00
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.orders (order_id, customer_id, order_date, order_status) FROM stdin;
1001	1	2024-07-01	Delivered
1002	2	2024-07-02	Delivered
1003	1	2024-07-05	Delivered
1004	3	2024-07-08	Cancelled
1005	4	2024-07-10	Delivered
1006	5	2024-07-12	Pending
1007	6	2024-07-15	Delivered
1008	7	2024-07-18	Delivered
1009	8	2024-07-20	Delivered
1010	2	2024-07-22	Delivered
1011	3	2024-07-25	Pending
1012	5	2024-07-28	Delivered
\.


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.payments (payment_id, order_id, payment_date, amount, payment_status) FROM stdin;
501	1001	2024-07-01	1897.00	Completed
502	1002	2024-07-02	2499.00	Completed
503	1002	2024-07-02	1998.00	Completed
504	1003	2024-07-05	8997.00	Completed
505	1004	2024-07-08	799.00	Refunded
506	1005	2024-07-10	2396.00	Completed
507	1006	2024-07-12	\N	Pending
508	1007	2024-07-15	2997.00	Completed
509	1008	2024-07-18	3298.00	Completed
510	1009	2024-07-20	5999.00	Completed
511	1010	2024-07-22	1495.00	Completed
512	1011	2024-07-25	\N	Pending
513	1012	2024-07-28	2998.00	Completed
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.products (product_id, product_name, category, list_price) FROM stdin;
101	Wireless Mouse	Electronics	799.00
102	Mechanical Keyboard	Electronics	2499.00
103	Office Chair	Furniture	5999.00
104	Notebook Pack	Stationery	299.00
105	Desk Lamp	Furniture	1499.00
106	USB Hub	Electronics	999.00
\.


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (customer_id);


--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (payment_id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (product_id);


--
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(order_id);


--
-- Name: order_items order_items_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(product_id);


--
-- Name: orders orders_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(customer_id);


--
-- Name: payments payments_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(order_id);


--
-- PostgreSQL database dump complete
--

\unrestrict JFmUNgVaheQ4swc2Oq66ULUO6YtKfoNbysGCwJjkJGh5XjoGl4W6rw7WztYJepl

