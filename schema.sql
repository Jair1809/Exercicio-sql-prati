-- DDL para criar as tabelas

CREATE TABLE Cardapio (
    id_cafe INT PRIMARY KEY IDENTITY(1,1),
    nome_cafe VARCHAR(100) UNIQUE NOT NULL,
    descricao VARCHAR(255),
    preco_unitario DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Comanda (
    id_comanda INT PRIMARY KEY IDENTITY(1,1),
    data_comanda DATE NOT NULL,
    numero_mesa INT NOT NULL,
    nome_cliente VARCHAR(100) NOT NULL
);

CREATE TABLE ItemComanda (
    id_item_comanda INT PRIMARY KEY IDENTITY(1,1),
    id_comanda INT NOT NULL,
    id_cafe INT NOT NULL,
    quantidade INT NOT NULL,
    FOREIGN KEY (id_comanda) REFERENCES Comanda(id_comanda),
    FOREIGN KEY (id_cafe) REFERENCES Cardapio(id_cafe),
    CONSTRAINT UQ_ItemComanda_ComandaCafe UNIQUE (id_comanda, id_cafe)
);
