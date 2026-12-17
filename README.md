# Banco de Dados — exercícios de SQL (MySQL)

Lista de exercícios de **modelagem e DDL** em MySQL, feita no curso Técnico em Desenvolvimento de Sistemas. Todo o código está em [`BancodeDados.sql`](BancodeDados.sql), com comentários explicando cada comando.

## O que foi praticado

- Criar, listar, selecionar e apagar bancos: `CREATE DATABASE`, `SHOW DATABASES`, `USE`, `DROP DATABASE IF EXISTS`
- Criar e consultar tabelas: `CREATE TABLE`, `SHOW TABLES`, `DESCRIBE`
- Alterar tabelas: `ALTER TABLE` com `ADD`, `MODIFY`, `RENAME COLUMN` e `ADD CONSTRAINT`
- Tipos de dados: `INT`, `VARCHAR`, `CHAR`, `DECIMAL`, `DATE`, `TIME`, `DATETIME`, `YEAR`, `BOOLEAN`
- Restrições: `PRIMARY KEY` (simples e composta), `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `CHECK` e `DEFAULT`
- Relacionamentos 1:N e N:N (tabela associativa)

## Bancos criados

| Banco | Conteúdo |
| --- | --- |
| `dbOficina` | tabela `veiculo` (criada e depois alterada) |
| `dbEscolaIdiomas` | `curso`, `professor`, `turma`, `aluno` e `matricula` |
| `dbTreinamentoCliente` | tabela `cliente`, criada incompleta e corrigida com `ALTER TABLE` |
| `dbVeterinaria`, `dbMaterias`, `dbAcademia` | bancos de treino |

### Modelo da escola de idiomas

```
curso 1 ──< turma >── 1 professor
              │
              └──< matricula >── aluno      (aluno e turma: relação N:N)
```

Um curso tem várias turmas, um professor pode cuidar de várias turmas (mas cada turma tem um professor responsável), e um aluno pode se matricular em várias turmas. Por isso existe a tabela `matricula`, com chave primária composta (`id_aluno`, `id_turma`).

## Como executar

Abra o arquivo no MySQL Workbench (ou outro cliente MySQL) e execute os exercícios na ordem. Atenção: o exercício 6 apaga o banco `dbVeterinaria`, e o 7 cria e apaga bancos de homologação.

---

Feito por [@womanu](https://github.com/womanu).
