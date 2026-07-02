CREATE DATABASE controle_loja;

\c controle_loja;

CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL
);

CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_cadastro DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE vendas (
    id SERIAL PRIMARY KEY,
    cliente_id INT REFERENCES clientes(id),
    produto_id INT REFERENCES produtos(id),
    quantidade INT NOT NULL,
    data_venda DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE OR REPLACE FUNCTION total_clientes_cadastrados_no_dia(data_filtro DATE)
RETURNS INTEGER AS $$
DECLARE
    total_clientes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO total_clientes
    FROM clientes
    WHERE data_cadastro = data_filtro;

    RETURN total_clientes;
END;
$$ LANGUAGE plpgsql;