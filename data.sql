drop database pessoas;
/*AULA 1 - 15/06/2026*/

create database pessoas;

use pessoas;

create table estudantes(
nome varchar(30), 
idade tinyint(3),
sexo varchar(2),
peso float,
altura float,
nacionalidade varchar(20)
);

describe estudantes;
desc estudantes;

/*___________________________________________________
AULA 2 - 16/06/2026*/
/*Comentários*/

create database pessoas
default character set utf8
default collate utf8_general_ci;

use pessoas;

create table estudantes(
id int not null auto_increment,
nome varchar(30) not null,
nascimento date,
sexo enum('m','f','o'),
peso decimal(5,2),
altura decimal(3,2),
nacionalidade varchar(20) default 'Brasileiro',
primary key (id)
) default charset = utf8;

drop table estudantes;

describe estudantes;
desc estudantes;

insert into estudantes
(id, nome, nascimento, sexo, peso, altura, nacionalidade)
values
('1', 'Sirlene Santos', '1979-08-10', 'f', '64.5', '1.56', 'Brasileiro');

insert into estudantes
(id, nome, nascimento, sexo, peso, altura, nacionalidade)
values
(default, 'Sirlene Sanches', '1979-08-10', 'f', '64.5', '1.56', 'Brasileiro');

select * from estudantes;

insert into estudantes
(nome, nascimento, sexo, peso, altura, nacionalidade)
values
('Adriano Sanches', '1975-08-22', 'm', '84.5', '1.76', default);

select * from estudantes;

insert into estudantes values
(default,'Sidney Hypolito', '1965-09-24', 'm', '94.5', '1.86', default),
(default, 'Luciana Zingareli', '2002-12-24', 'o', '54.5', '1.66', 'Espanhola'),
(default, 'Gabriela Gimenes', '2002-12-05', 'f', '62.5', '1.55', 'Brasileira');

/*_________________________________________________
AULA 3 - 22/06/2026*/

drop table estudantes;
describe estudantes;
select * from estudantes;

/*ALTER TABLE*/
alter table estudantes
add column profissao varchar(10);

insert into estudantes values
(default, 'Adriano Sanches', '1975-08-22', 'm', '84.5', '1.76', default, 'Desenvolvedor');

alter table estudantes
drop column profissao;

desc estudantes;

alter table estudantes
add column profissao varchar(10);

alter table estudantes
add column profissao varchar(10) after nome;

alter table estudantes 
add column codigo int first;

alter table estudantes
drop column codigo;

alter table estudantes
modify column profissao varchar(20);

desc estudantes;
select * from estudantes;

alter table estudantes
modify column profissao varchar(30) not null;

alter table estudantes
modify column profissao varchar(30) not null default '';

alter table estudantes
change column profissao prof varchar(30) not null default '';

alter table estudantes
rename to alunos;

desc alunos;

create table if not exists cursos(
nome varchar(30) not null unique,
descricao text,
carga int unsigned,
totaulas int,
ano year default '2026'
) default charset = utf8;

create table if not exists alunos(
testando varchar(10)
);

desc alunos;
desc cursos;

alter table cursos
add column idcursos int first;

alter table cursos
add primary key (idcursos);

desc cursos;

/*_________________________________________________
AULA 4 - 23/06/2026*/

alter table cursos
modify idcursos int not null auto_increment;


insert into cursos values
(default, 'Algoritmos', 'Lógica de programação. Você aprenderá sobre o desenvolvimento de soluções com aplicação da lógica de programação, que permite a criação de softwares amigáveis, seguros e funcionais.',
'40', '10', '2026'),

(default, 'Excel Essencial', 'Você aprenderá a criar planilhas e tabelas, fazer gráficos simples, além de salvar arquivos em nuvem e realizar cálculos usando fórmulas e funções de Excel básico.',
'40', '10', '2026'),

(default, 'Excel Avçado I',
'Você aprofundará conhecimentos em funções do Excel avançado para otimizar cálculos e facilitar a construção de planilhas, banco de dados, relatórios e gráficos.',
'24', '6','2026'),

(default, 'Excel Avado II',
'Você saberá mais sobre ferramentas avançadas e em recursos de banco de dados no Excel para automatizar tarefas e aprimorar consultas, relatórios, gráficos e cálculos.', 
'24', '6','2026'),

(default, 'Form Excel: do básico ao avançado',
'Você aprenderá a inserir informações em planilhas, usando recursos, funções e ferramentas avançadas do Excel 365 para criar gráficos, fazer cálculos e manipular dados.',
'72', '18','2026'),

(default, 'Desenvvidor Web Front-end 1',
'Você aprenderá a planejar e desenvolver sites responsivos com imagens.',
'60', '15','2026'),

(default, 'Desenvolvedor GeWeb Front-end 2: JavaScript',
'Você aprenderá como utilizar a codificação JavaScript para criar e usar recursos básicos de interatividade em um site.',
'40', '12','2026'),

(default, 'PHP co MySQL',
'Você aprenderá a desenvolver sistemas computacionais e websites com recursos da linguagem de programação PHP e do gerenciador de banco de dados MySQL.', 
'40', '12','2025'),

(default, 'Lógica de Programação Direcionada a PHP',
'Você aprenderá a criar algoritmos e desenvolver aplicações e sistemas web com a linguagem de programação PHP.',
'40', '12','2025'),

