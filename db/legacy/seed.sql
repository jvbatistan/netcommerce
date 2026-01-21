-- =========================================================================== --
-- CRIACAO DA TABELA ADMINISTRADOR --
-- Table: public.administrador
DROP TABLE IF EXISTS public.administrador CASCADE;
DROP SEQUENCE IF EXISTS administrador_id_seq;

CREATE SEQUENCE administrador_id_seq;

CREATE TABLE public.administrador
(
    id integer NOT NULL DEFAULT nextval('administrador_id_seq'::regclass),
    login character varying COLLATE pg_catalog."default" NOT NULL,
    email character varying COLLATE pg_catalog."default" NOT NULL,
    senha character varying COLLATE pg_catalog."default" NOT NULL,
    nome character varying COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT administrador_pkey PRIMARY KEY (id),
    CONSTRAINT administrador_login_key UNIQUE (login)

)
    WITH (
        OIDS = FALSE
        )
    TABLESPACE pg_default;

ALTER TABLE public.administrador
    OWNER to postgres;
-- =========================================================================== --
-- CRIACAO DA TABELA CLIENTE --
-- Table: public.cliente

DROP TABLE IF EXISTS public.cliente CASCADE;
DROP SEQUENCE IF EXISTS cliente_id_seq;

CREATE SEQUENCE cliente_id_seq;

CREATE TABLE public.cliente
(
    id integer NOT NULL DEFAULT nextval('cliente_id_seq'::regclass),
    login character varying COLLATE pg_catalog."default" NOT NULL,
    email character varying COLLATE pg_catalog."default" NOT NULL,
    senha character varying COLLATE pg_catalog."default" NOT NULL,
    nome character varying COLLATE pg_catalog."default" NOT NULL,
    endereco character varying COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT cliente_pkey PRIMARY KEY (id),
    CONSTRAINT cliente_login_key UNIQUE (login)

)
    WITH (
        OIDS = FALSE
        )
    TABLESPACE pg_default;

ALTER TABLE public.cliente
    OWNER to postgres;
-- =========================================================================== --
-- Table: public.compra

DROP TABLE IF EXISTS public.compra CASCADE;
DROP SEQUENCE IF EXISTS compra_id_seq;

CREATE SEQUENCE compra_id_seq;

