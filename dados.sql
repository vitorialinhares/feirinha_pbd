use feira;

-- 1) CATEGORIA
insert into categoria (nome) values
('Frutas'),
('Verduras'),
('Legumes e Raízes'),
('Laticínios'),
('Grãos e Cereais'),
('Mel e Derivados');

-- 2) PRODUTOR
insert into produtor (nome, certificacao, telefone) values
('Sítio Bela Vista', 'Orgânico', '(84) 99111-0001'),
('Fazenda Santa Luzia', 'Convencional', '(84) 99111-0002'),
('Horta da Dona Maria', 'Orgânico', '(84) 99111-0003'),
('Apiário Flor do Sertão', 'Orgânico', '(84) 99111-0004'),
('Laticínios Serra Verde', 'Convencional', '(84) 99111-0005');

-- 3) CLIENTE
insert into cliente (nome, pf_pj, cpf_cnpj, telefone) values
('Ana Beatriz Souza', 'PF', '111.222.333-01', '(84) 98801-0001'),
('Carlos Eduardo Lima', 'PF', '111.222.333-02', '(84) 98801-0002'),
('Restaurante Sabor da Terra Ltda', 'PJ', '12.345.678/0001-01', '(84) 3211-0003'),
('Mariana Costa', 'PF', '111.222.333-04', '(84) 98801-0004'),
('Padaria Pão Quente ME', 'PJ', '12.345.678/0001-02', '(84) 3211-0005'),
('João Pedro Albuquerque', 'PF', '111.222.333-06', '(84) 98801-0006'),
('Fernanda Oliveira', 'PF', '111.222.333-07', '(84) 98801-0007'),
('Mercadinho Boa Compra Ltda', 'PJ', '12.345.678/0001-03', '(84) 3211-0008');

-- 4) ENTREGADOR
insert into entregador (nome, telefone) values
('Marcos Vinícius Pereira', '(84) 97701-0001'),
('Paulo Ricardo Santos', '(84) 97701-0002'),
('Luciana Gomes Ferreira', '(84) 97701-0003');

-- 5) PRODUTO
insert into produto (nome, id_cat, id_produtor, unidade, estoque, preco, ativo) values
('Banana Prata', 1, 1, 'Kg', 120, 6.50, 1),
('Mamão Formosa', 1, 2, 'Kg', 80, 5.90, 1),
('Manga Tommy', 1, 2, 'Kg', 95, 7.80, 1),
('Alface Crespa', 2, 3, 'Kg', 40, 9.00, 1),
('Couve Manteiga', 2, 3, 'Kg', 35, 11.50, 1),
('Coentro', 2, 3, 'Kg', 20, 18.00, 1),
('Tomate', 3, 1, 'Kg', 150, 8.40, 1),
('Cenoura', 3, 1, 'Kg', 110, 6.20, 1),
('Macaxeira', 3, 2, 'Kg', 200, 4.50, 1),
('Leite Integral', 4, 5, 'L', 300, 5.50, 1),
('Queijo Coalho', 4, 5, 'Kg', 60, 42.00, 1),
('Manteiga da Terra', 4, 5, 'Kg', 25, 55.00, 1),
('Feijão de Corda', 5, 2, 'Kg', 180, 12.00, 1),
('Farinha de Mandioca', 5, 2, 'Kg', 90, 9.50, 1),
('Mel de Abelha', 6, 4, 'L', 40, 65.00, 1),
('Extrato de Própolis', 6, 4, 'mL', 300, 0.90, 1),
('Abacaxi Pérola', 1, 2, 'Kg', 0, 4.00, 0);

-- 6) ENDERECO
insert into endereco (id_cliente, cidade, bairro, rua, numero) values
(1, 'Natal', 'Tirol', 'Av. Hermes da Fonseca', 1200),
(1, 'Natal', 'Ponta Negra', 'Rua Erivan França', 85),
(2, 'Parnamirim', 'Nova Parnamirim', 'Rua das Acácias', 340),
(3, 'Natal', 'Petrópolis', 'Av. Getúlio Vargas', 560),
(4, 'Natal', 'Lagoa Nova', 'Rua Raimundo Chaves', 2100),
(5, 'Natal', 'Alecrim', 'Rua Coronel Estevam', 77),
(6, 'Parnamirim', 'Cohabinal', 'Rua dos Pinheiros', 15),
(7, 'Natal', 'Capim Macio', 'Rua Desembargador Dionísio Filgueira', 410),
(8, 'São Gonçalo do Amarante', 'Centro', 'Rua Principal', 120),
(3, 'Natal', 'Ribeira', 'Rua Chile', 230);

