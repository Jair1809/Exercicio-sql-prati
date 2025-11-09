-- 1) Faça uma listagem do cardápio ordenada por nome;
SELECT
    nome_cafe,
    descricao,
    preco_unitario
FROM
    Cardapio
ORDER BY
    nome_cafe;

-- 2) Apresente todas as comandas (código, data, mesa e nome do cliente) e os itens da comanda (código comanda, nome do café, descricão, quantidade, preço unitário e preço total do café) destas ordenados data e código da comanda e, também o nome do café;
SELECT
    c.id_comanda,
    c.data_comanda,
    c.numero_mesa,
    c.nome_cliente,
    ca.nome_cafe,
    ca.descricao,
    ic.quantidade,
    ca.preco_unitario,
    (ic.quantidade * ca.preco_unitario) AS preco_total_cafe_item
FROM
    Comanda AS c
JOIN
    ItemComanda AS ic ON c.id_comanda = ic.id_comanda
JOIN
    Cardapio AS ca ON ic.id_cafe = ca.id_cafe
ORDER BY
    c.data_comanda,
    c.id_comanda,
    ca.nome_cafe;

-- 3) Liste todas as comandas (código, data, mesa e nome do cliente) mais uma coluna com o valor total da comanda. Ordene por data esta listagem;
SELECT
    c.id_comanda,
    c.data_comanda,
    c.numero_mesa,
    c.nome_cliente,
    SUM(ic.quantidade * ca.preco_unitario) AS valor_total_comanda
FROM
    Comanda AS c
JOIN
    ItemComanda AS ic ON c.id_comanda = ic.id_comanda
JOIN
    Cardapio AS ca ON ic.id_cafe = ca.id_cafe
GROUP BY
    c.id_comanda,
    c.data_comanda,
    c.numero_mesa,
    c.nome_cliente
ORDER BY
    c.data_comanda, c.id_comanda;

-- 4) Faça a mesma listagem das comandas da questão anterior (3), mas traga apenas as comandas que possuem mais do que um tipo de café na comanda;
SELECT
    c.id_comanda,
    c.data_comanda,
    c.numero_mesa,
    c.nome_cliente,
    SUM(ic.quantidade * ca.preco_unitario) AS valor_total_comanda
FROM
    Comanda AS c
JOIN
    ItemComanda AS ic ON c.id_comanda = ic.id_comanda
JOIN
    Cardapio AS ca ON ic.id_cafe = ca.id_cafe
GROUP BY
    c.id_comanda,
    c.data_comanda,
    c.numero_mesa,
    c.nome_cliente
HAVING
    COUNT(DISTINCT ic.id_cafe) > 1
ORDER BY
    c.data_comanda, c.id_comanda;

-- 5) Qual o total de faturamento por data? ordene por data esta consulta.
SELECT
    c.data_comanda,
    SUM(ic.quantidade * ca.preco_unitario) AS faturamento_total_diario
FROM
    Comanda AS c
JOIN
    ItemComanda AS ic ON c.id_comanda = ic.id_comanda
JOIN
    Cardapio AS ca ON ic.id_cafe = ca.id_cafe
GROUP BY
    c.data_comanda
ORDER BY
    c.data_comanda;
