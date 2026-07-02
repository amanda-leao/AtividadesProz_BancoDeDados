CREATE DATABASE sistema_vendas;

\c sistema_vendas;

CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE compras_diarias (
    id SERIAL PRIMARY KEY,
    produto_id INT REFERENCES produtos(id),
    quantidade INT NOT NULL,
    data_compra DATE NOT NULL
);

CREATE OR REPLACE FUNCTION relatorio_quantidade_diaria(data_filtro DATE)
RETURNS TABLE(produto VARCHAR, quantidade_total BIGINT) AS $$
BEGIN
    RETURN QUERY
    SELECT p.nome, SUM(c.quantidade)
    FROM compras_diarias c
    JOIN produtos p ON c.produto_id = p.id
    WHERE c.data_compra = data_filtro
    GROUP BY p.nome;
END;
$$ LANGUAGE plpgsql;