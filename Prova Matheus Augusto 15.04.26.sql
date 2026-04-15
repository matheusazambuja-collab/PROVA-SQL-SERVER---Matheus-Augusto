




--NOME: MATHEUS AUGUSTO 




--1. O que é um Banco de Dados?

--É basicamente onde podemos guardar as informações pessoais do cidadão
--deixando ela armazerna e protegida em um banco virtual dentro da maquina.

--2. Qual a diferença entre dado e informação?

--Dados são dados de pessoas, objetos , materias entreo outras, já as 
--informaçoes vem desss dados, exemplo o dado aluno, ele pode conter varias informaçoes pessoas dentro dele
--como idade nota ETC...

--3. O que é um SGBD? Cite um exemplo.
--O SGBD ele é o Guardor de dados, exemplo o banco digital
--nosso dinheiro é transferido ao banco mas não é o banco que da dinheiro
--ele so vai guardar para a retiração depois.

--4. Explique o que é uma chave primária (PRIMARY KEY).
--Traduzindo é chave primaria e ele vai ser usado para relacionar uma tabela de outra, indetificando
--cada registro da tabela.



--PARTE 2 – MODELAGEM

--Cenário:

--Uma escola precisa armazenar informações de alunos e cursos.

--Um aluno pode estar matriculado em vários cursos, e um curso pode ter vários
--alunos.

--5. Identifique:


--a) Entidades: aluno e cursos


--b) Tipo de relacionamento: INNER JOIN 


--c) Nome da tabela intermediária: Escola



--PARTE 3 – SQL BÁSICO (3,0 pontos)


--Alunos

----------------------------------

--id (INT)

--nome (VARCHAR)

--idade (INT)

--cidade (VARCHAR)



--6. Escreva o comando SQL para criar essa tabela:


CREATE TABLE Alunos(
id int IDENTITY(1,1) NOT NULL,
Nome varchar (255) NULL,
Idade int,
Cidade varchar (255) NULL
)

GO
INSERT INTO Alunos (Nome,Idade,Cidade) VALUES 
('Marco',18, 'Caxias do Sul' ),
('Matheus',14,'Caxias do Sul' ),
('Matias',16,'Caxias do Sul' ),
('Arthur', 10, 'Caxias do Sul');
GO

SELECT * FROM Alunos


--7. Insira um aluno chamado "Carlos", 18 anos, da cidade "Caxias
--do Sul":


INSERT INTO Alunos (nome,idade,cidade) VALUES ('Carlos',18,'Caxias do Sul');

--8. Liste todos os alunos cadastrados:

SELECT Nome From Alunos;

--9. Liste apenas os alunos com idade maior que 18:

SELECT * FROM Alunos
WHERE Idade >= 18



--PARTE 4 – CONSULTAS

--Tabelas:



--Clientes (id, nome)

--Pedidos (id, id_cliente, valor)

--10. Faça um SELECT com JOIN para listar o nome do cliente e o valor do pedido:


CREATE TABLE Clientes(
id int IDENTITY(1,1) NOT NULL,
Nome varchar (255) NULL,
)
go

CREATE TABLE Pedidos(
id int IDENTITY(1,1) NOT NULL,
id_cliente int, 
valor decimal (4,2)
)
go

INSERT INTO Clientes (Nome) VALUES 
('Marco'),
('Matheus');

go

INSERT INTO Pedidos (id_cliente,valor) VALUES 
(1, 20 ),
(2,10 );



SELECT 
C.Nome,
P.valor
FROM Pedidos P INNER JOIN Clientes C ON P.id = C.id


--11. Qual a diferença entre INNER JOIN e LEFT JOIN?


--O INNER JOIN vai combinar as tabelas ela vai juntar os dados das 2 em uma só ja o 
--LEFT JOIN ele vai fazer os ajustes das 2 tabelas


--12. Escreva um comando SQL para:

--Atualizar a cidade do aluno "Carlos" para "Porto Alegre":

SELECT
UPDATE Nome = Carlos
SET Cidade = 'Porto Alegre';






