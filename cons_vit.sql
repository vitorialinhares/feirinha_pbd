use feira;

use feira;

-- Quais produtos estão com estoque abaixo de 50 unidades e precisam de reposição?
select nome, id_produto, estoque 
from produto 
where estoque < 50 order by estoque;

-- Quantos produtos existem em cada categoria?
select categoria.nome, categoria.id_cat,
count(produto.id_produto) as quantidade
from produto inner join categoria
on produto.id_cat = categoria.id_cat
group by categoria.id_cat, categoria.nome;

-- Quais produtos nunca foram vendidos (não aparecem em nenhum pedido)?
select produto.nome, produto.id_produto
from produto left join item_pedido
on item_pedido.id_produto = produto.id_produto 
where item_pedido.id_produto is null;

-- Quais produtores têm certificação orgânica e quantos produtos oferecem?
select produtor.nome, produtor.id_produtor,produtor.certificacao
from produtor inner join produto
on produto.id_produtor = produtor.id_produtor
where certificacao = 'Orgânico';

-- Quais clientes têm mais de um endereço cadastrado?
select cliente.nome, cliente.id_cliente
from cliente inner join endereco
on endereco.id_cliente = cliente.id_cliente
group by cliente.nome, cliente.id_cliente having count(*) > 1;

-- Qual é o ticket médio (valor médio por pedido) de PF e de PJ?
select cliente.pf_pj ,
AVG(pedido.valor_total) as ticket_medio
from cliente
inner join pedido
on pedido.id_cliente = cliente.id_cliente
group by cliente.pf_pj;

-- Qual é a receita total por categoria de produto?
select categoria.nome,
SUM(item_pedido.quantidade * item_pedido.preco_uni) as receita_total
from categoria
inner join produto
on produto.id_cat = categoria.id_cat
inner join item_pedido
on item_pedido.id_produto = produto.id_produto
group by categoria.id_cat, categoria.nome;

-- Quais pedidos têm mais de 3 itens?
select id_pedido, count(*) as quantidade_itens
from item_pedido group by id_pedido
having count(*)>3;

-- Quanto foi "perdido" em pedidos cancelados?
select SUM(valor_total) as total_perdido
from pedido where status = 'Cancelado';

-- Existe algum pedido em que o valor do pagamento difere do valor_total?
select pedido.id_pedido, pedido.valor_total, pagamento.valor
from pedido inner join pagamento 
on pagamento.id_pedido = pedido.id_pedido 
where pagamento.valor <> pedido.valor_total;
