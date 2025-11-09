-- DML para inserir dados de exemplo

-- Inserir dados no Cardapio
INSERT INTO Cardapio (nome_cafe, descricao, preco_unitario) VALUES
('Espresso', 'Café forte e concentrado', 5.00),
('Cappuccino', 'Espresso com leite vaporizado e espuma', 8.50),
('Latte', 'Espresso com bastante leite vaporizado', 9.00),
('Mocha', 'Espresso, chocolate, leite vaporizado e chantilly', 11.00),
('Americano', 'Espresso diluído em água quente', 6.00),
('Macchiato', 'Espresso com uma mancha de leite vaporizado', 7.00);

-- Inserir dados na Comanda
INSERT INTO Comanda (data_comanda, numero_mesa, nome_cliente) VALUES
('2025-10-26', 1, 'Ana Silva'),
('2025-10-26', 3, 'Bruno Costa'),
('2025-10-27', 2, 'Carla Dias'),
('2025-10-27', 1, 'Daniel Rocha'),
('2025-10-28', 4, 'Eduarda Lima'),
('2025-10-28', 3, 'Felipe Gomes'),
('2025-10-28', 2, 'Gabriela Alves');

-- Inserir dados no ItemComanda
-- Comanda 1 (Ana Silva - 26/10)
INSERT INTO ItemComanda (id_comanda, id_cafe, quantidade) VALUES
(1, 1, 2), -- Espresso
(1, 3, 1); -- Latte

-- Comanda 2 (Bruno Costa - 26/10)
INSERT INTO ItemComanda (id_comanda, id_cafe, quantidade) VALUES
(2, 2, 1), -- Cappuccino
(2, 5, 1); -- Americano

-- Comanda 3 (Carla Dias - 27/10)
INSERT INTO ItemComanda (id_comanda, id_cafe, quantidade) VALUES
(3, 1, 1); -- Espresso

-- Comanda 4 (Daniel Rocha - 27/10)
INSERT INTO ItemComanda (id_comanda, id_cafe, quantidade) VALUES
(4, 2, 2), -- Cappuccino
(4, 4, 1), -- Mocha
(4, 6, 1); -- Macchiato

-- Comanda 5 (Eduarda Lima - 28/10)
INSERT INTO ItemComanda (id_comanda, id_cafe, quantidade) VALUES
(5, 3, 1); -- Latte

-- Comanda 6 (Felipe Gomes - 28/10)
INSERT INTO ItemComanda (id_comanda, id_cafe, quantidade) VALUES
(6, 1, 3), -- Espresso
(6, 2, 1); -- Cappuccino

-- Comanda 7 (Gabriela Alves - 28/10)
INSERT INTO ItemComanda (id_comanda, id_cafe, quantidade) VALUES
(7, 5, 2); -- Americano
