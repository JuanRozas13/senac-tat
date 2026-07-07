# Gabarito — Atividade Prática de SELECT, GROUP BY, HAVING e Funções Agregadas

> Baseado nas tabelas `alunos` (id, nome, profissao, nascimento, sexo, peso, altura, nacionalidade) e `cursos` (idcursos, nome, descricao, carga, totaulas, ano) do banco `pessoas`.

---

## Bloco 1 — Slides 1 a 3

**1) Nome de todas as mulheres, em ordem alfabética.**
```sql
select nome from alunos
where sexo = 'f'
order by nome;
```

**2) Todos os dados dos alunos nascidos entre 01/01/1998 e 31/12/2002, ordenado pela data de nascimento.**
```sql
select * from alunos
where nascimento between '1998-01-01' and '2002-12-31'
order by nascimento;
```

**3) Nome de todos os alunos que trabalham como Enfermeiro(a).**
```sql
select nome from alunos
where profissao like 'Enfermeir%';
```
*(usa `like` para pegar tanto "Enfermeira" quanto "Enfermeiro")*

**4) Todos os dados das mulheres brasileiras cujo nome começa com a letra A.**
```sql
select * from alunos
where sexo = 'f'
and nacionalidade = 'Brasileira'
and nome like 'A%';
```

**5) Nome e nacionalidade dos homens com "Oliveira" no nome e peso maior que 80 kg.**
```sql
select nome, nacionalidade from alunos
where sexo = 'm'
and nome like '%Oliveira%'
and peso > 80;
```

**6) Maior altura entre os alunos do sexo masculino que são brasileiros.**
```sql
select max(altura) from alunos
where sexo = 'm'
and nacionalidade = 'Brasileiro';
```

**7) Média de peso de todos os alunos cadastrados.**
```sql
select avg(peso) from alunos;
```

**8) Média da altura das mulheres cadastradas.**
```sql
select avg(altura) from alunos
where sexo = 'f';
```

**9) Menor peso entre os alunos estrangeiros (não brasileiros).**
```sql
select min(peso) from alunos
where nacionalidade not in ('Brasileiro', 'Brasileira');
```

**10) Quantas mulheres possuem altura maior que 1,65 m.**
```sql
select count(*) from alunos
where sexo = 'f'
and altura > 1.65;
```

**11) Nome, profissão e nacionalidade de todos os alunos estrangeiros, em ordem alfabética pelo nome.**
```sql
select nome, profissao, nacionalidade from alunos
where nacionalidade not in ('Brasileiro', 'Brasileira')
order by nome;
```

**12) Todos os cursos com carga horária entre 40 e 60 horas, ordenando pela carga horária e nome.**
```sql
select * from cursos
where carga between 40 and 60
order by carga, nome;
```

**13) Nome e ano dos cursos cujo nome contém a palavra "Python".**
```sql
select nome, ano from cursos
where nome like '%Python%';
```

**14) Quantos cursos existem cadastrados para cada ano (2026, 2027, 2028) — três consultas com COUNT.**
```sql
select count(*) from cursos where ano = 2026;

select count(*) from cursos where ano = 2027;

select count(*) from cursos where ano = 2028;
```

**15) Nome e carga horária dos cursos com mais de 10 aulas, ordenando pela quantidade de aulas decrescente.**
```sql
select nome, carga from cursos
where totaulas > 10
order by totaulas desc;
```

**16) Nome dos alunos brasileiros, peso entre 70 e 90 kg, altura maior ou igual a 1,75 m, ordenados pelo nome.**
```sql
select nome from alunos
where nacionalidade in ('Brasileiro', 'Brasileira')
and peso between 70 and 90
and altura >= 1.75
order by nome;
```

**17) Cursos com carga horária de 24, 32 ou 40 horas, dos anos 2026 ou 2027, ordenados por ano e nome.**
```sql
select * from cursos
where carga in (24, 32, 40)
and ano in (2026, 2027)
order by ano, nome;
```

**18) Profissões diferentes cadastradas na tabela alunos, em ordem alfabética.**
```sql
select distinct profissao from alunos
order by profissao;
```

