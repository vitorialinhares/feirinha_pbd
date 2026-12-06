    nome VARCHAR(150) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    cpf_cnpj VARCHAR(14) NOT NULL UNIQUE
);

CREATE TABLE endereco (
    id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    cidade VARCHAR(100) NOT NULL,
    bairro VARCHAR(100) NOT NULL,
    rua VARCHAR(150) NOT NULL,
    numero VARCHAR(20) NOT NULL,
    id_cliente INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

CREATE TABLE entregador (
    id_entregador INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    telefone VARCHAR(20) NOT NULL
);

CREATE TABLE entrega (
    id_entrega INT AUTO_INCREMENT PRIMARY KEY,
    veiculo VARCHAR(100) NOT NULL,
    janela_inicio DATETIME NOT NULL,
    janela_fim DATETIME NOT NULL,
    saida DATETIME,
    chegada DATETIME,
    id_entregador INT NOT NULL,
    FOREIGN KEY (id_entregador) REFERENCES entregador(id_entregador)
);

CREATE TABLE pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data DATE NOT NULL,
    hora TIME NOT NULL,
    agendado DATETIME,
    status VARCHAR(20) NOT NULL,
    valor_total DECIMAL(12,2) NOT NULL,
    id_cliente INT NOT NULL,
    id_endereco INT NOT NULL,
    id_entrega INT,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    FOREIGN KEY (id_endereco) REFERENCES endereco(id_endereco),
    FOREIGN KEY (id_entrega) REFERENCES entrega(id_entrega)
);

CREATE TABLE item_pedido (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    quantidade DECIMAL(10,3) NOT NULL,
    preco_uni DECIMAL(10,2) NOT NULL,
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

CREATE TABLE pagamento (
    id_pag INT AUTO_INCREMENT PRIMARY KEY,
    tipo_pag VARCHAR(20) NOT NULL,
    status_pag VARCHAR(20) NOT NULL,
    valor DECIMAL(12,2) NOT NULL,
    id_pedido INT NOT NULL UNIQUE,
    FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido)
);

-- Orientações para o preenchimento:
-- cpf_cnpj: armazenar sem pontuação.
-- certificacao: organico ou convencional.
-- ativo: 1 para ativo e 0 para inativo.
-- status do pedido: recebido, separado, em_rota, entregue ou cancelado.
-- tipo_pag: pix, cartao ou dinheiro.
-- id_entrega pode ficar vazio até a organização da entrega.
-- janela_inicio e janela_fim representam o período previsto da entrega.
--
-- Esta versão define a estrutura e os relacionamentos básicos.
-- A aplicação deve validar estoque, preços, datas, mudanças de status,
-- endereço pertencente ao cliente e pedidos com pelo menos um item.
-- Também deve calcular o total e garantir um pagamento de mesmo valor
-- para cada pedido. UNIQUE limita a um pagamento, mas não exige sua criação.