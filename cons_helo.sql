use feira;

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

