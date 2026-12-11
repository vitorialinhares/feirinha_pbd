# app_feira_pbd

# App Feira — Banco de Dados

Projeto final da disciplina de Banco de Dados — IFRN, 2026.2.

## Integrantes

| # | Nome | Matrícula | Perguntas de SQL |
|---|------|-----------|------------------|
| 1 | _[Mateus Pontes da Silva]_ | _[20251174010031]_ | Pessoa 1 (1, 5, 11, 13, 17, 18, 20, 26, 29, 30) |
| 2 | _[Vitória Linhares M. de Oliveira]_ | _[20251174010010]_ | Pessoa 2 (2, 3, 6, 8, 12, 15, 21, 22, 23, 27) |
| 3 | _[Maria Heloísa Tavares dos S. Ramalho]_ | _[20251174010023]_ | Pessoa 3 (4, 7, 9, 10, 14, 16, 19, 24, 25, 28) |

## Problema

Pequenos produtores rurais vendem hortaliças, frutas, laticínios, ovos e grãos, mas costumam controlar
pedidos, estoque, entregas e pagamentos em cadernos ou planilhas soltas. Isso causa venda de produto que
já acabou, preço que muda sem histórico, entregas sem responsável e pagamento que não bate com o pedido.

O **App Feira** conecta esses produtores a clientes (pessoas físicas e restaurantes). O banco de dados `feira`
guarda produtores, produtos e estoque, clientes e endereços, pedidos e itens (com o preço da hora da compra),
entregas agrupando vários pedidos, entregadores e pagamentos. As 17 regras de negócio estão em
`docs/Regras_de_Negocio.docx` e o mapeamento delas para o banco está em `docs/requisitos.md`.

## Versão do MySQL

**MySQL 8.0.16 ou superior** (testado como requisito mínimo: o projeto usa `CHECK`, que só é aplicado
a partir da 8.0.16, e a collation `utf8mb4_0900_ai_ci`, que existe a partir da 8.0).

> Antes de entregar: anote aqui a versão exata usada nos seus testes (`SELECT VERSION();`).

## Ordem de execução

```bash
mysql -u root -p < sql/01_schema.sql      # 1. cria o banco `feira` e as 9 tabelas
mysql -u root -p < sql/02_dados.sql       # 2. insere os dados de exemplo
mysql -u root -p < sql/03_consultas.sql   # 3. roda as 30 consultas de teste
```

Cada script já começa com `USE feira;` (o primeiro recria o banco do zero com `DROP DATABASE IF EXISTS`).
No MySQL Workbench, abra e execute os três arquivos nessa mesma ordem.

## Estrutura do repositório

```
README.md
sql/
  01_schema.sql         # DDL: tabelas, chaves e restrições
  02_dados.sql          # dados de exemplo
  03_consultas.sql      # 30 consultas (10 por integrante)
docs/
  MER.pdf               # modelo entidade-relacionamento
  modelo_relacional.pdf # modelo relacional (diagrama)
  requisitos.md         # requisitos e regras de negócio
  normalizacao.md       # justificativa da normalização
  Regras_de_Negocio.docx
```
