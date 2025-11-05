CREATE DATABASE IF NOT EXISTS BD_ALUGUEL_PRODUTOS;
USE BD_ALUGUEL_PRODUTOS;

CREATE TABLE IF NOT EXISTS CLIENTE(
	CLIENTE_ID INTEGER AUTO_INCREMENT PRIMARY KEY,
    EMAIL VARCHAR(255) NOT NULL,
    CPF VARCHAR(14) NOT NULL,
    NOME VARCHAR(255) NOT NULL,
    TELEFONE VARCHAR(15) NOT NULL
);

CREATE TABLE IF NOT EXISTS PRODUTO(
	PRODUTO_ID INTEGER AUTO_INCREMENT PRIMARY KEY,
    NOME VARCHAR(255) NOT NULL,
    DESCRICAO VARCHAR(500) NOT NULL,
    PRECO DECIMAL NOT NULL,
    QTD_DISPONIVEL INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS ALUGUEL(
	ALUGUEL_ID INTEGER AUTO_INCREMENT PRIMARY KEY,
    DATA_ALUGUEL DATE NOT NULL,
    DATA_DEVOLUCAO DATE NOT NULL,
    VALOR_TOTAL DECIMAL NOT NULL,
    FK_CLIENTE_ID INTEGER NOT NULL,
    FK_PRODUTO_ID INTEGER NOT NULL,
    FOREIGN KEY (FK_CLIENTE_ID) REFERENCES CLIENTE(CLIENTE_ID) ON DELETE CASCADE,
	FOREIGN KEY (FK_PRODUTO_ID) REFERENCES PRODUTO(PRODUTO_ID) ON DELETE CASCADE
);

-- DML - LINGUAGEM DE MANIPULAÇÃO 
-- INSERT - INSERIR
INSERT INTO CLIENTE (EMAIL,TELEFONE,CPF,NOME)
VALUES ("email@email.com","199999999","123456789","Leo");

INSERT INTO CLIENTE (NOME,EMAIL,TELEFONE,CPF)
VALUES("Gabriel","gabriel@email.com","199994154099","1234567891011");

-- SELECT - SELECIONAR
SELECT * FROM CLIENTE;

INSERT INTO CLIENTE (EMAIL,TELEFONE,CPF,NOME)
VALUES ("isabela.tessarin@gmail.com","19989535385","45486295804","Isabela Tessarin");

-- INSERIR PRODUTOS
INSERT INTO PRODUTO (NOME,DESCRICAO,PRECO,QTD_DISPONIVEL)
VALUES("MacBook M4", "Notebook Apple",4789.90,5);

INSERT INTO PRODUTO (NOME,DESCRICAO,PRECO,QTD_DISPONIVEL)
VALUES("Sansumg S24 Ultra", "Celular Sansumg",3400.99,10);

INSERT INTO PRODUTO (NOME,DESCRICAO,PRECO,QTD_DISPONIVEL)
VALUES("Iphone 11", "Celular Iphone", 5.000,12);

INSERT INTO PRODUTO (NOME,DESCRICAO,PRECO,QTD_DISPONIVEL)
VALUES("Fone","Fone Apple",2.000,8);

INSERT INTO PRODUTO (NOME,DESCRICAO,PRECO,QTD_DISPONIVEL)
VALUES("Air Tag","Rastreador Apple",1.000,100);

INSERT INTO PRODUTO (NOME,DESCRICAO,PRECO,QTD_DISPONIVEL)
VALUES("Bobbie Goods","Livro de Colorir",50.00,1000);

INSERT INTO PRODUTO (NOME,DESCRICAO,PRECO,QTD_DISPONIVEL)
VALUES("Morango do amor","Doce",14.00,100);

INSERT INTO PRODUTO (NOME,DESCRICAO,PRECO,QTD_DISPONIVEL)
VALUES("Body Splash","We Pink",29.90,2);

INSERT INTO PRODUTO (NOME,DESCRICAO,PRECO,QTD_DISPONIVEL)
VALUES("Capivara","Pelúcia",50.00,10);

INSERT INTO PRODUTO (NOME,DESCRICAO,PRECO,QTD_DISPONIVEL)
VALUES("Urso","Pelúcia",100.00,100);

INSERT INTO PRODUTO (NOME,DESCRICAO,PRECO,QTD_DISPONIVEL)
VALUES("Vodka","Smirnoff",40.00,1000);

SELECT * FROM PRODUTO;

-- INSERIR ALUGUEIS
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-09-24",
						"2025-10-01",
                        7890,
                        3,
                        2);
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-12-08",
						"2026-01-01",
                        20000,
                        1,
                        1);
                        
 INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-11-01",
						"2025-12-01",
                        10.000,
                        3,
                        5);
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-10-05",
						"2025-11-01",
                        50.000,
                        2,
                        7);                     
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-10-10",
						"2025-10-20",
                        70.000,
                        1,
                        9);                                 
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-09-15",
						"2025-10-01",
                        90.000,
                        3,
                        6);   
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-10-10",
						"2025-11-30",
                        75.000,
                        2,
                        5);  
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-11-15",
						"2025-12-30",
                        700.000,
                        1,
                        1);
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-11-10",
						"2025-11-15",
                        500.00,
                        2,
                        2);   
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-10-10",
						"2025-10-20",
                        70.000,
                        1,
                        8); 
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-12-30",
						"2026-01-20",
                        1.000,
                        2,
                        6);            
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2026-01-10",
						"2026-01-20",
                        3.000,
                        1,
                        5); 
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-10-23",
						"2025-11-03",
                        5.000,
                        1,
                        4);      
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-10-30",
						"2025-11-20",
                        7.000,
                        1,
                        3);    
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-11-12",
						"2025-11-26",
                        8.000,
                        1,
                        2);  
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-10-10",
						"2025-10-20",
                        2.000,
                        3,
                        5); 
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-09-30",
						"2025-10-10",
                        759.00,
                        3,
                        7);  
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-11-17",
						"2025-11-20",
                        500.00,
                        1,
                        3);    
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-10-30",
						"2025-11-30",
						1.500,
                        2,
                        7);   
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-12-06",
						"2025-12-23",
                        2.500,
                        1,
                        3); 
                        
INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO,
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES              (   "2025-10-13",
						"2025-10-27",
                        250.00,
                        2,
                        7);                             
                        
SELECT * FROM ALUGUEL;
                        
-- ATUALIZAR UM REGISTRO (UPDATE)
UPDATE PRODUTO
SET    PRECO = 3500
WHERE  PRODUTO_ID = 1;

UPDATE PRODUTO
SET    PRECO = 2.500
WHERE  PRODUTO_ID = 5;

UPDATE PRODUTO
SET    PRECO = 1.000
WHERE  PRODUTO_ID = 7;

UPDATE PRODUTO
SET    PRECO = 12.500
WHERE  PRODUTO_ID = 3;

UPDATE PRODUTO
SET    QTD_DISPONIVEL = 7
WHERE  PRODUTO_ID = 2;

UPDATE PRODUTO
SET    QTD_DISPONIVEL = 11
WHERE  PRODUTO_ID = 7;

UPDATE PRODUTO
SET    QTD_DISPONIVEL = 50
WHERE  PRODUTO_ID = 8;

UPDATE PRODUTO
SET    QTD_DISPONIVEL = 100
WHERE  PRODUTO_ID = 7;

UPDATE PRODUTO
SET    QTD_DISPONIVEL = 15
WHERE  PRODUTO_ID = 1;

UPDATE CLIENTE
SET    EMAIL = "Ana.Lara@gmail.com"
WHERE  CLIENTE_ID = 1;

UPDATE CLIENTE
SET    EMAIL = "Vini.Lima@gmail.com"
WHERE  CLIENTE_ID = 2;

UPDATE ALUGUEL
SET    DATA_DEVOLUCAO = "2025-02-12"
WHERE  ALUGUEL_ID = 5;

UPDATE ALUGUEL
SET    DATA_DEVOLUCAO = "2026-01-30"
WHERE  ALUGUEL_ID = 5;

UPDATE ALUGUEL
SET    DATA_DEVOLUCAO = "2026-03-24"
WHERE  ALUGUEL_ID = 2;

UPDATE ALUGUEL
SET    DATA_DEVOLUCAO = "2026-01-20"
WHERE  ALUGUEL_ID = 3;

UPDATE ALUGUEL
SET    DATA_DEVOLUCAO = "2026-02-25"
WHERE  ALUGUEL_ID = 10;

UPDATE ALUGUEL
SET    DATA_DEVOLUCAO = "2026-03-13"
WHERE  ALUGUEL_ID = 5;

UPDATE ALUGUEL
SET    DATA_DEVOLUCAO = "2026-01-27"
WHERE  ALUGUEL_ID = 9;

UPDATE ALUGUEL
SET    DATA_DEVOLUCAO = "2026-02-11"
WHERE  ALUGUEL_ID = 7;

-- APAGAR UM REGISTRO (DELETE)
DELETE FROM CLIENTE WHERE CLIENTE_ID = 1;

DELETE FROM PRODUTO WHERE PRODUTO_ID = 4;

DELETE FROM ALUGUEL WHERE ALUGUEL_ID = 3;

SELECT * FROM CLIENTE;

SELECT *
FROM   CLIENTE
WHERE  CLIENTE_ID = 2;

SELECT NOME,
       PRECO
FROM   PRODUTO
WHERE  PRODUTO_ID = 3;


