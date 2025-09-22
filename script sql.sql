

Banco de dados MySQL
DDL das tabelas, PK/FK, índices e sequencial

-- Criação do schema (ajuste o nome se preferir)
CREATE DATABASE IF NOT EXISTS vendas DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE vendas;

-- Tabela de clientes
CREATE TABLE IF NOT EXISTS clientes (
  codigo INT NOT NULL,
  nome VARCHAR(120) NOT NULL,
  cidade VARCHAR(80) NOT NULL,
  uf CHAR(2) NOT NULL,
  PRIMARY KEY (codigo),
  KEY idx_clientes_nome (nome),
  KEY idx_clientes_cidade (cidade, uf)
) ENGINE=InnoDB;

-- Tabela de produtos
CREATE TABLE IF NOT EXISTS produtos (
  codigo INT NOT NULL,
  descricao VARCHAR(200) NOT NULL,
  preco_venda DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (codigo),
  KEY idx_produtos_descricao (descricao)
) ENGINE=InnoDB;

-- Tabela de pedidos (dados gerais)
-- Numero sequencial crescente via AUTO_INCREMENT (PK = numero_pedido)
CREATE TABLE IF NOT EXISTS pedidos (
  numero_pedido INT NOT NULL AUTO_INCREMENT,
  data_emissao DATETIME NOT NULL,
  codigo_cliente INT NOT NULL,
  valor_total DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (numero_pedido),
  KEY idx_pedidos_cliente (codigo_cliente),
  KEY idx_pedidos_data (data_emissao),
  CONSTRAINT fk_pedidos_cliente
    FOREIGN KEY (codigo_cliente) REFERENCES clientes(codigo)
    ON UPDATE RESTRICT ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Tabela de itens do pedido
-- PK = autoincrem, permite repetição de produtos no mesmo pedido
CREATE TABLE IF NOT EXISTS pedidos_itens (
  autoincrem BIGINT NOT NULL AUTO_INCREMENT,
  numero_pedido INT NOT NULL,
  codigo_produto INT NOT NULL,
  quantidade DECIMAL(12,3) NOT NULL,
  valor_unitario DECIMAL(12,2) NOT NULL,
  valor_total DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (autoincrem),
  KEY idx_itens_pedido (numero_pedido),
  KEY idx_itens_produto (codigo_produto),
  CONSTRAINT fk_itens_pedido
    FOREIGN KEY (numero_pedido) REFERENCES pedidos(numero_pedido)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_itens_produto
    FOREIGN KEY (codigo_produto) REFERENCES produtos(codigo)
    ON UPDATE RESTRICT ON DELETE RESTRICT
) ENGINE=InnoDB;

USE vendas;

-- Clientes (20+)
INSERT INTO clientes (codigo, nome, cidade, uf) VALUES
(1,'Mercado Boa Compra','Canoas','RS'),
(2,'Restaurante Sabor & Arte','Porto Alegre','RS'),
(3,'Padaria Trigo Fino','Canoas','RS'),
(4,'Loja SuperTec','Novo Hamburgo','RS'),
(5,'Café Central','São Leopoldo','RS'),
(6,'Constrular Materiais','Cachoeirinha','RS'),
(7,'Boutique Flor do Vale','Gramado','RS'),
(8,'Auto Peças RS','Canoas','RS'),
(9,'Pet Feliz','Porto Alegre','RS'),
(10,'Paper Office','Canoas','RS'),
(11,'Mundo Kids','São Leopoldo','RS'),
(12,'Fit Store','Porto Alegre','RS'),
(13,'Empório da Serra','Gramado','RS'),
(14,'Villa Moda','Caxias do Sul','RS'),
(15,'Rei das Ferramentas','Sapucaia do Sul','RS'),
(16,'Vale Verde Hortifruti','Canoas','RS'),
(17,'Top Eletro','Porto Alegre','RS'),
(18,'Studio Criativo','Novo Hamburgo','RS'),
(19,'Bebidas do Sul','Canoas','RS'),
(20,'Cantinho do Queijo','Bento Gonçalves','RS'),
(21,'Livraria Saber','Canoas','RS');

-- Produtos (20+)
INSERT INTO produtos (codigo, descricao, preco_venda) VALUES
(1001,'Arroz Tipo 1 5kg',23.90),
(1002,'Feijão Preto 1kg',8.50),
(1003,'Café Torrado 500g',17.90),
(1004,'Açúcar Refinado 1kg',4.20),
(1005,'Leite Integral 1L',4.80),
(1006,'Óleo de Soja 900ml',6.50),
(1007,'Farinha de Trigo 1kg',5.10),
(1008,'Macarrão Espaguete 500g',4.90),
(1009,'Molho de Tomate 340g',3.60),
(1010,'Biscoito Cream Cracker 400g',7.40),
(1011,'Detergente 500ml',2.80),
(1012,'Sabão em Pó 800g',12.90),
(1013,'Papel Higiênico 12 rolos',18.50),
(1014,'Shampoo 350ml',14.90),
(1015,'Condicionador 350ml',15.50),
(1016,'Escova de Dentes',6.90),
(1017,'Desodorante Aerosol',12.50),
(1018,'Água Mineral 1,5L',2.60),
(1019,'Refrigerante Cola 2L',9.90),
(1020,'Suco de Uva 1L',11.50),
(1021,'Chocolate 90g',6.20);