(default, 'PHP',
'Você aprenderá a desenvolver sistemas computacionais e websites com recursos da linguagem de programação PHP.',
'24', '6','2025'),

(default, 'PHP4',
'Você aprenderá a desenvolver sistemas computacionais e websites com recursos da linguagem de programação PHP.',
'32', '8','2025'),

(default, 'Photoshop',
'Você aprenderá como tratar, manipular e editar imagens, utilizando filtros, cores, efeitos de camada e demais recursos do Adobe Photoshop.',
'36', '9','2025'),

(default, 'Phot para Mídias Sociais',
'Você aprenderá técnicas de criação, edição, composição e exportação de conteúdo gráfico para mídias sociais, utilizando recursos e ferramentas do Adobe Photoshop.',
'36', '9','2025'),

(default, 'Pthon',
'Você aprenderá a desenvolver programação web por meio da linguagem Python.',
'32', '8','2025'),

(default, 'Python I - funentos',
'Você aprenderá a desenvolver programação web por meio da linguagem Python, que possibilita a pesquisa e a extração de dados de páginas da internet.',
'2', '11','2025'),

(default, 'Python II - desenvolvendo aplicações web',
'Você aprenderá a desenvolver soluções para a web aplicando linguagem Python em framework de projetos de software e a manipular banco de dados.',
'3', '15','2025'),

(default, 'Introdução à Linem Java',
'Você aprenderá a prog aplicações básicas com a linguagem Java.',
'440', '10','2027'),

(default, 'Fação Front-end',
'Você aprenderá a planejar e produzir site com imagens, linguagem HTML5, CSS3 e Web Semântica usando codificação JavaScript.',
'108', '27','2027'),

(default, 'Desenvolvedor Web Back-end: NodeJs',
'Você aprenderá a configurar ambiente Node.js, desenvolvendo código JavaScript e executando no back-end. Também criará APTI Rest para acessar banco de dados e atender requisições HTTPs.',
'48', '12','2027'),

(default, 'POO',
'Curso de Programação Orientada ao Objeto',
'60', '15','2027'),

(default, 'C++',
'Curso de C++',
'40', '10','2027'),

(default, 'C#', 'Curso de C#', '24', '6','2027'),

(default, 'PowerPoint', 'Curso completo de PowerPoint', 
'24', '6','2027'),

(default, 'Word', 'Curso completo de Word',
'24', '6', '2023'),

(default, 'Pacote Office',
'Curso de Word, PowerPoint e Excel',
'60','15','2027'),


(default, 'Hardware',
'Curso de Montagem e Manutenção de Computadores',
'36','9','2027'),

(default, 'Redes',
'Curso de Redes para Iniciantes0',
'40','10','2027'),

(default, 'Segurança da Informação',
'Curso de Segurança',
'16','4','2027');

select * from cursos;

alter table cursos
modify column nome varchar(100) not null unique;

update cursos
set nome = 'Algoritmos'
where idcursos = 1;

update cursos
set nome = 'Excel Essencial', carga = '48', totaulas = '12'
where idcursos = 2;

update cursos
set ano = '2026'
where ano = '2030';

delete from cursos
where idcursos = '8';

select * from cursos;

delete from cursos
where ano = '2030';

/*_______________________________________________
AULA - 25/06/2026*/

/*banco pessoas
tabela alunos
tabela cursos

Manipulação de linhas: update, delete e truncate */
truncate cursos;

select * from cursos;
select * from cursos;
select * from alunos;
describe cursos;
desc alunos;

drop table cursos; /*apago estrutura tabela e registros*/
truncate table cursos; /*apago os registros*/

/*BKP*/

/*Despois do bkp - apaga todo o banco*/
drop database pessoas;

/*Adiciona o banco novamente com o bkp*/
use pessoas;
desc cursos;
desc alunos;
select * from cursos;
select * from alunos;


