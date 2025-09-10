CREATE DATABASE bd_clientes; -- Cria um banco de dados

CREATE TABLE clientes (
    id int(4) AUTO_INCREMENT,
    nome varchar(50) NOT NULL,
    email varchar(50) NOT NULL,
    PRIMARY KEY (id)
);

ALTER TABLE clientes RENAME TO Clientes; -- Renomeia a tabela para oque voce alterou

ALTER TABLE Clientes ADD  telefone varchar(15) NOT NULL; -- Adicionar uma nova coluna

ALTER TABLE Clientes DROP COLUMN telefone; -- Remove a coluna

INSERT INTO Clientes (id, nome, email) Values (30, 'Gabriel', 'gabriel2414@gmail.com'); -- Inserir os dados a tabela

SELECT * FROM Clientes; -- Mostrar todos da tabela cliente

UPDATE Clientes SET email = 'novoEmail@gmail.com' WHERE id = 31; -- Atualizar o email do cliente com id escolhido

SELECT * FROM Clientes WHERE ID = 31; -- Selecionar o cliente com id escolhido

DELETE FROM Clientes WHERE ID = 31; --Deletar cliente com id escolhido

SELECT id, nome AS preciso FROM Clientes; -- Renomear a coluna "nome e id" para "preciso" e chamar-las juntos

SELECT coluna1 + coluna2 as soma from numeros; -- Somar coluna1 e coluna2

SELECT SUM (coluna1) AS total_vendas from numeros; -- Somar todos os valores da coluna1

SELECT count(*) as total_venda from numeros; -- Contar todos os registros da tabela


INSERT INTO estados (id_estado, nome_estado)
VALUES (1, 'Sao Paulo'),  (2, 'Rio De Janeiro'),  (3, 'Minas Gerais') -- inserindo estados

CREATE table pessoas (
	id INT PRIMARY KEY,
  	nome varchar (100),
  	id_estado INT,
  	FOREIGN KEY (id_estado) REFERENCES estados(id_estado)
)

insert into pessoas (id, nome, id_estado) values (1, 'gabriel', 2) -- usando chave estrangeira

SELECT pessoas.id, pessoas.nome, estados.nome_estado from pessoas
JOIN estados on pessoas.id_estado = estados.id_estado -- juntando tabelas