-- Mostre todos os dados de todos os clientes.

select * 
from cliente;

-- Mostre apenas o nome e o telefone dos produtores.

select nome, telefone
from produtor;

-- Mostre os clientes cujo nome começa com a letra A.

SELECT nome
FROM cliente
WHERE nome LIKE 'A%';

-- Mostre o nome de cada produto e o nome da categoria à qual ele pertence.

select produto.nome, categoria.nome
from produto
inner join categoria 
on produto.id_cat = categoria.id_cat;


-- Mostre todos os clientes e seus respectivos endereços, incluindo clientes sem endereço cadastrado.

USE feira;

SELECT
c.nome,
e.rua,
e.numero,
e.bairro,
e.cidade
FROM cliente c
LEFT JOIN endereco e
ON e.id_cliente = c.id_cliente;


-- Conte quantos clientes existem cadastrados.

USE feira;

SELECT COUNT(*) AS total_clientes
FROM cliente;

--  Mostre o nome do produto, sua categoria, seu produtor e seu preço.

USE feira;

SELECT
p.nome AS produto,
c.nome AS categoria,
pr.nome AS produtor,
p.preco
FROM produto p
INNER JOIN categoria c
ON c.id_cat = p.id_cat
INNER JOIN produtor pr
ON pr.id_produtor = p.id_produtor;

-- Mostre os clientes que possuem pedidos com status "entregue".

USE feira;

SELECT DISTINCT
c.id_cliente,
c.nome
FROM cliente c
INNER JOIN pedido p
ON p.id_cliente = c.id_cliente
WHERE p.status = 'entregue';

-- Mostre o nome dos clientes, o valor total dos pedidos e o status dos pagamentos.

SELECT
c.nome,
SUM(p.valor_total) AS total_pedidos,
GROUP_CONCAT(pg.status_pag ORDER BY p.id_pedido SEPARATOR ', ') AS status_pagamentos
FROM cliente c
INNER JOIN pedido p
ON p.id_cliente = c.id_cliente
INNER JOIN pagamento pg
ON pg.id_pedido = p.id_pedido
GROUP BY c.id_cliente, c.nome;

-- Mostre os três clientes que mais gastaram considerando o valor total dos pedidos.

USE feira;

SELECT
c.id_cliente,
c.nome,
SUM(p.valor_total) AS total_gasto
FROM cliente c
INNER JOIN pedido p
ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
ORDER BY total_gasto DESC
LIMIT 3;