/*Atividade para entregar até dia 26/06/2026
ATIVIDADE AVALIAÇÃO
Conteúdos que devem ser utilizados
•	CREATE DATABASE 
•	USE 
•	CREATE TABLE 
•	PRIMARY KEY 
•	AUTO_INCREMENT 
•	NOT NULL 
•	DEFAULT 
•	ENUM 
•	INSERT INTO 
•	ALTER TABLE 
•	UPDATE 
•	DELETE 
•	SELECT 
•	DESCRIBE 
•	TRUNCATE 
•	BACKUP

Exercício 1 – Criando um banco de dados completo
Crie um banco de dados chamado escola.
Em seguida:
1.	Utilize o banco criado. 
2.	Crie uma tabela chamada professores com os seguintes campos: 
	o	id 
	o	nome
	o	disciplina
	o	salario 
	o	nacionalidade - padrão "Brasileiro") 

3.	Exiba a estrutura da tabela. 
4.	Insira pelo menos 5 professores. 
________________________________________
Exercício 2 – Alterando a estrutura da tabela
Utilizando a tabela professores:
1.	Adicione uma coluna chamada email após o campo nome. 
2.	Altere o tamanho do campo email para 80 caracteres. 
3.	Renomeie a coluna email para contato. 
4.	Adicione uma coluna chamada telefone como a primeira coluna da tabela. 
5.	Remova a coluna telefone. 
6.	Exiba novamente a estrutura da tabela. 
________________________________________
Exercício 3 – Manipulando registros
Na tabela professores:
1.	Atualize o salário do professor de id = 3 para 6500,00. 
2.	Atualize a disciplina do professor de id = 2 para Banco de Dados. 
3.	Exclua o professor de id = 5. 
4.	Liste todos os registros. 
________________________________________
Exercício 4 – TRUNCATE
Após inserir vários registros na tabela professores:
1.	Execute o comando TRUNCATE na tabela. 
2.	Verifique se a tabela ficou vazia. 
3.	Insira novamente um professor. 
4.	Observe o valor do AUTO_INCREMENT após o TRUNCATE. 
5.	Explique, com suas palavras, a diferença entre: 
	o DELETE; 
	o TRUNCATE; 
	o DROP TABLE. 
________________________________________
Exercício 5 – Criando Tabela
1.	Crie uma tabela chamada estudantes com os seguintes campos: 
	o id 
	o nome
	o e-mail
	o turma
	o nacionalidade - padrão "Brasileiro") 
    
2.	Exiba a estrutura da tabela. 
3.	Insira pelo menos 5 estudantes. 
________________________________________
Exercício 6 – Backup e restauração
Parte A – Backup
Utilizando o banco escola:
1.	Faça um backup completo do banco. 
2.	Salve o arquivo com o nome: backup_escola.sql
________________________________________
Parte B – Testando o backup
1.	Exclua o banco de dados escola. 
2.	Importe o banco chamado escola. 
3.	Verifique se as tabelas e os registros voltaram corretamente. 
________________________________________
 
Atividade Prática – Banco de Dados PetShop
Situação-Problema
Um pet shop deseja informatizar o cadastro de seus animais, clientes e serviços oferecidos.
Crie um banco de dados chamado petshop contendo 3 tabelas.

1ª Tabela – clientes
Crie a tabela com os seguintes campos:
	• id_cliente	
	• nome	
	• telefone	
	• cidade	
	• estado	

Regras:
	• id_cliente é a chave primária. 
	• nome é obrigatório. 
	Insira 20 clientes.
________________________________________
2ª Tabela – animais
Crie a tabela com os seguintes campos:
	• id_animal	
	• nome	
	• especie	
	• idade	
	• peso	

Regras:
	• id_animal é a chave primária. 
	• nome é obrigatório. 
	Insira 10 animais.
________________________________________
3ª Tabela – servicos
Crie a tabela com os seguintes campos:
	• id_servico	
	• nome	
	• preco	
	• duracao	
	• categoria	

Regras:
	• id_servico é a chave primária. 
	• nome é obrigatório. 
	Insira 6 serviços.
________________________________________
Parte 2 – Alterações nas tabelas
Utilizando ALTER TABLE, realize as seguintes modificações.
Na tabela clientes
	• Adicione uma coluna chamada email. 
	• Altere o tamanho dessa coluna para 80 caracteres. 
	• Renomeie a coluna email para contato. 

Na tabela animais
	• Adicione uma coluna chamada cor. 
	• Defina o tamanho da coluna para 20 caracteres. 

Na tabela servicos
	• Adicione uma coluna chamada ativo do tipo: ENUM('Sim','Não') 	com valor padrão 'Sim'.
________________________________________
Parte 3 – Atualizações
Utilizando UPDATE:
	• Atualize o telefone de um cliente. 
	• Atualize o peso de dois animais. 
	• Atualize o preço de dois serviços. 
________________________________________
Parte 4 – Exclusões
Utilizando DELETE:
	• Exclua um cliente. 
	• Exclua um animal. 
	• Exclua um serviço. 
________________________________________
Parte 5 – Consultas
Execute os comandos:
	• SELECT * FROM clientes;
	• SELECT * FROM animais;
	• SELECT * FROM servicos;
	• DESC clientes;
	• DESC animais;
    • DESC servicos;
________________________________________
Parte 6 – TRUNCATE
1.	Verifique os registros da tabela servicos. 
2.	Execute:  TRUNCATE TABLE servicos;
3.	Confirme que a tabela ficou vazia. 
4.	Insira um novo serviço e observe o valor do AUTO_INCREMENT. 
________________________________________
Desafio (Vale ponto extra ⭐)
Faça três alterações diferentes utilizando ALTER TABLE, como por exemplo:
	• adicionar uma nova coluna; 
	• alterar o tipo de uma coluna; 
	• excluir uma coluna; 
	• renomear uma tabela.
*/

