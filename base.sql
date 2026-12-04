CREATE DATABASE feirinha;
use feirinha;

create table cliente (
	id_cliente INT primary key AUTO_INCREMENT,
	nome VARCHAR (100) not null,
	cpf_cliente INT unique not null,
	tel_cliente INT
);

create table vendedor (
	id_vendedor INT primary key AUTO_INCREMENT,
	nome VARCHAR (100) not null,
	cpf_vendedor INT unique not null,
	tel_vendedor INT not null
);

create table categoria (
	id_categoria INT primary key  auto_increment,
	nome VARCHAR (100) not null 
);

create table produtos (
	cod_produto INT primary key auto_increment,
	nome VARCHAR (100) not null,
	preco_produto DECIMAL (10, 2),
	id_categoria INT not null,
	foreign key (id_categoria) references categoria(id_categoria)
);

create table pedido (
	id_pedido INT primary key AUTO_INCREMENT,
	id_vendedor INT not null,
	foreign key (id_vendedor) references vendedor(id_vendedor), 
	id_cliente INT not null,
	foreign key (id_cliente) references cliente(id_cliente),
	data_pedido DATE not null,
	valor_total DECIMAL (10,2),
	cod_produto INT not null,
	foreign key (cod_produto) references produtos(cod_produto)
);
