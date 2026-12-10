use feira;


-- Liste os produtores que possuem certificação orgânica.

select id_produtor, nome, certificacao from produtor where certificacao = 'Orgânico';


-- Mostre os produtos com preço entre R$ 5,00 e R$ 30,00.

select id_produto, nome, preco from produto where preco between 5 and 30;


-- Mostre os cinco produtos mais baratos.

select id_produto, nome, preco from produto order by preco asc limit 5;


-- Liste os clientes em ordem alfabética.

select id_cliente, nome from cliente order by nome asc;


-- Mostre os pedidos mais recentes primeiro.

select id_pedido, data, hora from pedido order by data desc, hora desc;


-- Mostre todos os entregadores e suas entregas, incluindo entregadores que nunca realizaram uma entrega.

select 

--  Calcule o preço médio de todos os produtos.

select id_produto, nome, preco, estoque, SUM(preco * estoque) / NULLIF(SUM(estoque), 0) AS preco_medio_ponderado
from produto GROUP BY id_produto, nome;


--  Conte quantos produtos existem em cada categoria.

select c.nome AS categoria, COUNT(p.id_produto) AS total_produtos
from categoria c
left join produto p ON p.id_cat = c.id_cat
group by c.nome;


-- Mostre as categorias que possuem mais de 3 produtos.



-- Mostre os tipos de pagamento e quantos pagamentos foram realizados em cada tipo.