/*_________________________________________________
AULA - 29/06/2026 -ATIVIDADES PRÁTICAS

Sistema de Biblioteca
Situação-Problema: Uma biblioteca deseja informatizar o cadastro de seus livros, leitores e empréstimos.
Crie um banco de dados chamado biblioteca contendo 3 tabelas.

Parte 1 – Criação das tabelas

1ª Tabela – livros
Crie a tabela com os seguintes campos:
• id_livro
• titulo
• autor
• editora
• ano_publicacao

Regras:
• id_livro é a chave primária.
• Deve possuir AUTO_INCREMENT.
• titulo é obrigatório.
• ano_publicacao deve possuir valor padrão 2025.

Insira 15 livros.
___
2ª Tabela – leitores
Crie a tabela com os seguintes campos:

• id_leitor
• nome
• telefone
• cidade
• categoria

Regras
• id_leitor é chave primária.
• nome é obrigatório.
• categoria deve ser: ENUM('Aluno','Professor','Comunidade') com valor padrão Aluno.

Insira 12 leitores.
___
3ª Tabela – emprestimos
Crie a tabela com os seguintes campos:

• id_emprestimo
• livro
• leitor
• data_emprestimo
• situacao

Regras
• id_emprestimo é chave primária.
• situacao deve ser ENUM('Em andamento','Devolvido') com valor padrão Em andamento.

Insira 10 empréstimos.

__________________________________
Parte 2 – Alterações

Utilizando ALTER TABLE:

Na tabela livros
	Adicione uma coluna chamada quantidade.
	Defina valor padrão igual a 1.
	Renomeie a coluna quantidade para estoque.

Na tabela leitores
	Adicione uma coluna email.
	Altere o tamanho para VARCHAR(80).
	Renomeie email para contato.

Na tabela emprestimos
	Adicione uma coluna observacao.
	Depois exclua essa coluna.

__________________________________
Parte 3 – Atualizações

Utilizando UPDATE:
	Atualize o autor de um livro.
	Atualize a cidade de dois leitores.
	Atualize a situação de três empréstimos para Devolvido.

__________________________________
Parte 4 – Exclusões

Utilizando DELETE:
	Exclua um livro.
	Exclua um leitor.
	Exclua um empréstimo.

__________________________________
Parte 5 – Consultas

Execute:
	SELECT * FROM livros;
	SELECT * FROM leitores;
	SELECT * FROM emprestimos;
	DESC livros;
	DESC leitores;
	DESC emprestimos;

__________________________________
Parte 6 – TRUNCATE
Verifique os registros da tabela emprestimos.

Execute:
	TRUNCATE TABLE emprestimos;
	Confirme que ficou vazia.
	Insira um novo empréstimo.
	Observe o valor do AUTO_INCREMENT.

__________________________________
Parte 7 – Backup
Faça o backup do banco biblioteca.
Salve como: backup_biblioteca.sql
Exclua o banco.
Restaure o backup.
Verifique se todos os dados retornaram corretamente.


__________________________________
Desafio (Vale ponto extra ⭐)
Realize quatro alterações diferentes utilizando ALTER TABLE.

Exemplos:
	adicionar coluna;
	remover coluna;
	alterar tipo de dado;
	renomear tabela.
 
Sistema de Academia
Situação-Problema: Uma academia deseja organizar o cadastro de alunos, instrutores e modalidades.
Crie um banco de dados chamado academia contendo 3 tabelas.

Parte 1 – Criação das tabelas

1ª Tabela – alunos
•	id_aluno
•	nome
•	idade
•	telefone
•	plano

Regras:
•	id_aluno é chave primária.
•	AUTO_INCREMENT.
•	nome obrigatório.
•	plano: ENUM('Mensal','Trimestral','Semestral','Anual') - Valor padrão: Mensal
Insira 20 alunos.

___
2ª Tabela – instrutores
•	id_instrutor
•	nome
•	especialidade
•	salario
•	turno

Regras
•	id_instrutor é chave primária.
•	nome obrigatório.
•	turno: ENUM('Manhã','Tarde','Noite') - Valor padrão: Manhã

Insira 8 instrutores.

___
3ª Tabela – modalidades
•	id_modalidade
•	nome
•	valor
•	vagas
•	status

Regras
•	id_modalidade é chave primária.
•	nome obrigatório.
•	status: ENUM('Ativa','Inativa') - Valor padrão: Ativa

Insira 8 modalidades.
_________________________________________________________
Parte 2 – Alterações

Utilizando ALTER TABLE.
Na tabela alunos:
•	Adicione uma coluna email.
•	Altere para VARCHAR(100).
•	Renomeie para contato.

Na tabela instrutores:
•	Adicione uma coluna cpf.
•	Depois remova essa coluna.

Na tabela modalidades
•	Adicione uma coluna duração.
•	Defina VARCHAR(20).

_________________________________________________________
Parte 3 – Atualizações

Utilizando UPDATE:
•	Atualize o telefone de dois alunos.
•	Atualize o salário de dois instrutores.
•	Atualize o valor de três modalidades.

_________________________________________________________
Parte 4 – Exclusões

Utilizando DELETE:
•	Exclua um aluno.
•	Exclua um instrutor.
•	Exclua uma modalidade.

_________________________________________________________
Parte 5 – Consultas

Execute:
•	SELECT * FROM alunos;
•	SELECT * FROM instrutores;
•	SELECT * FROM modalidades;
•	DESC alunos;
•	DESC instrutores;
•	DESC modalidades;

_________________________________________________________
Parte 6 – TRUNCATE
Verifique os registros da tabela modalidades.

Execute:
•	TRUNCATE TABLE modalidades;
•	Confira se a tabela ficou vazia.
•	Insira uma nova modalidade.
•	Observe o comportamento do AUTO_INCREMENT.

_________________________________________________________
Parte 7 – Backup
•	Faça um backup completo do banco academia.
•	Salve com o nome: backup_academia.sql
•	Exclua o banco.
•	Faça a restauração.
•	Verifique se todas as tabelas e registros foram recuperados.

_________________________________________________________
Desafio (Vale ponto extra ⭐)

Utilizando apenas comandos SQL, faça cinco alterações diferentes com ALTER TABLE, incluindo pelo menos:
adicionar coluna;
excluir coluna;
alterar tipo de dado;
alterar nome de coluna;
renomear uma tabela.
*/

