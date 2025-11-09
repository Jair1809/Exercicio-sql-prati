# Projeto de Banco de Dados para Cafeteria BomGosto

Este projeto contém um conjunto de scripts SQL para criar, popular e consultar um banco de dados para gerenciar as vendas de uma cafeteria fictícia chamada "BomGosto".

## Descrição

O objetivo é modelar um sistema simples de comandas, onde é possível registrar os cafés do cardápio, as comandas dos clientes e os itens consumidos em cada comanda.

## Arquivos

O projeto é composto pelos seguintes arquivos SQL:

- **`schema.sql`**: Contém o script DDL (Data Definition Language) para criar a estrutura do banco de dados, incluindo as tabelas `Cardapio`, `Comanda` e `ItemComanda` com suas respectivas colunas, chaves e restrições.

- **`sample_data.sql`**: Contém o script DML (Data Manipulation Language) para popular as tabelas com dados de exemplo. Isso permite testar as consultas e ver o sistema em funcionamento.

- **`queries.sql`**: Contém os scripts de consulta para extrair informações do banco de dados, respondendo às seguintes questões de negócio:
    1. Listagem do cardápio ordenada por nome.
    2. Detalhamento completo das comandas e seus itens.
    3. Listagem das comandas com o valor total de cada uma.
    4. Listagem das comandas que possuem mais de um tipo de café.
    5. Relatório de faturamento total por data.

## Como Usar

Para utilizar este projeto, siga os passos abaixo em um sistema de gerenciamento de banco de dados que suporte SQL (como SQL Server, PostgreSQL, MySQL, etc.):

1.  **Criar o Banco de Dados**: Execute o script do arquivo `schema.sql` para criar as tabelas e a estrutura do banco de dados.
2.  **Inserir Dados de Exemplo**: Execute o script do arquivo `sample_data.sql` para popular o banco de dados com dados de demonstração.
3.  **Executar as Consultas**: Execute os scripts do arquivo `queries.sql` para obter as respostas para as perguntas de negócio. É recomendado executar uma consulta por vez para analisar os resultados.

Certifique-se de executar os scripts na ordem correta para evitar erros de dependência.
