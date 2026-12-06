CREATE DATABASE app_produtores;
USE app_produtores;


CREATE TABLE cliente (
	id_cliente INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(100) NOT NULL,
	cpf_cnpj VARCHAR(20) NOT NULL UNIQUE,
	telefone VARCHAR(20) NOT NULL
);

CREATE TABLE endereco (
	id_endereco INT PRIMARY KEY AUTO_INCREMENT,
	id_cliente INT NOT NULL,
	cidade VARCHAR(100) NOT NULL,
	bairro VARCHAR(100),
	rua VARCHAR(100) NOT NULL,
	numero VARCHAR(10) NOT NULL
	FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

CREATE TABLE pagamento (
	id_pag INT PRIMARY KEY AUTO_INCREMENT,
    valor DECIMAL(10, 2) NOT NULL,
    tipo_pag VARCHAR(50) NOT NULL,
    status_pag VARCHAR(30) NOT NULL DEFAULT
);

create table CREATE DATABASE app_produtores;
USE app_produtores;


CREATE TABLE cliente (
	id_cliente INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(100) NOT NULL,
	cpf_cnpj VARCHAR(20) NOT NULL UNIQUE,
	telefone VARCHAR(20) NOT NULL
);

CREATE TABLE endereco (
	id_endereco INT PRIMARY KEY AUTO_INCREMENT,
	id_cliente INT NOT NULL,
	cidade VARCHAR(100) NOT NULL,
	bairro VARCHAR(100),
	rua VARCHAR(100) NOT NULL,
	numero VARCHAR(10) NOT NULL
	FOREIGN KEY(id_cliente) REFERENCES cliente(id_cliente)
);

CREATE TABLE categoria (
	id_categoria INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(80) NOT NULL,
);

CREATE TABLE produtor (
	id_produtor INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(100) NOT NULL,
	certificacao VARCHAR(100),
	telefone VARCHAR(20)
);

CREATE TABLE produto (
	id_produto INT PRIMARY KEY AUTO_INCREMENT,
	id_categoria INT NOT NULL,
	id_produtor INT NOT NULL,
	nome VARCHAR(100) NOT NULL,
	preco DECIMAL(10, 2) NOT NULL,
	estoque INT DEFAULT 0,
	FOREIGN KEY(id_categoria) REFERENCES categoria(id_categoria),
	FOREIGN KEY(id_produtor) REFERENCES produtor(id_produtor)
);

CREATE TABLE pedido (
	id_pedido INT PRIMARY KEY AUTO_INCREMENT,
	id_cliente INT NOT NULL,
	id_endereco INT NOT NULL,
	data_pedido DATE,
	status VARCHAR(30) NOT NULL,
	valor_total DECIMAL(10, 2) NOT NULL,
	FOREIGN KEY(id_cliente) REFERENCES cliente(id_cliente),
	FOREIGN KEY(id_endereco) REFERENCES endereco(id_endereco)
);

CREATE TABLE item_pedido (
	id_pedido INT NOT NULL,
	id_produto INT NOT NULL,
	quantidade INT NOT NULL,
	preco_unitario DECIMAL (10, 2) NOT NULL,
	FOREIGN KEY(id_pedido) REFERENCES pedido(id_pedido),
	FOREIGN KEY(id_produto) REFERENCES produto(id_produto)
);

CREATE TABLE pagamento (
	id_pag INT PRIMARY KEY AUTO_INCREMENT,
	id_pedido INT UNIQUE,
    valor DECIMAL(10, 2) NOT NULL,
    tipo_pag VARCHAR(50) NOT NULL,
    status_pag VARCHAR(30) NOT NULL DEFAULT
    FOREIGN KEY (id_pedido) REFERENCES PEDIDO(id_pedido)
);

CREATE TABLE entregador (
    id_entregador INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    veiculo VARCHAR(50)
);

CREATE TABLE entrega (
    id_entrega INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT UNIQUE NOT NULL,
    id_entregador INT NOT NULL,
    status_entrega VARCHAR(30) NOT NULL,
    veiculo  VARCHAR(50),
    data_saida DATETIME,
    data_entrega DATETIME,
    FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido),
    FOREIGN KEY (id_entregador) REFERENCES entregador(id_entregador),
    FOREIGN KEY (veiculo) REFERENCES entregador(veiculo)
);