/*_________________________________________________
AULA - 30/06/2026 - SELECT*/

select * from cursos;
select * from alunos;

truncate cursos;
truncate alunos;

insert into alunos values
(default, 'Ana Beatriz Almeida Souza', 'Enfermeira', '1998-03-15', 'F', 58, 1.65, 'Brasileira'),
(default, 'Carlos Eduardo Pereira Lima', 'Engenheiro', '1995-07-22', 'M', 82, 1.78, 'Português'),
(default, 'Mariana Oliveira Santos', 'Professora', '2001-11-09', 'F', 64, 1.70, 'Brasileira'),
(default, 'João Victor Rodrigues Costa', 'Analista de Sistemas', '1997-01-30', 'M', 85, 1.80, 'Angolano'),
(default, 'Fernanda Martins Ribeiro', 'Enfermeira', '1999-05-18', 'F', 55, 1.62, 'Brasileira'),
(default, 'Lucas Henrique Alves Rocha', 'Advogado', '1996-12-03', 'M', 76, 1.75, 'Argentino'),
(default, 'Juliana Ferreira Gomes', 'Médica', '2000-08-27', 'F', 60, 1.68, 'Brasileira'),
(default, 'Pedro Henrique Barbosa Silva', 'Contador', '1994-04-14', 'M', 88, 1.82, 'Chileno'),
(default, 'Camila Dias Carvalho', 'Designer', '2002-09-06', 'F', 52, 1.60, 'Colombiana'),
(default, 'Rafael Moreira Araújo', 'Administrador', '1993-02-25', 'M', 79, 1.77, 'Brasileiro'),
(default, 'Bruna Cardoso Monteiro', 'Psicóloga', '1998-10-12', 'F', 59, 1.66, 'Portuguesa'),
(default, 'Felipe Nascimento Teixeira', 'Desenvolvedor', '1997-06-19', 'M', 90, 1.83, 'Brasileiro'),
(default, 'Larissa Batista Correia', 'Arquiteta', '2001-03-08', 'F', 63, 1.69, 'Mexicana'),
(default, 'Gabriel Mendes Lopes', 'Técnico em Informática', '1995-11-21', 'M', 74, 1.74, 'Brasileiro'),
(default, 'Isabela Ramos Fernandes', 'Nutricionista', '1999-07-02', 'F', 57, 1.63, 'Espanhola'),
(default, 'Thiago Gonçalves Vieira', 'Policial', '1996-01-17', 'M', 84, 1.79, 'Brasileiro'),
(default, 'Amanda Castro Moura', 'Farmacêutica', '2000-12-29', 'F', 61, 1.67, 'Italiana'),
(default, 'Daniel Freitas Andrade', 'Empresário', '1994-05-10', 'M', 87, 1.81, 'Brasileiro'),
(default, 'Letícia Coutinho Duarte', 'Dentista', '2002-02-13', 'F', 56, 1.64, 'Francesa'),
(default, 'Vinícius Pires Machado', 'Professor', '1993-09-24', 'M', 78, 1.76, 'Brasileiro'),
(default, 'Bianca Figueiredo Barros', 'Jornalista', '1998-04-07', 'F', 65, 1.71, 'Alemã'),
(default, 'Gustavo Campos Tavares', 'Engenheiro Civil', '1997-08-16', 'M', 92, 1.84, 'Brasileiro'),
(default, 'Natália Rezende Melo', 'Veterinária', '2001-06-05', 'F', 50, 1.59, 'Canadense'),
(default, 'Eduardo Siqueira Matos', 'Mecânico', '1995-10-28', 'M', 80, 1.77, 'Brasileiro'),
(default, 'Patricia Azevedo Brandão', 'Secretária', '1999-01-11', 'F', 62, 1.68, 'Uruguaia'),
(default, 'Rodrigo Peixoto Neves', 'Bombeiro', '1996-03-26', 'M', 75, 1.73, 'Brasileiro'),
(default, 'Caroline Antunes Borges', 'Publicitária', '2000-07-14', 'F', 66, 1.72, 'Peruana'),
(default, 'Marcelo Cavalcante Torres', 'Gerente', '1994-12-20', 'M', 95, 1.85, 'Brasileiro'),
(default, 'Beatriz Sales Pinto', 'Esteticista', '2002-05-03', 'F', 54, 1.61, 'Venezuelana'),
(default, 'André Luiz Nogueira', 'Eletricista', '1993-11-15', 'M', 83, 1.78, 'Brasileiro'),
(default, 'Sabrina Rocha Albuquerque', 'Tradutora', '1998-02-22', 'F', 58, 1.65, 'Japonesa'),
(default, 'Henrique Paiva Santana', 'Programador', '1997-09-09', 'M', 89, 1.82, 'Brasileiro'),
(default, 'Vanessa Moraes Delgado', 'Biomédica', '2001-04-18', 'F', 60, 1.66, 'Chinesa'),
(default, 'Caio César Martins', 'Motorista', '1995-06-30', 'M', 81, 1.79, 'Brasileiro'),
(default, 'Débora Cristina Lopes', 'Fisioterapeuta', '1999-08-12', 'F', 57, 1.64, 'Coreana'),
(default, 'Leonardo Franco Bastos', 'Consultor', '1996-10-04', 'M', 91, 1.83, 'Brasileiro'),
(default, 'Aline Cristina Cardoso', 'Administradora', '2000-01-27', 'F', 63, 1.70, 'Australiana'),
(default, 'Bruno Henrique Farias', 'Empresário', '1994-03-19', 'M', 98, 1.86, 'Brasileiro'),
(default, 'Tatiane Lopes Guimarães', 'Cozinheira', '2002-07-08', 'F', 55, 1.62, 'Indiana'),
(default, 'Igor Almeida Brito', 'Técnico em Redes', '1993-12-01', 'M', 77, 1.75, 'Brasileiro'),
(default, 'Renata Vieira de Souza', 'Assistente Social', '1998-05-23', 'F', 62, 1.69, 'Sul-africana'),
(default, 'Murilo Fernandes Castro', 'Analista Financeiro', '1997-11-14', 'M', 86, 1.80, 'Brasileiro'),
(default, 'Priscila Andrade Lima', 'Recepcionista', '2001-02-06', 'F', 56, 1.63, 'Argentina'),
(default, 'Alexandre Rodrigues Moreira', 'Auditor', '1995-09-17', 'M', 93, 1.84, 'Brasileiro'),
(default, 'Yasmin Silva Couto', 'Fotógrafa', '1999-04-29', 'F', 49, 1.58, 'Marroquina'),
(default, 'Jonathan Pereira Duarte', 'Vendedor', '1996-08-21', 'M', 79, 1.77, 'Brasileiro'),
(default, 'Elaine dos Santos Lima', 'Pedagoga', '2000-10-10', 'F', 61, 1.67, 'Egípcia'),
(default, 'Mateus Ribeiro da Costa', 'Engenheiro Mecânico', '1994-06-02', 'M', 88, 1.81, 'Brasileiro'),
(default, 'Raquel Martins Nunes', 'Bióloga', '2002-03-25', 'F', 53, 1.60, 'Holandesa'),
(default, 'Diego Alves Teixeira', 'Militar', '1993-07-13', 'M', 84, 1.78, 'Brasileiro'),
(default, 'Cristiane Rocha Mendes', 'Enfermeira', '1998-12-07', 'F', 59, 1.65, 'Sueca'),
(default, 'Otávio Barbosa Freitas', 'Professor', '1997-05-16', 'M', 90, 1.82, 'Brasileiro'),
(default, 'Simone Carvalho Dias', 'Contadora', '2001-01-05', 'F', 60, 1.66, 'Suíça'),
(default, 'Wellington Araújo Pinto', 'Engenheiro Elétrico', '1995-04-22', 'M', 83, 1.79, 'Brasileiro'),
(default, 'Jéssica Fernandes Ramos', 'Designer Gráfica', '1999-09-30', 'F', 57, 1.64, 'Russa'),
(default, 'Fábio Gonçalves Ribeiro', 'Empresário', '1996-02-18', 'M', 96, 1.85, 'Brasileiro'),
(default, 'Karina Batista Lopes', 'Química', '2000-06-11', 'F', 62, 1.68, 'Turca'),
(default, 'Leandro Moreira Campos', 'Analista de Dados', '1994-08-28', 'M', 92, 1.83, 'Brasileiro'),
(default, 'Talita Nogueira Santos', 'Professora', '2002-11-19', 'F', 54, 1.61, 'Estadunidense'),
(default, 'Márcio Henrique Oliveira', 'Administrador', '1993-10-09', 'M', 87, 1.80, 'Brasileiro');