**19) Nacionalidades diferentes existentes na tabela alunos, em ordem alfabética.**
```sql
select distinct nacionalidade from alunos
order by nacionalidade;
```

**20) Maior carga horária, menor carga horária, média e soma de todas as cargas horárias.**
```sql
select
  max(carga) as maior_carga,
  min(carga) as menor_carga,
  avg(carga) as media_carga,
  sum(carga) as soma_carga
from cursos;
```
*(ou em quatro consultas separadas, se preferirem ver cada uma isoladamente: `select max(carga) from cursos;`, `select min(carga) from cursos;`, `select avg(carga) from cursos;`, `select sum(carga) from cursos;`)*

---

## Bloco 2 — Slides 4 e 5 (GROUP BY / HAVING)

**1) Todas as profissões cadastradas e a quantidade de alunos em cada uma.**
```sql
select profissao, count(*) from alunos
group by profissao;
```

**2) Quantos alunos do sexo masculino e quantos do sexo feminino nasceram após 01/01/2000.**
```sql
select sexo, count(*) from alunos
where nascimento > '2000-01-01'
group by sexo;
```

**3) Quantidade de alunos por sexo.**
```sql
select sexo, count(*) from alunos
group by sexo;
```

**4) Agrupar os alunos pela altura, mostrando quantas pessoas possuem peso superior a 80 kg. Exibir apenas as alturas maiores que a média de altura de todos os alunos.**
```sql
select altura, count(*) from alunos
where peso > 80
group by altura
having altura > (select avg(altura) from alunos);
```

**5) Carga horária dos cursos e a quantidade de cursos em cada carga horária. Exibir apenas as cargas com mais de 5 cursos.**
```sql
select carga, count(*) from cursos
group by carga
having count(*) > 5;
```

**6) Ano dos cursos e a quantidade de cursos cadastrados em cada ano. Exibir apenas os anos cuja quantidade seja maior que a média de cursos por ano.**
```sql
select ano, count(*) from cursos
group by ano
having count(*) > (
  select avg(qtd) from (
    select count(*) as qtd from cursos group by ano
  ) as sub
);
```
*(a dica pede AVG(), mas como a média precisa ser "de cursos por ano" — ou seja, a média das contagens — é necessário usar uma subconsulta com uma subquery interna que agrupa e conta primeiro)*

---

## Slide 5 — continuação (Desafios)

**7) Quantidade de alunos por sexo, considerando apenas aqueles com altura acima da média de altura de todos os alunos.**
```sql
select sexo, count(*) from alunos
where altura > (select avg(altura) from alunos)
group by sexo;
```

**8) Quantidade de cursos existentes em cada quantidade de aulas (totaulas), exibindo apenas os que possuem mais de 8 cursos.**
```sql
select totaulas, count(*) from cursos
group by totaulas
having count(*) > 8;
```

**9) Quantidade de cursos por ano, considerando apenas os cursos com carga horária maior ou igual a 40 horas.**
```sql
select ano, count(*) from cursos
where carga >= 40
group by ano;
```

**10) Cargas horárias dos cursos e a quantidade de cursos em cada carga, exibindo apenas as cargas maiores que a média da carga horária de todos os cursos.**
```sql
select carga, count(*) from cursos
group by carga
having carga > (select avg(carga) from cursos);
```

---

## Observações importantes

- **Questão 6 do bloco 2** é a mais complexa: `HAVING count(*) > (select avg(carga) from cursos)` estaria **errado**, pois compararia a *contagem de cursos por ano* com a *média de carga horária* — grandezas diferentes. É preciso primeiro calcular a média das contagens por ano (subconsulta aninhada).
- Em vários exercícios (`nacionalidade = 'Brasileiro'`), lembre que os dados têm `'Brasileiro'` (masculino) e `'Brasileira'` (feminino) como valores distintos — por isso uso `IN ('Brasileiro','Brasileira')` quando a pergunta não especifica o sexo.
- Se o seu MySQL tiver o modo `ONLY_FULL_GROUP_BY` ativado (padrão desde a versão 5.7), qualquer coluna no `SELECT` que não esteja no `GROUP BY` nem dentro de uma função agregada vai gerar erro — todas as consultas acima já foram escritas respeitando essa regra.