CREATE TABLE public.compra
(
    id integer NOT NULL DEFAULT nextval('compra_id_seq'::regclass),
    data timestamp(4) without time zone NOT NULL,
    id_cliente integer NOT NULL,
    CONSTRAINT compra_pkey PRIMARY KEY (id),
    CONSTRAINT compra_id_cliente_fkey FOREIGN KEY (id_cliente)
        REFERENCES public.cliente (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
)
    WITH (
        OIDS = FALSE
        )
    TABLESPACE pg_default;

ALTER TABLE public.compra
    OWNER to postgres;
-- =========================================================================== --
-- CRIACAO DA TABELA PRODUTO --
-- Table: public.produto

DROP TABLE IF EXISTS public.produto CASCADE;
DROP SEQUENCE IF EXISTS produto_id_seq;

CREATE SEQUENCE produto_id_seq;

CREATE TABLE public.produto
(
    id integer NOT NULL DEFAULT nextval('produto_id_seq'::regclass),
    descricao character varying COLLATE pg_catalog."default" NOT NULL,
    quantidade integer NOT NULL,
    preco double precision NOT NULL,
    imagem character varying COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT produto_pkey PRIMARY KEY (id)
)
    WITH (
        OIDS = FALSE
        )
    TABLESPACE pg_default;

ALTER TABLE public.produto
    OWNER to postgres;
-- =========================================================================== --
-- CRIACAO DA TABELA CATEGORIA --
-- Table: public.categoria

DROP TABLE IF EXISTS public.categoria CASCADE;
DROP SEQUENCE IF EXISTS categoria_id_seq;

CREATE SEQUENCE categoria_id_seq;

CREATE TABLE public.categoria
(
    id integer NOT NULL DEFAULT nextval('categoria_id_seq'::regclass),
    descricao character varying COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT categoria_pkey PRIMARY KEY (id)
)
    WITH (
        OIDS = FALSE
        )
    TABLESPACE pg_default;

ALTER TABLE public.categoria
    OWNER to postgres;
-- =========================================================================== --
-- CRIACAO DA TABELA COMPRA_PRODUTO --
-- Table: public.compra_produto

DROP TABLE IF EXISTS public.compra_produto CASCADE;

CREATE TABLE public.compra_produto
(
    id_compra integer NOT NULL,
    id_produto integer NOT NULL,
    quantidade_produtos integer NOT NULL,
    CONSTRAINT compra_produto_pkey PRIMARY KEY (id_compra, id_produto),
    CONSTRAINT compra_produto_id_compra_fkey FOREIGN KEY (id_compra)
        REFERENCES public.compra (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    CONSTRAINT compra_produto_id_produto_fkey FOREIGN KEY (id_produto)
        REFERENCES public.produto (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
)
    WITH (
        OIDS = FALSE
        )
    TABLESPACE pg_default;

ALTER TABLE public.compra_produto
    OWNER to postgres;
-- =========================================================================== --
-- CRIACAO DA TABELA PRODUTO_CATEGORIA --
-- Table: public.produto_categoria

DROP TABLE IF EXISTS public.produto_categoria CASCADE;

CREATE TABLE public.produto_categoria
(
    id_produto integer NOT NULL,
    id_categoria integer NOT NULL,
    CONSTRAINT produto_categoria_pkey PRIMARY KEY (id_produto, id_categoria),
    CONSTRAINT produto_categoria_id_categoria_fkey FOREIGN KEY (id_categoria)
        REFERENCES public.categoria (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    CONSTRAINT produto_categoria_id_produto_fkey FOREIGN KEY (id_produto)
        REFERENCES public.produto (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
)
    WITH (
        OIDS = FALSE
        )
    TABLESPACE pg_default;

ALTER TABLE public.produto_categoria
    OWNER to postgres;
-- =========================================================================== --
-- INSERCAO ADMINISTRADOR --
INSERT INTO administrador VALUES (DEFAULT, 'admin', 'admin@example.com', 'admin123', 'Administrador');
-- =========================================================================== --
-- INSERCAO DE CLIENTES --
INSERT INTO cliente VALUES (DEFAULT, 'cliente1', 'cliente1@example.com', 'cliente1123', 'Cliente 1', 'Local 1');
INSERT INTO cliente VALUES (DEFAULT, 'cliente2', 'cliente2@example.com', 'cliente2123', 'Cliente 2', 'Local 2');
INSERT INTO cliente VALUES (DEFAULT, 'cliente3', 'cliente3@example.com', 'cliente3123', 'Cliente 3', 'Local 3');
-- =========================================================================== --
-- INSERCAO DOS PRODUTOS --
-- INFORMATICA --
INSERT INTO produto VALUES (DEFAULT, 'Notebook Lenovo Ideapad S145 8ª Intel Core I5 8GB 1TB HD 15,6" W10 Prata', 100, 2028.34, '/img/Produtos/p0.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Notebook Dell Inspiron I15-3567-A50P Intel Core i7 8GB 2TB Tela LED 15,6" Windows 10 - Preto', 100, 2699.39, '/img/Produtos/p1.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Notebook Essentials E30 Intel Core I3 4GB 1TB LED Full HD 15.6'' W10 Cinza Titânio - Samsung', 100, 1671.11, '/img/Produtos/p2.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Notebook Samsung Essentials E20 Intel Celeron 4GB 500GB Tela LED HD 15,6'' Windows 10 - Branco', 100, 1390.30, '/img/Produtos/p3.jpg');

INSERT INTO produto VALUES (DEFAULT, 'MacBook Air MQD32BZ/A com Intel Core i5 Dual Core 8GB 128GB SSD 13'' Prata - Apple', 100, 4358.21, '/img/Produtos/p4.png');
INSERT INTO produto VALUES (DEFAULT, 'MacBook MLHF2BZ/A Mac OS X El Capitan com Intel Core M 8GB 512GB Tela 12" Dourado - Apple', 100, 10299.99, '/img/Produtos/p5.jpg');
INSERT INTO produto VALUES (DEFAULT, 'MacBook de 12 polegadas, 512 GB', 100, 8531.10, '/img/Produtos/p6.jpg');
INSERT INTO produto VALUES (DEFAULT, 'MacBook Pro de 13 Polegadas 128GB - Cinza espacial - Apple', 0, 7559.10, '/img/Produtos/p7.jpg');

INSERT INTO produto VALUES (DEFAULT, 'Desktop All in One Dell Inspiron iOne-3477-M20 7ª Geração Intel Core i5 4GB 1TB 23.8', 100, 3099.99, '/img/Produtos/p8.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Desktop AIO 24V570-C.BJ31P1 Intel Core 7 i5 4GB 1TB LED 23,8 Windows 10 com TV Digital - LG', 100, 3599.99, '/img/Produtos/p9.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Desktop All in One 24V570-C.BJ21P1 Intel Core i3 4GB 1TB LED 23,8 Windows 10 com TV Digital - LG', 100, 2899.99, '/img/Produtos/p10.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Desktop AIO 22V280-L.BJ31P1 Intel Celeron Quad Core 4GB 500GB Full HD 21,5" W10 - LG', 100, 1700.00, '/img/Produtos/p11.jpg');

INSERT INTO produto VALUES (DEFAULT, 'Computador Com Monitor 25 LG Intel Core I5 7400 8Gb 1Tb Wifi Desktop', 100, 3313.8, '/img/Produtos/p12.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Computador Completo com Monitor 19.5" LED HDMI Intel Core I5 8gb Hd 1tb EasyPC Standard', 100, 1340.10, '/img/Produtos/p13.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Computador Desktop Icc Iv2341s Intel Core I3 3.20 Ghz 4gb Hd 500gb Hdmi Full Hd', 0, 717.42, '/img/Produtos/p14.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Computador Com Monitor 19.5" Led Corpc Intel Core I3 6gb Hd 500gb Wifi', 100, 1160.10, '/img/Produtos/p15.jpg');

INSERT INTO produto VALUES (DEFAULT, 'Computador Gamer Completo Com Monitor Full Hd 21.5" Intel Core I5 8gb Hd 500gb (nvidia Geforce Gt) Kit Gamer Com Mousepad Easypc Light', 100, 2090.00, '/img/Produtos/p16.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Computador Gamer Completo Easy PC Intel Core i5 (GeForce GTX 1050 Ti 4GB) 8GB HD 1TB Monitor LED 19.5"', 100, 2899.00, '/img/Produtos/p17.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Pc Gamer Intel Core I5 8gb Hd 1tb Geforce Gtx 1050 Ddr5 Com Monitor 21,5 Full Hd Easypc', 100, 2899.00, '/img/Produtos/p18.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Pc Gamer Completo Easypc Fullhd Intel Core I5 (geforce Gtx 1050 Ti 4gb) 8gb 1tb Monitor Led 21.5" 2ms Full Hd', 100, 3090.00, '/img/Produtos/p19.jpg');

INSERT INTO produto VALUES (DEFAULT, 'Kit Teclado Semi Mecânico Mouse Gamer Headset + Mouse Pad', 100, 98.91, '/img/Produtos/p20.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Kit Teclado (ABNT) + Mouse Óptico Slim sem fio - Bright', 100, 107.10, '/img/Produtos/p21.jpg');

INSERT INTO produto VALUES (DEFAULT, 'Mouse Gamer Deathadder Expert 6.400 DPI - Razer', 100, 242.10, '/img/Produtos/p22.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Mouse Wireless WM126 Preto - Dell', 100, 59.99, '/img/Produtos/p23.jpg');

INSERT INTO produto VALUES (DEFAULT, 'Monitor Gamer LED 24.5" 1ms 240hz Free-Sync AW2518HF - Alienware', 100, 2069.10, '/img/Produtos/p24.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Monitor Gamer LED 24" 1ms 144hz Full HD Freesync Widescreen Profissional G2460PF - AOC', 100, 1099.99, '/img/Produtos/p25.png');

-- CELULARES --
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Motorola Moto G7 Play 32GB Dual Chip Android Pie - 9.0 Tela 5.7" 1.8 GHz Octa-Core 4G Câmera 13MP - Indigo', 100, 701.10, '/img/Produtos/p26.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Samsung Galaxy M30 64GB Dual Chip Android 9.0 Tela 6.4" Octa-Core 4G Câmera 13MP +5MP+5MP - Preto', 100, 1148.99, '/img/Produtos/p27.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Motorola Moto G7 Play 32GB Dual Chip Android Pie - 9.0 Tela 5.7" 1.8 GHz Octa-Core 4G Câmera 13MP - Ouro', 100, 664.05, '/img/Produtos/p28.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Samsung Galaxy A10 32GB Dual Chip Android 9.0 Tela 6.2" Octa-Core 4G Câmera 13MP - Vermelho', 100, 615.12, '/img/Produtos/p29.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Samsung Galaxy A30 64GB Dual Chip Android 9.0 Tela 6.4" Octa-Core 4G Câmera 16MP + 5MP - Preto', 100, 959.20, '/img/Produtos/p30.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Samsung Galaxy M10 32GB Dual Chip Android 9.0 Tela 6,2" Octa-Core 4G Câmera 13+5MP - Azul', 0, 699.00, '/img/Produtos/p31.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Samsung Galaxy A30 64GB Dual Chip Android 9.0 Tela 6.4" Octa-Core 4G Câmera 16MP + 5MP - Azul', 100, 959.20, '/img/Produtos/p32.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Motorola One 64GB Dual Chip Android Oreo 8.1 Tela 5.9" 2.0 GHz Octa-Core Qualcomm 4G Câmera 13 + 2MP (Dual Traseira) - Branco', 100, 879.20, '/img/Produtos/p33.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Samsung Galaxy S9 Dual Chip Android 8.0 Tela 5.8" Octa-Core 2.8GHz 128GB 4G Câmera 12MP - Preto', 100, 1935.12, '/img/Produtos/p34.png');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone LG K11+ 32GB Dual Chip Android 7.1.2 Tela 5.3" Octa Core 1.5 Ghz 4G Câmera 13MP - Preto', 100, 599.00, '/img/Produtos/p35.jpg');

INSERT INTO produto VALUES (DEFAULT, 'iPhone 8 64GB Cinza Espacial Tela 4.7" IOS 4G Câmera 12MP - Apple', 100, 2463.12, '/img/Produtos/p36.png');
INSERT INTO produto VALUES (DEFAULT, 'iPhone 8 64GB Dourado Tela 4.7" IOS 4G Câmera 12MP - Apple', 100, 2463.12, '/img/Produtos/p37.png');
INSERT INTO produto VALUES (DEFAULT, 'iPhone 7 Plus 32GB Ouro Rosa Tela Retina HD 5,5" 3D Touch Câmera Dupla de 12MP - Apple', 100, 3343.12, '/img/Produtos/p38.jpg');
INSERT INTO produto VALUES (DEFAULT, 'iPhone 6s 32GB Prata Tela Retina HD 4,7" 3D Touch Câmera 12MP - Apple', 0, 1870.11, '/img/Produtos/p39.png');
INSERT INTO produto VALUES (DEFAULT, 'iPhone Xr 64GB Azul IOS12 4G + Wi-fi Câmera 12MP - Apple', 100, 3783.12, '/img/Produtos/p40.jpg');

INSERT INTO produto VALUES (DEFAULT, 'Smartphone Asus Zenfone Max Pro (M1) 32GB Dual Chip Android Oreo Tela 6" Qualcomm Snapdragon SDM636 4G Câmera 13 + 5MP (Dual Traseira) - Preto', 100, 1149.00, '/img/Produtos/p41.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Asus Zenfone 5 128GB Dual Chip Android Oreo Tela 6.2" Snapdragon 636 Octacore 4G Câmera 12MP + 8MP (Dual Traseira) 3300mAh - Prata', 100, 1899.00, '/img/Produtos/p42.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Asus Zenfone Max Pro (M1) 32GB Dual Chip Android Oreo Tela 6" Qualcomm Snapdragon SDM636 4G Câmera 13 + 5MP (Dual Traseira) - Prata', 100, 719.10, '/img/Produtos/p43.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Asus Zenfone 5z 6GB 128GB Dual Chip Android Oreo Tela 6.2" Snapdragon 845 Octacore 4G Câmera 12MP + 8MP (Dual Traseira) 3300mAh - Preto', 100, 2696.30, '/img/Produtos/p44.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Smartphone Asus Zenfone 4 Dual Chip Android 7 Tela 5.5" 64GB 4G Wi-Fi Câmera Dual Traseira 12 + 8MP Câmera Frontal 8MP - Verde', 100, 3044.99, '/img/Produtos/p45.png');

-- GAMES --
INSERT INTO produto VALUES (DEFAULT, 'Game FIFA 19 - PS4', 100, 39.89, '/img/Produtos/p46.png');
INSERT INTO produto VALUES (DEFAULT, 'Game FIFA 19 - XBOX 360', 100, 134.99, '/img/Produtos/p47.png');
INSERT INTO produto VALUES (DEFAULT, 'Game God Of War - PS4', 100, 79.99, '/img/Produtos/p48.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Game - Assassins Creed Odyssey Br Ed. Limitada - PS4', 100, 152.99, '/img/Produtos/p49.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Game - Marvel''s Spider-Man - Game Of The Year - PS4', 100, 131.85, '/img/Produtos/p50.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Game - FIFA 20 Edição dos Campeões - PS4', 100, 286.96, '/img/Produtos/p51.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Game Fifa 20 Standard Edition - XBOX ONE', 100, 179.01, '/img/Produtos/p52.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Game EFootball PES 2020 - Xbox One', 100, 139.41, '/img/Produtos/p53.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Game - Death Stranding Edition - PS4', 100, 199.99, '/img/Produtos/p54.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Game Mortal Kombat 11 Br - PS4', 100, 123.11, '/img/Produtos/p55.jpg');

INSERT INTO produto VALUES (DEFAULT, 'Console Playstation 4 Pro 1 TB + Controle Wireless DualShock 4', 100, 2428.20, '/img/Produtos/p56.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Videogame Playstation 3 Super Slim 2 controles', 100, 953.10, '/img/Produtos/p57.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Console Xbox One S De 500gb Microsoft 1681 Rb Bivolt - Branco', 100, 1437.99, '/img/Produtos/p58.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Xbox 360 Slim + 1 Jogo', 100, 710.10, '/img/Produtos/p59.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Nintendo Switch 32gb Neon', 100, 1844.10, '/img/Produtos/p60.jpg');

INSERT INTO produto VALUES (DEFAULT, 'The Legend Of Zelda: Link''s Awakening - Switch', 100, 257.40, '/img/Produtos/p61.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Super Mario Odyssey - Switch', 100, 260.82, '/img/Produtos/p62.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Sonic Unleashed - Xbox 360', 0, 107.91, '/img/Produtos/p63.jpg');
INSERT INTO produto VALUES (DEFAULT, 'X360 Nba 2k18 X360 Nba 2k18', 100, 172.46, '/img/Produtos/p64.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Jogo Subnautica Xbox One', 100, 184.89, '/img/Produtos/p65.jpg');

INSERT INTO produto VALUES (DEFAULT, 'Jogo Carmageddon Max Damage Xbox One', 100, 141.54, '/img/Produtos/p66.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Xbone Kingdom Hearts 3 Xbone', 100, 361.46, '/img/Produtos/p67.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Minecraft Story Mode: The Complete Adventure - PS3', 100, 162.00, '/img/Produtos/p68.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Disney Infinity 1.0 Starter Pack Kit Inicial Ps3', 100, 287.99, '/img/Produtos/p69.jpg');
INSERT INTO produto VALUES (DEFAULT, 'Awesomenauts Assemble! - Ps4', 100, 69.90, '/img/Produtos/p70.jpg');

-- INSERCAO DAS CATEGORIAS --
-- CELULARES --
INSERT INTO categoria VALUES (DEFAULT, 'Celulares');
-- GAMES --
INSERT INTO categoria VALUES (DEFAULT, 'Games');
-- INFORMATICA --
INSERT INTO categoria VALUES (DEFAULT, 'Informática');

-- LINKAGEM DAS CATEGORIAS NOS PRODUTOS --
-- INFORMATICA --
INSERT INTO produto_categoria VALUES(1, 3);
INSERT INTO produto_categoria VALUES(2, 3);
INSERT INTO produto_categoria VALUES(3, 3);
INSERT INTO produto_categoria VALUES(4, 3);
INSERT INTO produto_categoria VALUES(5, 3);
INSERT INTO produto_categoria VALUES(6, 3);
INSERT INTO produto_categoria VALUES(7, 3);
INSERT INTO produto_categoria VALUES(8, 3);
INSERT INTO produto_categoria VALUES(9, 3);
INSERT INTO produto_categoria VALUES(10, 3);
INSERT INTO produto_categoria VALUES(11, 3);
INSERT INTO produto_categoria VALUES(12, 3);
INSERT INTO produto_categoria VALUES(13, 3);
INSERT INTO produto_categoria VALUES(14, 3);
INSERT INTO produto_categoria VALUES(15, 3);
INSERT INTO produto_categoria VALUES(16, 3);

INSERT INTO produto_categoria VALUES(17, 3);
INSERT INTO produto_categoria VALUES(17, 2);
INSERT INTO produto_categoria VALUES(18, 3);
INSERT INTO produto_categoria VALUES(18, 2);
INSERT INTO produto_categoria VALUES(19, 3);
INSERT INTO produto_categoria VALUES(19, 2);
INSERT INTO produto_categoria VALUES(20, 3);
INSERT INTO produto_categoria VALUES(20, 2);

INSERT INTO produto_categoria VALUES(21, 3);
INSERT INTO produto_categoria VALUES(21, 2);

INSERT INTO produto_categoria VALUES(22, 3);

INSERT INTO produto_categoria VALUES(23, 3);
INSERT INTO produto_categoria VALUES(23, 2);

INSERT INTO produto_categoria VALUES(24, 3);

INSERT INTO produto_categoria VALUES(25, 3);
INSERT INTO produto_categoria VALUES(25, 2);
INSERT INTO produto_categoria VALUES(26, 3);
INSERT INTO produto_categoria VALUES(26, 2);

-- CELULARES --
INSERT INTO produto_categoria VALUES(27, 1);
INSERT INTO produto_categoria VALUES(28, 1);
INSERT INTO produto_categoria VALUES(29, 1);
INSERT INTO produto_categoria VALUES(30, 1);
INSERT INTO produto_categoria VALUES(31, 1);

INSERT INTO produto_categoria VALUES(32, 1);
INSERT INTO produto_categoria VALUES(33, 1);
INSERT INTO produto_categoria VALUES(34, 1);
INSERT INTO produto_categoria VALUES(35, 1);
INSERT INTO produto_categoria VALUES(36, 1);

INSERT INTO produto_categoria VALUES(37, 1);
INSERT INTO produto_categoria VALUES(38, 1);
INSERT INTO produto_categoria VALUES(39, 1);
INSERT INTO produto_categoria VALUES(40, 1);
INSERT INTO produto_categoria VALUES(41, 1);

INSERT INTO produto_categoria VALUES(42, 1);
INSERT INTO produto_categoria VALUES(43, 1);
INSERT INTO produto_categoria VALUES(44, 1);
INSERT INTO produto_categoria VALUES(45, 1);
INSERT INTO produto_categoria VALUES(46, 1);

-- GAMES --
INSERT INTO produto_categoria VALUES(47, 2);
INSERT INTO produto_categoria VALUES(48, 2);
INSERT INTO produto_categoria VALUES(49, 2);
INSERT INTO produto_categoria VALUES(50, 2);
INSERT INTO produto_categoria VALUES(51, 2);
INSERT INTO produto_categoria VALUES(52, 2);
INSERT INTO produto_categoria VALUES(53, 2);
INSERT INTO produto_categoria VALUES(54, 2);
INSERT INTO produto_categoria VALUES(55, 2);
INSERT INTO produto_categoria VALUES(56, 2);
INSERT INTO produto_categoria VALUES(57, 2);
INSERT INTO produto_categoria VALUES(58, 2);
INSERT INTO produto_categoria VALUES(59, 2);
INSERT INTO produto_categoria VALUES(60, 2);
INSERT INTO produto_categoria VALUES(61, 2);
INSERT INTO produto_categoria VALUES(62, 2);
INSERT INTO produto_categoria VALUES(63, 2);
INSERT INTO produto_categoria VALUES(64, 2);
INSERT INTO produto_categoria VALUES(65, 2);
INSERT INTO produto_categoria VALUES(66, 2);
INSERT INTO produto_categoria VALUES(67, 2);
INSERT INTO produto_categoria VALUES(68, 2);
INSERT INTO produto_categoria VALUES(69, 2);
INSERT INTO produto_categoria VALUES(70, 2);
INSERT INTO produto_categoria VALUES(71, 2);
-- =========================================================================== --