# 🏦 Sistema Bancário - Prática de Banco de Dados (MySQL)

Projeto prático desenvolvido durante meus estudos de SQL e Banco de Dados Relacionais, simulando a estrutura e as operações do dia a dia de uma instituição financeira.

## 🎯 Objetivo do Projeto
Aplicar na prática os comandos fundamentais de **DDL (Data Definition Language)** e **DML (Data Manipulation Language)** utilizando MySQL/MariaDB, criando cenários reais de cadastro de clientes, contas correntes, movimentações financeiras, cartões de crédito, empréstimos e investimentos.

## 🛠️ Tecnologias Utilizadas
* **SGBD:** MySQL / MariaDB
* **Ferramenta:** MySQL Workbench
* **Linguagem:** SQL

## 📂 Estrutura do Banco (`estagio_banco`)
O banco de dados conta com tabelas estruturadas com chaves primárias (`PRIMARY KEY`), restrições de integridade (`NOT NULL`, `UNIQUE`) e valores padrão (`DEFAULT`):

* `cliente_banco` / `clientes`: Cadastro de clientes, CPF, renda mensal e score de crédito.
* `contas_correntes`: Controle de agências, tipos de conta (Corrente, Salário, Black), saldos e status (`Ativa`, `Bloqueada`).
* `movimentacoes`: Registro de transações financeiras (Pix, Depósito, Saque) com data e valor.
* `emprestimos_consignados` / `contratos_emprestimo`: Gestão de contratos, valores liberados, parcelas e status.
* `cartoes_credito`, `aplicacoes`, `consorcios`, `seguros` e `acordos_cobranca`: Tabelas complementares de produtos financeiros.

## 🚀 Comandos e Conceitos Praticados
* **Criação e Alteração de Estruturas (DDL):** `CREATE DATABASE`, `CREATE TABLE`, `ALTER TABLE` (`ADD COLUMN`, `MODIFY COLUMN`, `DROP COLUMN`, `FIRST`, `AFTER`).
* **Manipulação de Dados (DML):** `INSERT INTO` em lote, `UPDATE` com filtros seguros (`WHERE`).
* **Consultas (DQL):** `SELECT` com filtros relacionais (`WHERE`), operadores lógicos e ordenação (`ORDER BY`).
* **Backup:** Geração de *dump* completo da estrutura e dos dados.

## 📈 Próximos Passos (Evolução do Projeto)
- [ ] Implementar chaves estrangeiras (`FOREIGN KEY`) para garantir integridade referencial entre clientes, contas e movimentações.
- [ ] Criar consultas avançadas utilizando `INNER JOIN` e `LEFT JOIN`.
- [ ] Aplicar funções de agregação (`SUM`, `COUNT`, `AVG`) e agrupamento (`GROUP BY`) para relatórios financeiros.

---
👨‍💻 **Desenvolvido por:** Tiago Alexandre Queirós 
🎓 Estudante de Análise e Desenvolvimento de Sistemas (UNINOVE)
# sistema-bancario-sql
Projeto prático de modelagem, estruturação (DDL) e manipulação de dados (DML) de um sistema bancário em MySQL.
