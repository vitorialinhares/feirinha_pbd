create database feira;
use feira;

create table categoria (
	id_cat INT unsigned auto_increment primary key,
	nome VARCHAR (150)
);

create table produtor (
	id_produtor INT unsigned auto_increment primary key,
	nome VARCHAR (150),
	certificacao ENUM('Orgânico', 'Convencional'),
	telefone VARCHAR(20)
);

create table cliente (
	id_cliente INT unsigned auto_increment primary key,
	nome VARCHAR(150),
	pf_pj ENUM('PF', 'PJ'),
	cpf_cnpj VARCHAR (50) unique,
	telefone VARCHAR (20)
);

create table entregador (
	id_entregador INT unsigned auto_increment primary key,
	nome VARCHAR(150),
	telefone VARCHAR(20)
);

create table produto (
	id_produto INT unsigned auto_increment primary key,
	nome VARCHAR(150),
	id_cat INT unsigned not null,
	id_produtor INT unsigned not null,
	unidade ENUM('Kg', 'g', 'L', 'mL'),
	estoque INT,
	preco DECIMAL(10,2),
	ativo tinyint(1) not null default 1,
	constraint fk_produto_categoria foreign key (id_cat)
		references categoria (id_cat) on update cascade on delete restrict,
	constraint fk_produtor_id foreign key (id_produtor)
		references produtor (id_produtor) on update cascade on delete restrict,
	constraint ck_produto_preco check (preco > 0),
  	constraint ck_produto_estoque check (estoque >= 0),
  	constraint ck_produto_ativo check (ativo IN (0,1))
);

create table endereco (
	id_endereco INT unsigned auto_increment primary key,
	id_cliente INT unsigned not null,
	cidade VARCHAR(150),
	bairro VARCHAR(150),
	rua VARCHAR(150),
	numero INT unsigned,
	constraint fk_cliente_id foreign key (id_cliente)
		references cliente (id_cliente) on update cascade on delete restrict
);

create table entrega (
	id_entrega INT unsigned auto_increment primary key,
	id_entregador INT unsigned not null,
	veiculo VARCHAR(100),
	saida datetime,
	chegada datetime,
	constraint fk_entregador_id foreign key (id_entregador)
		references entregador (id_entregador) on update cascade on delete restrict,
	constraint ck_entrega_janela check (chegada is null or chegada>=saida)
);

create table pedido (
	id_pedido INT unsigned auto_increment primary key,
	id_cliente INT unsigned not null,
	id_endereco INT unsigned not null,
	id_entrega INT unsigned,
	data DATE not null default (current_date),
	hora TIME not null default (current_time),
	agendado DATE null,
	status ENUM('recebido', 'separado', 'em rota', 'entregue', 'cancelado')
		not null default 'separado',
	valor_total DECIMAL(12,2) not null default 0,
	constraint fk_pedido_cliente foreign key (id_cliente)
		references cliente (id_cliente) on update cascade on delete restrict,
	constraint fk_pedido_endereco foreign key (id_endereco)
		references endereco (id_endereco) on update cascade on delete restrict,
	constraint fk_pedido_entrega foreign key (id_entrega)
		references entrega (id_entrega) on update cascade on delete set null,
	constraint ck_pedido_agendado check (agendado is null or agendado>=data),
	constraint ck_pedido_valor check (valor_total >=0),
	index idx_pedido_status_agendado (status, agendado)
);

create table item_pedido (
	id_item INT unsigned auto_increment primary key,
	id_pedido INT unsigned not null,
	id_produto INT unsigned not null,
	quantidade DECIMAL (10,2) not null,
	preco_uni DECIMAL (10,2) not null default 0.01,
	constraint uq_item_pedido unique (id_pedido, id_produto),
	constraint fk_item_pedido foreign key (id_pedido)
		references pedido(id_pedido) on update cascade on delete cascade,
	constraint fk_item_produto foreign key (id_produto)
		references produto(id_produto) on update cascade on delete restrict,
	constraint ck_item_quantidade check (quantidade>0),
	constraint ck_item_preco check (preco_uni>0)
);

create table pagamento (
	id_pag INT unsigned auto_increment primary key,
	id_pedido INT unsigned not null,
	status_pag ENUM('Pendente', 'Pago') not null,
	tipo_pag ENUM('Crédito', 'Débito', 'Pix', 'Espécie') not null,
	valor DECIMAL(12,2),
	constraint uq_pagamento_pedido unique (id_pedido),
	constraint fk_pagamento_pedido foreign key(id_pedido)
		references pedido(id_pedido) on update cascade on delete cascade,
	constraint ck_pagamento_valor check(valor>0)
);

create index idx_produto_nome
on produto (nome);
-- O índice foi criado na coluna nome da tabela produto 
-- para otimizar as consultas de pesquisa de produtos pelo nome, reduzindo o tempo de busca quando houver muitos registros.