insert into cursos values
(default, 'Algoritmos', 'Lógica de programação para desenvolvimento de algoritmos e soluções computacionais.', 40, 10, 2026),
(default, 'Excel Essencial', 'Criação de planilhas, gráficos, fórmulas, funções e armazenamento em nuvem.', 40, 10, 2027),
(default, 'Excel Avançado I', 'Funções avançadas para cálculos, relatórios, gráficos e banco de dados.', 24, 6, 2028),
(default, 'Excel Avançado II', 'Recursos avançados do Excel para automação e análise de dados.', 24, 6, 2026),
(default, 'Formação Excel do Básico ao Avançado', 'Curso completo de Excel 365 do nível básico ao avançado.', 72, 18, 2027),
(default, 'Desenvolvedor Web Front-end I', 'Desenvolvimento de sites responsivos utilizando HTML e CSS.', 60, 15, 2028),
(default, 'Desenvolvedor Web Front-end II JavaScript', 'Desenvolvimento de interatividade em páginas web utilizando JavaScript.', 40, 12, 2026),
(default, 'PHP com MySQL', 'Desenvolvimento de sistemas web utilizando PHP e banco de dados MySQL.', 40, 12, 2027),
(default, 'Lógica de Programação com PHP', 'Desenvolvimento de algoritmos utilizando a linguagem PHP.', 40, 12, 2028),
(default, 'PHP Básico', 'Desenvolvimento de aplicações utilizando PHP.', 24, 6, 2026),
(default, 'PHP Avançado', 'Recursos avançados da linguagem PHP para aplicações web.', 32, 8, 2027),
(default, 'Photoshop', 'Tratamento, edição e manipulação de imagens utilizando Adobe Photoshop.', 36, 9, 2028),
(default, 'Photoshop para Mídias Sociais', 'Produção de artes digitais para redes sociais.', 36, 9, 2026),
(default, 'Python', 'Desenvolvimento de aplicações utilizando linguagem Python.', 32, 8, 2027),
(default, 'Python I Fundamentos', 'Introdução à linguagem Python e seus principais recursos.', 44, 11, 2028),
(default, 'Python II Desenvolvimento Web', 'Desenvolvimento de aplicações web utilizando Python e banco de dados.', 60, 15, 2026),
(default, 'Introdução à Linguagem Java', 'Desenvolvimento de aplicações básicas utilizando Java.', 40, 10, 2027),
(default, 'Formação Front-end', 'HTML5, CSS3, JavaScript e desenvolvimento de sites responsivos.', 108, 27, 2028),
(default, 'Desenvolvedor Web Back-end Node.js', 'Desenvolvimento de APIs REST utilizando Node.js.', 48, 12, 2026),
(default, 'Programação Orientada a Objetos', 'Conceitos de orientação a objetos aplicados ao desenvolvimento de software.', 60, 15, 2027),
(default, 'C++', 'Desenvolvimento de programas utilizando a linguagem C++.', 40, 10, 2028),
(default, 'C#', 'Desenvolvimento de aplicações utilizando a linguagem C#.', 24, 6, 2026),
(default, 'PowerPoint', 'Criação de apresentações profissionais utilizando PowerPoint.', 24, 6, 2027),
(default, 'Word', 'Edição e formatação de documentos utilizando Microsoft Word.', 24, 6, 2028),
(default, 'Pacote Office', 'Curso completo de Word, Excel e PowerPoint.', 60, 15, 2026),
(default, 'Hardware', 'Montagem, manutenção e configuração de computadores.', 36, 9, 2027),
(default, 'Redes de Computadores', 'Conceitos fundamentais de redes e infraestrutura.', 40, 10, 2028),
(default, 'Segurança da Informação', 'Conceitos de proteção de dados e segurança digital.', 16, 4, 2026),
(default, 'Banco de Dados MySQL', 'Modelagem e manipulação de bancos de dados utilizando MySQL.', 40, 10, 2027),
(default, 'Banco de Dados SQL Server', 'Administração e consultas em SQL Server.', 40, 10, 2028),
(default, 'PostgreSQL', 'Desenvolvimento e administração de bancos de dados PostgreSQL.', 40, 10, 2026),
(default, 'MongoDB', 'Banco de dados NoSQL utilizando MongoDB.', 32, 8, 2027),
(default, 'Git e GitHub', 'Controle de versões e colaboração em projetos de software.', 24, 6, 2028),
(default, 'Docker', 'Criação e gerenciamento de containers para aplicações.', 32, 8, 2026),
(default, 'Linux Básico', 'Administração básica do sistema operacional Linux.', 40, 10, 2027),
(default, 'Linux Avançado', 'Administração avançada de servidores Linux.', 60, 15, 2028),
(default, 'HTML5 e CSS3', 'Desenvolvimento de páginas web modernas.', 40, 10, 2026),
(default, 'Bootstrap', 'Desenvolvimento de interfaces responsivas utilizando Bootstrap.', 24, 6, 2027),
(default, 'React.js', 'Desenvolvimento de aplicações web utilizando React.', 60, 15, 2028),
(default, 'Angular', 'Desenvolvimento de aplicações SPA utilizando Angular.', 60, 15, 2026),
(default, 'Vue.js', 'Desenvolvimento de interfaces utilizando Vue.js.', 40, 10, 2027),
(default, 'TypeScript', 'Programação utilizando TypeScript.', 32, 8, 2028),
(default, 'JavaScript Avançado', 'Recursos avançados da linguagem JavaScript.', 40, 10, 2026),
(default, 'Java Web', 'Desenvolvimento de aplicações web utilizando Java.', 60, 15, 2027),
(default, 'Spring Boot', 'Desenvolvimento de APIs REST com Spring Boot.', 60, 15, 2028),
(default, 'Android Studio', 'Desenvolvimento de aplicativos Android.', 60, 15, 2026),
(default, 'Kotlin', 'Desenvolvimento de aplicativos Android utilizando Kotlin.', 40, 10, 2027),
(default, 'Desenvolvimento Mobile Flutter', 'Desenvolvimento de aplicativos multiplataforma utilizando Flutter.', 60, 15, 2028),
(default, 'Desenvolvimento Mobile React Native', 'Desenvolvimento de aplicativos móveis utilizando React Native.', 60, 15, 2026),
(default, 'Power BI', 'Criação de dashboards e análise de dados.', 40, 10, 2027),
(default, 'Business Intelligence', 'Conceitos e ferramentas para inteligência de negócios.', 40, 10, 2028),
(default, 'Machine Learning', 'Introdução aos algoritmos de aprendizado de máquina.', 60, 15, 2026),
(default, 'Inteligência Artificial', 'Fundamentos e aplicações da inteligência artificial.', 60, 15, 2027),
(default, 'Ciência de Dados', 'Manipulação e análise de dados utilizando Python.', 60, 15, 2028),
(default, 'Desenvolvimento de APIs REST', 'Construção de APIs utilizando boas práticas de desenvolvimento.', 40, 10, 2026),
(default, 'Scrum', 'Metodologias ágeis utilizando Scrum.', 24, 6, 2027),
(default, 'Kanban', 'Organização e gerenciamento de projetos utilizando Kanban.', 16, 4, 2028),
(default, 'UX Design', 'Princípios de experiência do usuário.', 40, 10, 2026),
(default, 'UI Design', 'Desenvolvimento de interfaces modernas para aplicações.', 40, 10, 2027),
(default, 'Figma', 'Criação de protótipos e interfaces utilizando Figma.', 24, 6, 2028),
(default, 'Cloud Computing', 'Fundamentos da computação em nuvem.', 40, 10, 2026),
(default, 'AWS Fundamentos', 'Introdução aos serviços da Amazon Web Services.', 40, 10, 2027),
(default, 'Azure Fundamentos', 'Introdução aos serviços Microsoft Azure.', 40, 10, 2028),
(default, 'Google Cloud Platform', 'Introdução à plataforma Google Cloud.', 40, 10, 2026);

