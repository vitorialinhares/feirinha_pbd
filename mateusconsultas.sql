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