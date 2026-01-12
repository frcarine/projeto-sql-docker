CREATE TABLE marcas (
    id INTEGER PRIMARY KEY  AUTO_INCREMENT,
    nome VARCHAR (100) NOT NULL,
    site VARCHAR (100),
    telefone VARCHAR (15)

);

CREATE TABLE produtos (
    id INTEGER PRIMARY KEY  AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    preço REAL,
    estoque INTEGER DEFAULT 0
);
ALTER Table produtos ADD COLUMN id_marca INT NOT NULL;

ALTER TABLE produtos MODIFY COLUMN nome VARCHAR(150);

ALTER TABLE produtos ADD FOREIGN KEY (id_marca) REFERENCES marcas(id);

CREATE TABLE controle(
    id INTEGER PRIMARY KEY,
    data_entrada DATE

);

DROP TABLE controle;

CREATE INDEX idx_produdos_nome
ON produtos (nome);


INSERT INTO marcas
    (nome,site,telefone)
VALUES
    ('Apple', 'apple.com', '0800-761-0867'), 
    ('Dell', 'dell.com.br', '0800-970-3355'), 
    ('Herman Miller', 'hermanmiller.com.br', '(11) 3474-8043'),
    ('Shure', 'shure.com.br', '0800-970-3355');

INSERT INTO produtos

VALUES
    (15,'iPhone 15 Apple (128GB) - Preto', 4599.00, 50, 1),
    ('MacBook Air 15" M2 (8GB RAM , 512GB SSD) - Prateado', 8899.99, 23, 1),
    ('Notebook Inspiron 16 Plus', 10398.00, 300, 2),
    ('Cadeira Aeron - Grafite', 15540.00, 8, 3),
    ('Microfone MV7 USB', 2999.99, 70, 4),
    ('Microfone  USB', 2999.99, 70, 4),
    ('Microfone SM7B', 5579.99, 30, 4);

SELECT * FROM marcas WHERE id >2;
        
CREATE TABLE produtos_appel(
    nome VARCHAR(150) NOT NULL,
    estoque INTEGER DEFAULT 0
);

INSERT INTO produtos_appel
SELECT nome,estoque FROM produtos WHERE id_marca =1;

SELECT * FROM produtos_appel;

TRUNCATE TABLE produtos_appel ;

DROP TABLE produtos_appel;

UPDATE produtos
SET nome = 'Microfone SB689 Preto'
WHERE id = 14;

UPDATE produtos
SET estoque = estoque + 10
WHERE id_marca = 14;


DELETE FROM produtos
WHERE id = 14;

SELECT *
FROM produtos
WHERE estoque < 15
AND preço > 500;

SELECT *
FROM produtos
WHERE 
    nome LIKE 'Iphone%';

SELECT * 
FROM marcas;

SELECT *
FROM produtos
ORDER BY preço DESC
LIMIT 5;

CREATE TABLE clientes (
  id INTEGER PRIMARY KEY AUTO_INCREMENT, 
  nome VARCHAR(100) NOT NULL, 
  email VARCHAR(100) UNIQUE NOT NULL, 
  cidade VARCHAR(200), 
  data_nascimento DATE 
);

-- PEDIDOS
CREATE TABLE pedidos (
  id INTEGER PRIMARY KEY AUTO_INCREMENT,
  data_pedido DATE DEFAULT (NOW()),
  id_cliente INTEGER,
  valor_total REAL,
  FOREIGN KEY (id_cliente) REFERENCES clientes(id)
);

-- ITENS DO PEDIDO
CREATE TABLE itens_pedido (
  id_pedido INTEGER,
  id_produto INTEGER,
  quantidade INTEGER,
  preco_unitario REAL,
  FOREIGN KEY (id_pedido) REFERENCES pedidos(id), 
  FOREIGN KEY (id_produto) REFERENCES produtos(id), 
  PRIMARY KEY (id_pedido, id_produto)
);

INSERT INTO clientes (nome, email, cidade) VALUES
('João Pereira', 'joao@exemplo.com.br', 'Rio de Janeiro'),
('Ana Costa', 'ana@costa.com', 'São Paulo'),
('Carlos Souza', 'carlos@gmail.com', 'Belo Horizonte'),
('Vanessa Weber', 'vanessa@codigofonte.tv', 'São José dos Campos'),
('Gabriel Fróes', 'gabriel@codigofonte.tv', 'São José dos Campos');


INSERT INTO pedidos (id_cliente, valor_total) VALUES
(1, 5500.00),
(2, 2000.00);


INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(1, 9, 1, 4599.00),
(1, 10, 1, 8899.99),
(2, 9, 1, 4599.00);


SELECT clientes.nome, 
       pedidos.valor_total
FROM 
    clientes
    RIGHT JOIN pedidos ON
    clientes.id = pedidos.id_cliente;

SELECT
    cidade,
    COUNT(*) AS numero_clientes
FROM
    clientes
GROUP BY cidade;