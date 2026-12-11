use feira;

-- Produtos ativos e estoque de cada um
select id_produto, nome, unidade, estoque
from produto
where ativo = 1
order by nome;

-- Os 5 produtos mais caros do catálogo
select id_produto, nome, unidade, preco
from produto
order by preco desc
limit 5;

--  Quantidade de clientes PF e PJ
select pf_pj as tipo_cliente, count(*) as total
from cliente
group by pf_pj;

-- Os 5 clientes que mais gastaram
-- (pedidos cancelados ficam de fora)
select c.id_cliente, c.nome, sum(p.valor_total) as total_gasto
from cliente c
join pedido p on p.id_cliente = c.id_cliente
where p.status <> 'cancelado'
group by c.id_cliente, c.nome
order by total_gasto desc
limit 5;

-- Faturamento total considerando apenas pedidos entregues
select sum(valor_total) as faturamento_entregues
from pedido
where status = 'entregue';

-- Faturamento por dia
-- (pedidos cancelados ficam de fora)
select data, sum(valor_total) as faturamento_dia
from pedido
where status <> 'cancelado'
group by data
order by data;

-- Produto mais vendido em quantidade
-- (pedidos cancelados ficam de fora)
select pr.id_produto, pr.nome, pr.unidade, sum(i.quantidade) as qtd_vendida
from item_pedido i
join produto pr on pr.id_produto = i.id_produto
join pedido p on p.id_pedido = i.id_pedido
where p.status <> 'cancelado'
group by pr.id_produto, pr.nome, pr.unidade
order by qtd_vendida desc
limit 1;

-- Clientes com pagamento pendente e valor devido
select c.id_cliente, c.nome, sum(pg.valor) as valor_devido
from pagamento pg
join pedido p on p.id_pedido = pg.id_pedido
join cliente c on c.id_cliente = p.id_cliente
where pg.status_pag = 'Pendente'
group by c.id_cliente, c.nome
order by valor_devido desc;

-- Tempo médio de duração das entregas (saída até chegada)
-- (entregas sem chegada são ignoradas)
select
  avg(timestampdiff(minute, saida, chegada)) as media_minutos,
  sec_to_time(avg(timestampdiff(second, saida, chegada))) as media_hh_mm_ss
from entrega
where chegada is not null;

-- Entregas em andamento e os pedidos que elas levam
select e.id_entrega, en.nome as entregador, e.veiculo, e.saida,
       p.id_pedido, c.nome as cliente, p.status
from entrega e
join entregador en on en.id_entregador = e.id_entregador
join pedido p on p.id_entrega = e.id_entrega
join cliente c on c.id_cliente = p.id_cliente
where e.chegada is null
order by e.id_entrega, p.id_pedido;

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

-- Qual é o preço médio dos produtos por categoria?

select c.nome as categoria,
    ROUND(AVG(p.preco), 2) as preco_medio
from produto p
join categoria c on c.id_cat = p.id_cat
group by c.id_cat, c.nome
order by preco_medio desc;

-- Quantos produtos cada produtor fornece?

select pr.nome as produtor, COUNT(p.id_produto) as total_produtos
from produtor pr left join produto p ON p.id_produtor = pr.id_produtor
group by pr.id_produtor, pr.nome
order by total_produtos desc;

-- Qual produtor gerou a maior receita com seus produtos vendidos?

select pr.nome, 
    SUM(ip.quantidade * ip.preco_uni) as receita
from produtor pr 
join produto p using (id_produtor)
join item_pedido ip using (id_produto)
group by pr.id_produtor
order by receita desc
limit 1;

-- Qual é o valor total em estoque (estoque x preço) de cada produtor?
select
    nome,
    (select SUM(estoque * preco) 
     from produto 
     where id_produtor = produtor.id_produtor) as valor_estoque
from produtor;

-- Quais clientes nunca fizeram um pedido?
select c.nome
from cliente c
left join pedido p using (id_cliente)
where p.id_pedido is null;

update pedido
set id_cliente = 2
where id_cliente = 1;


-- Quantos pedidos existem em cada status?
select
    status, 
    SUM(1) as total_pedidos
from pedido
group by status;

-- Quais pedidos estão agendados para uma data futura?
select * from pedido where agendado > CURDATE();

-- Qual é o valor total de pagamentos pendentes e pagos?
select
    status_pag, 
    SUM(valor) as valor_total
from pagamento
group by status_pag;

-- Qual é a forma de pagamento mais usada e quanto cada uma movimentou?
select tipo_pag, COUNT(*), SUM(valor)
from pagamento
group by tipo_pag
order by COUNT(*) desc;

-- Quantas entregas cada entregador realizou?
select e.nome, COUNT(*)
from entregador e, entrega en
where e.id_entregador = en.id_entregador
group by e.id_entregador;

-- Consulta de produtos pelo nome (utiliza o índice idx_produto_nome)
select id_produto, nome, preco, estoque
from produto
where nome = 'Tomate';

explain
select id_produto, nome, preco, estoque
from produto
where nome = 'Tomate';
