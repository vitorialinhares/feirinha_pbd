use feira;

-- Mostre o nome e o preço de todos os produtos. 3
select nome, preco from produto;

-- Mostre os produtos que possuem estoque maior que 10. 5
select nome, estoque from produto where estoque > 10;

--  Mostre os clientes que são PF. 11
select id_cliente, nome, pf_pj from cliente where pf_pj = 'PF';

-- Mostre os produtos que possuem unidade de medida igual a Kg ou L. 13
select nome, unidade from produto where unidade in ('Kg', 'L') order by unidade;

*--  Mostre o nome de cada produto e o nome do produtor responsável por ele. 22
select nome, id_produto, id_produtor from produto
inner join produtor on produto.id_produtor = produtor.id_produtor;