select * from cursos;
select * from alunos;

select * from alunos 
order by nome;

select * from alunos 
order by nome desc;

select * from alunos 
order by nome asc;

select nome, carga from cursos
order by nome;

select ano, nome from cursos
order by ano;

select nome, nacionalidade from alunos
order by nome;

select ano, nome, carga from cursos
order by ano, nome;

select * from cursos
where ano = 2026
order by nome;

select nome, totaulas from cursos
where ano = 2027
order by nome; 	

select nome, carga, ano from cursos
where ano <= 2027
order by nome; 	

select nome, carga, ano from cursos
where ano != 2027
order by nome; 
/*
= igual  
> maior 
< menor 
>= maior ou igual 
<= menor ou igual 
!= ou <> diferente (duas maneiras)
*/

select nome, carga, ano from cursos
where carga <= 24
order by nome;

select * from cursos
where totaulas between 20 and 30
order by nome;

select nome, carga from cursos
where carga between 24 and 40
order by nome;

select * from cursos
where carga in (24,32)
order by nome;

select nome, carga, totaulas from cursos
where carga > 35 and totaulas < 20
order by nome;

select nome, carga, totaulas from cursos
where carga < 35 and totaulas < 20
order by nome;

select nome, carga, totaulas from cursos
where carga < 35 or totaulas < 20
order by carga;

