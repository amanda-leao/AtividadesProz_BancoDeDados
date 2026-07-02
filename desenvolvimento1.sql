CREATE DATABASE projeto_ecommerce;
USE projeto_ecommerce;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data_pedido DATE NOT NULL,
    valor_total DECIMAL(10, 2) NOT NULL,
    id_cliente INT, 
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

INSERT INTO clientes (nome, email, telefone) VALUES 
('Joaquim Silva', 'joaquim@gmail.com.br', '999325466'),
('Maria Oliveira', 'maria.oliveira@outlook.com', '988221144'),
('Carlos Souza', 'carlos.souza@gmail.com', '977113322');

INSERT INTO pedidos (data_pedido, valor_total, id_cliente) VALUES 
('2026-06-15', 250.50, 1), 
('2026-06-18', 1200.00, 2), 
('2026-06-20', 89.90, 1), 
('2026-06-22', 450.00, 3); 

SELECT 
    c.nome AS Nome_Cliente,
    c.email AS Email_Cliente,
    p.id_pedido AS Codigo_Pedido,
    p.data_pedido AS Data,
    p.valor_total AS Total_Pago
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente
ORDER BY p.data_pedido DESC;