-- 7) ENTREGA
insert into entrega (id_entregador, veiculo, saida, chegada) values
(1, 'Fiorino branca', '2026-12-02 08:00:00', '2026-12-02 10:30:00'),
(2, 'Moto com baú', '2026-12-03 09:00:00', '2026-12-03 09:50:00'),
(3, 'Van Sprinter', '2026-12-05 07:30:00', '2026-12-05 11:15:00'),
(1, 'Fiorino branca', '2026-12-09 08:30:00', NULL);

-- 8) PEDIDO (valor_total é calculado depois)
insert into pedido (id_cliente, id_endereco, id_entrega, data, hora, agendado, status) values
(1, 1, 1, '2026-12-01', '14:20:00', '2026-12-02', 'entregue'),
(3, 4, 1, '2026-12-01', '16:05:00', '2026-12-02', 'entregue'),
(2, 3, 2, '2026-12-03', '08:10:00', NULL, 'entregue'),
(5, 6, 3, '2026-12-04', '17:30:00', '2026-12-05', 'entregue'),
(8, 9, 3, '2026-12-04', '18:00:00', '2026-12-05', 'entregue'),
(4, 5, 4, '2026-12-08', '19:15:00', '2026-12-09', 'em rota'),
(6, 7, 4, '2026-12-08', '20:40:00', '2026-12-09', 'em rota'),
(7, 8, NULL, '2026-12-09', '07:50:00', '2026-12-11', 'separado'),
(1, 2, NULL, '2026-12-09', '09:05:00', NULL, 'recebido'),
(3, 10, NULL, '2026-12-07', '10:00:00', NULL, 'cancelado');

-- 9) ITEM_PEDIDO
insert into item_pedido (id_pedido, id_produto, quantidade, preco_uni) values
(1, 1, 2.00, 6.50),
(1, 4, 1.00, 9.00),
(1, 7, 1.50, 8.40),
(2, 7, 10.00, 8.40),
(2, 4, 5.00, 9.00),
(2, 6, 1.00, 18.00),
(2, 11, 3.00, 42.00),
(2, 8, 6.00, 6.20),
(3, 13, 3.00, 12.00),
(3, 14, 2.00, 9.50),
(3, 9, 4.00, 4.50),
(4, 10, 20.00, 5.50),
(4, 11, 2.00, 42.00),
(4, 12, 1.50, 55.00),
(4, 1, 5.00, 6.50),
(5, 9, 30.00, 4.50),
(5, 13, 15.00, 12.00),
(5, 14, 10.00, 9.50),
(5, 10, 40.00, 5.50),
(6, 15, 1.00, 65.00),
(6, 16, 50.00, 0.90),
(6, 3, 2.00, 7.80),
(7, 2, 3.00, 5.90),
(7, 3, 2.00, 7.80),
(7, 10, 4.00, 5.50),
(8, 5, 2.00, 11.50),
(8, 8, 3.00, 6.20),
(8, 1, 4.00, 6.50),
(9, 11, 1.00, 42.00),
(9, 10, 6.00, 5.50),
(9, 2, 2.00, 5.90),
(10, 7, 8.00, 8.40),
(10, 4, 3.00, 9.00);

-- 10) Calcula o valor_total de cada pedido
update pedido p
set p.valor_total = (
  select coalesce(sum(i.quantidade * i.preco_uni), 0)
  from item_pedido i
  where i.id_pedido = p.id_pedido
)
where p.id_pedido > 0;

-- 11) PAGAMENTO
insert into pagamento (id_pedido, status_pag, tipo_pag, valor) values
(1, 'Pago', 'Pix', (select valor_total from pedido where id_pedido = 1)),
(2, 'Pago', 'Crédito', (select valor_total from pedido where id_pedido = 2)),
(3, 'Pago', 'Espécie', (select valor_total from pedido where id_pedido = 3)),
(4, 'Pago', 'Pix', (select valor_total from pedido where id_pedido = 4)),
(5, 'Pendente', 'Crédito', (select valor_total from pedido where id_pedido = 5)),
(6, 'Pendente', 'Espécie', (select valor_total from pedido where id_pedido = 6)),
(7, 'Pago', 'Débito', (select valor_total from pedido where id_pedido = 7)),
(8, 'Pendente', 'Pix', (select valor_total from pedido where id_pedido = 8)),
(9, 'Pendente', 'Pix', (select valor_total from pedido where id_pedido = 9)),
(10, 'Pendente', 'Crédito', (select valor_total from pedido where id_pedido = 10));

update pagamento
set valor = 150.00
where id_pedido = 1;