/*_________________________________________________
AULA - 01/07/2026 - 
Assistimos a apresentação do projeto integrado de estética*/


/*_________________________________________________
AULA - 02/07/2026 - SELECT*/

select * from cursos
where nome = 'algoritmos';

select * from cursos
where nome like 'E%';

select * from cursos
where nome like 'd%';

select * from cursos
where nome like '%e'; /*wildcards*/

select * from cursos
where nome like '%a%';

select * from cursos
where nome like '%a%';

select * from cursos
where nome not like '%a%';

select * from cursos
where nome like 'E%L';

select * from cursos
where nome like 'E%L%';

select * from cursos
where nome like 'C%_';

select * from cursos
where nome like 'ph%p';

select * from cursos
where nome like 'ph%p_';

select * from cursos
where nome like 'p_p%';

select * from cursos
where nome like 'p__t%';

select * from cursos
where nome like 'p___t%';

insert into alunos values
(default, 'Silvana Souza','Engenheira', '1980-06-04', 'f','65.8','1.65','Brasileira');

select * from alunos
where nome like '%silva%';

select * from alunos
where nome like '%_silva%';

select distinct carga from cursos;

select distinct nacionalidade from alunos;

select count(nome) from cursos;

select count(*) from alunos;

select * from cursos
where carga > 40
order by carga;

select count(nome) from cursos
where carga > 40;

select count(*) from alunos
where nacionalidade = 'Brasileiro';

select max(carga) from cursos;
select min(carga) from cursos;

select max(carga) from cursos
where ano = '2026';

select min(totaulas) from cursos
where ano = '2026';

select sum(carga) from cursos;

select sum(carga) from cursos
where ano = '2026';

select avg(carga) from cursos;

select avg(carga) from cursos
where ano = '2027';

/*_________________________________________________
AULA - 03/07/2026 - Apresentação do projeto integrador da turma TI Infraestrutura*/

/*_________________________________________________
AULA - 06/07/2026 - SELECT*/

select distinct nacionalidade from alunos;
select distinct carga from cursos
order by carga;

select carga from cursos
group by carga;

select carga, count(nome) from cursos
group by carga;

select totaulas from cursos
group by totaulas;

select totaulas, count(nome) from cursos
group by totaulas
order by totaulas;

select totaulas, count(*) from cursos
group by totaulas
order by totaulas;

select * from cursos
where totaulas = 6;

select carga, totaulas from cursos
where totaulas = '6'
group by carga;

select carga, totaulas, count(*) from cursos
where totaulas = '6'
group by carga;

select carga, totaulas, count(*) from cursos
where totaulas >= '6'
group by carga;

select nome, carga, totaulas from cursos
where totaulas = '6'
order by carga;

select ano, count(*) from cursos
group by ano
order by ano;

select carga, totaulas, count(*) from cursos
group by carga;

select carga, count(*) from cursos
group by carga;

select ano, count(*) from cursos
group by ano
order by ano;

select ano, count(*) from cursos
group by ano
having count(ano) > 21
order by ano;

select ano, carga, count(*) from cursos
group by carga
having carga > 24
order by ano;

select ano, count(*) from cursos
where carga >= 40
group by ano
having ano >= 2027
order by ano;

select avg(carga) from cursos;

select ano, carga, count(*) from cursos
where ano > 2027
group by carga
having carga > 42.4;

select ano, carga, count(*) from cursos
where ano > 2027
group by carga
having carga > (select avg(carga) from cursos);





