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

SELECT cliente.nome, endereco.endereco
FROM cliente
LEFT JOIN endereco
ON cliente.id_endereco = endereco.id;


-- Conte quantos clientes existem cadastrados.



--  Mostre o nome do produto, sua categoria, seu produtor e seu preço.



-- Mostre os clientes que possuem pedidos com status "entregue".




-- Mostre o nome dos clientes, o valor total dos pedidos e o status dos pagamentos.



-- Mostre os três clientes que mais gastaram considerando o valor total dos pedidos.