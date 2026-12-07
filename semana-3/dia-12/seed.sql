-- Dia 12 – Banco de exemplo: loja
-- Rode inteiro no PostgreSQL. Ele apaga e recria as tabelas, então pode rodar de novo quando quiser.

DROP TABLE IF EXISTS itens_pedido, pedidos, produtos, categorias, clientes CASCADE;

CREATE TABLE clientes (
  id         SERIAL PRIMARY KEY,
  nome       VARCHAR(100) NOT NULL,
  email      VARCHAR(150) NOT NULL UNIQUE,
  cidade     VARCHAR(80),
  criado_em  TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE categorias (
  id    SERIAL PRIMARY KEY,
  nome  VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE produtos (
  id            SERIAL PRIMARY KEY,
  nome          VARCHAR(100) NOT NULL,
  preco         NUMERIC(10,2) NOT NULL CHECK (preco > 0),
  estoque       INT NOT NULL DEFAULT 0 CHECK (estoque >= 0),
  categoria_id  INT REFERENCES categorias(id)
);

CREATE TABLE pedidos (
  id          SERIAL PRIMARY KEY,
  cliente_id  INT NOT NULL REFERENCES clientes(id),
  data        DATE NOT NULL,
  status      VARCHAR(20) NOT NULL CHECK (status IN ('pendente', 'pago', 'enviado', 'cancelado'))
);

CREATE TABLE itens_pedido (
  pedido_id       INT NOT NULL REFERENCES pedidos(id) ON DELETE CASCADE,
  produto_id      INT NOT NULL REFERENCES produtos(id),
  quantidade      INT NOT NULL CHECK (quantidade > 0),
  preco_unitario  NUMERIC(10,2) NOT NULL,
  PRIMARY KEY (pedido_id, produto_id)
);

INSERT INTO clientes (nome, email, cidade) VALUES
  ('Ana Souza',      'ana@email.com',    'Porto Alegre'),
  ('Bruno Lima',     'bruno@email.com',  'Canoas'),
  ('Carla Mendes',   'carla@email.com',  'Porto Alegre'),
  ('Diego Rocha',    'diego@email.com',  'Torres'),
  ('Elisa Martins',  'elisa@email.com',  'Criciúma'),
  ('Felipe Costa',   'felipe@email.com', NULL);

INSERT INTO categorias (nome) VALUES
  ('Periféricos'), ('Monitores'), ('Áudio'), ('Cabos');

INSERT INTO produtos (nome, preco, estoque, categoria_id) VALUES
  ('Mouse sem fio',       89.90, 40, 1),
  ('Teclado mecânico',   349.00, 15, 1),
  ('Mousepad grande',     59.90, 60, 1),
  ('Monitor 24"',        899.00,  8, 2),
  ('Monitor 27" 4K',    2199.00,  3, 2),
  ('Headset gamer',      279.90, 20, 3),
  ('Caixa de som BT',    199.00,  0, 3),
  ('Webcam Full HD',     249.00, 12, NULL);

INSERT INTO pedidos (cliente_id, data, status) VALUES
  (1, '2026-10-05', 'enviado'),
  (1, '2026-11-12', 'pago'),
  (2, '2026-11-15', 'enviado'),
  (3, '2026-11-20', 'cancelado'),
  (3, '2026-12-01', 'pago'),
  (4, '2026-12-02', 'pendente'),
  (5, '2026-12-03', 'pago'),
  (1, '2026-12-04', 'pendente');

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES
  (1, 1, 2,   89.90),
  (1, 3, 1,   59.90),
  (2, 4, 1,  899.00),
  (3, 2, 1,  349.00),
  (3, 1, 1,   89.90),
  (4, 5, 1, 2199.00),
  (5, 6, 2,  279.90),
  (5, 3, 2,   59.90),
  (6, 2, 1,  329.00),
  (7, 4, 2,  899.00),
  (7, 1, 1,   89.90),
  (8, 6, 1,  279.90);
