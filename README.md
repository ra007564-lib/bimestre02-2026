[README.md](https://github.com/user-attachments/files/34594918/README.md)
# bimestre02-2026# Gestão de Banco de Dados - PostgreSQL

Aluno: Willian de Freitas
RA: 007564

Repositório com os trabalhos da disciplina de Gestão de Banco de Dados.

## Estrutura

```
ra007564-lib/
├── bimestre02-2026/
│   ├── diagrama_der.pdf
│   ├── funcoes.sql
│   ├── script1.sql
│   ├── script2.sql
│   └── trigger_pedidos.sql
└── README.md
```

## Fábrica de Doces

Banco de dados de uma fábrica de doces que produz brigadeiro, pé de moleque, cocada, geleia de mocotó, goiabada, rapadura, entre outros. Controla fornecedores, ingredientes, receitas dos produtos, clientes e pedidos.

Tabelas: fornecedores, ingredientes, produtos, receitas, clientes, pedidos e itens_pedido.

- `script1.sql`: criação das tabelas, restrições, inserções e consultas
- `script2.sql`: mais consultas, com filtros e funções do PostgreSQL
- `funcoes.sql`: funções em PL/pgSQL
- `trigger_pedidos.sql`: trigger que grava log dos pedidos
- `diagrama_der.pdf`: diagrama de entidade e relacionamento



```
cd bimestre02-2026
psql -U postgres -d nome_do_banco -f script1.sql
psql -U postgres -d nome_do_banco -f script2.sql
psql -U postgres -d nome_do_banco -f funcoes.sql
psql -U postgres -d nome_do_banco -f trigger_pedidos.sql
```
