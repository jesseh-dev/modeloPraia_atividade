SHOW TABLES

/* TAREFA 1 */ ------------------------------------
ALTER TABLE cliente

ADD email VARCHAR(50) NOT NULL UNIQUE,
ADD cidade VARCHAR(50) NOT NULL,
ADD estado CHAR(2) NOT  NULL,
ADD cep CHAR(8),
ADD tipoLogradouro VARCHAR(15) NOT NULL,
ADD nomeLogradouro VARCHAR(60) NOT NULL,
ADD numero VARCHAR(6) NOT NULL,
ADD complemento VARCHAR(30)

/* TAREFA 2 */ ------------------------------------
SELECT * FROM cliente

INSERT INTO cliente 
(nomeCliente, cpf, email, cidade, estado, cep, tipoLogradouro, nomeLogradouro, numero, complemento)
VALUES 
('Donald', '48275910364', 'donald@uol.com.br', 'Santos', 'SP', '11000000', 'Rua', 'das Gaivotas', '100', 'Casa'),
('Margarida', '90731465821', 'margarida@uol.com.br', 'São Vicente', 'SP', '11300000', 'Avenida', 'Praia Azul', '200', NULL),
('Patinhas', '15648290735', 'patinhas@uol.com.br', 'Florianópolis', 'SC', '88000000', 'Rua', 'do Ouro', '300', 'Casa'),
('Huguinho', '73920518466', 'huguinho@gmail.com', 'Santos', 'SP', '11050000', 'Rua', 'das Palmeiras', '150', NULL),
('Luizinho', '86412059377', 'luizinho@gmail.com', 'Praia Grande', 'SP', '11700000', 'Avenida', 'Beira Mar', '400', NULL),
('Zezinho', '29174685039', 'zezinho@gmail.com', 'São Vicente', 'SP', '11350000', 'Rua', 'do Porto', '250', 'Casa'),
('Pardal', '60591827413', 'pardal@uol.com.br', 'Santos', 'SP', '11070000', 'Rua', 'das Invenções', '75', 'Casa'),
('Zé Carioca', '31840759682', 'zecarioca@yahoo.com', 'Rio de Janeiro', 'RJ', '20000000', 'Rua', 'da Lapa', '500', 'Casa'),
('Mickey', '97026148355', 'mickey@hotmail.com', 'Recife', 'PE', '50000000', 'Avenida', 'Boa Viagem', '900', NULL),

/* TAREFA 3 */ ---------------------------------
INSERT INTO cliente 
(nomeCliente, cpf, email, cidade, estado, cep, tipoLogradouro, nomeLogradouro, numero, complemento)
VALUES
('Minie', '12345678901', 'minie@gmail.com', 'Recife', 'PE', '50030120', 'Rua', 'das Flores', '123', 'Apto 101'),
('Pateta', '23456789012', 'pateta@gmail.com', 'Fortaleza', 'CE', '60040010', 'Avenida', 'Beira Mar', '456', 'Apto 202'),
('Branca de Neve', '34567890123', 'brancadeneve@hotmail.com', 'São Joaquim', 'SC', '88600000', 'Rua', 'das Macieiras', '78', 'Casa'),
('Aladin', '45678901234', 'aladin@gmail.com', 'Belém', 'PA', '66015000', 'Travessa', 'das Esmeraldas', '890', 'Apto 303'),
('Cinderela', '56789012345', 'cinderela@hotmail.com', 'Goiânia', 'GO', '74000000', 'Rua', 'do Encanto', '45', 'Casa'),
('Mulan', '67890123456', 'mulan@gmail.com', 'Rio das Ostras', 'RJ', '28890000', 'Avenida', 'Atlântica', '321', 'Apto 12'),
('Moana', '78901234567', 'moana@gmail.com', 'Paraty', 'RJ', '23970000', 'Rua', 'do Mar', '654', 'Casa'),
('Asnésio', '89012345678', 'asnesio@uol.com.br', 'Belo Horizonte', 'MG', '30110000', 'Avenida', 'Afonso Pena', '1000', 'Sala 405'),
('Maga Patalógica', '90123456789', 'magapatalogica@gmail.com', 'Cubatão', 'SP', '11500000', 'Rua', 'das Bruxas', '77', 'Casa'),
('Capitão Boeing', '01234567890', 'cap.boeing@uol.com.br', 'Manaus', 'AM', '69000000', 'Avenida', 'Eduardo Ribeiro', '150', 'Casa'),
('Pão Duro Mac Money', '11223344556', 'paoduromacmoney@ig.com.br', 'Osasco', 'SP', '06010000', 'Rua', 'do Ouro', '999', 'Apto 808');

/* TAREFA 4 */ ----------------------------------
SELECT * FROM funcionario

INSERT INTO funcionario
(nomeFuncionario, cpf, celular)
VALUES
('Cebolinha', '65432198761', '13919191911'),
('Cascão', '79846513232', '13926487153'),
('Chico Bento', '65432198711', '13919191912')

/* TAREFA 5 */ -----------------------------------
SELECT * FROM equipamento
 
INSERT INTO equipamento
(nomeEquipamento, qtd, valorHora)
VALUES
('Cadeira 02 Posições','50','2'),
('Cadeira 04 Posições','100','3.5'),
('Guarda Sol P','40','2'),
('Guarda Sol G','60','3'),
('Mesinha','30','1.5')

/* TAREFA 6 */ -------------------------------------
SELECT * FROM aluguel

/* Inserir o aluguel */
INSERT INTO aluguel
(idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES
(12, 1, '2024-12-08 08:00:00', '2024-12-08 08:00:00' , 2.00, 2.00, 1, 'PIX', NULL);

/* Equipamento alugado */
INSERT INTO aluguelequipamento
(idAluguel, idEquipamento, valorItem, valorUnitario, qtd)
VALUES
(1, 1, 2.00, 2.00, 1);

/* Atualiza estoque */
UPDATE Equipamento
SET qtd = qtd - 1
WHERE idEquipamento = 1;


/* TAREFA 7 */ ------------------------------------- 


INSERT INTO aluguel
(idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao,  valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES
(9, 3, '2024-12-10 08:00:00', NULL, 10.00, 0.00, 0, NULL, NULL);


/* Aluguel de 2 cadeiras 4 posições */
INSERT INTO aluguelequipamento
(idAluguel, idEquipamento, valorItem, valorUnitario, qtd)
VALUES
(2, 2, 7.00, 3.50, 2);

/* Aluguel 1 guarda sol G */
INSERT INTO AluguelEquipamento
(idAluguel, idEquipamento, valorItem, valorUnitario, qtd)
VALUES
(2, 4, 3.00, 3.00, 1);

/* Atualição do estoque */
UPDATE equipamento
SET qtd = qtd - 2 
WHERE idEquipamento = 2;
 
UPDATE equipamento 
SET qtd = qtd - 1 
WHERE idEquipamento = 4;


/* TAREFA 8 */ ------------------------------------- 


/* CLIENTE 1 */
INSERT INTO aluguel
(idAluguel, idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao,  valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES
(3, 5, 1, '2024-12-27 08:00:00', NULL, 2.50, 0.00, 0, NULL, NULL);

INSERT INTO AluguelEquipamento
(idAluguel, idEquipamento, valorItem, valorUnitario, qtd)
VALUES
(3, 3, 2.50, 2.50, 1);


/* CLIENTE 2 */
INSERT INTO aluguel
(idAluguel, idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao,  valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES
(4, 7, 1, '2024-12-27 08:05:00', NULL, 2.50, 0.00, 0, NULL, NULL);

INSERT INTO AluguelEquipamento
(idAluguel, idEquipamento, valorItem, valorUnitario, qtd)
VALUES
(4, 3, 2.50, 2.50, 1);


/* CLIENTE 3 */
INSERT INTO aluguel
(idAluguel, idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao,  valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES
(5, 8, 1, '2024-12-27 08:10:00', NULL, 2.50, 0.00, 0, NULL, NULL);

INSERT INTO AluguelEquipamento
(idAluguel, idEquipamento, valorItem, valorUnitario, qtd)
VALUES
(5, 3, 2.50, 2.50, 1);


/* Atualização do estoque */
UPDATE equipamento
SET qtd = qtd - 3
WHERE idEquipamento = 3;


/* TAREFA 9 */ ------------------------------------- 


/* CLIENTE 13 */
INSERT INTO aluguel
(idAluguel, idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES
(6, 13, 3, '2024-12-28 08:00:00', NULL, 10.00, 0.00, 0, NULL, NULL);

INSERT INTO aluguelequipamento
(idAluguel, idEquipamento, valorItem, valorUnitario, qtd)
VALUES (6, 2, 7.00, 3.50, 2);

INSERT INTO aluguelequipamento
VALUES (6, 4, 3.00, 3.00, 1);


/* CLIENTE 14 */
INSERT INTO aluguel
(idAluguel, idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES (7, 14, 3, '2024-12-28 08:05:00', NULL, 10.00, 0.00, 0, NULL, NULL);

INSERT INTO aluguelequipamento
(idAluguel, idEquipamento, valorItem, valorUnitario, qtd)
VALUES (7, 2, 7.00, 3.50, 2);

INSERT INTO aluguelequipamento
VALUES (7, 4, 3.00, 3.00, 1);


/* CLIENTE 15 */
INSERT INTO aluguel
(idAluguel, idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES (8, 15, 3, '2024-12-28 08:10:00', NULL, 10.00, 0.00, 0, NULL, NULL);

INSERT INTO aluguelequipamento
(idAluguel, idEquipamento, valorItem, valorUnitario, qtd)
VALUES (8, 2, 7.00, 3.50, 2);

INSERT INTO aluguelequipamento
VALUES (8, 4, 3.00, 3.00, 1);


/* CLIENTE 16 */
INSERT INTO aluguel
(idAluguel, idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES (9, 16, 3, '2024-12-28 08:15:00', NULL, 10.00, 0.00, 0, NULL, NULL);

INSERT INTO aluguelequipamento
(idAluguel, idEquipamento, valorItem, valorUnitario, qtd)
VALUES (9, 2, 7.00, 3.50, 2);

INSERT INTO aluguelequipamento
VALUES (9, 4, 3.00, 3.00, 1);


/* CLIENTE 17 */
INSERT INTO aluguel
(idAluguel, idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES (32, 17, 3, '2024-12-28 08:20:00', NULL, 10.00, 0.00, 0, NULL, NULL);

INSERT INTO aluguelequipamento
(idAluguel, idEquipamento, valorItem, valorUnitario, qtd)
VALUES (32, 2, 7.00, 3.50, 2);

INSERT INTO aluguelequipamento
VALUES (32, 4, 3.00, 3.00, 1);


/* CLIENTE 18 */
INSERT INTO aluguel
(idAluguel, idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES (33, 18, 3, '2024-12-28 08:25:00', NULL, 10.00, 0.00, 0, NULL, NULL);

INSERT INTO aluguelequipamento
(idAluguel, idEquipamento, valorItem, valorUnitario, qtd)
VALUES (33, 2, 7.00, 3.50, 2);

INSERT INTO aluguelequipamento
VALUES (33, 4, 3.00, 3.00, 1);


/* UPDATE DO ESTOQUE */
UPDATE equipamento
SET qtd = qtd - 12
WHERE idEquipamento = 2;

UPDATE equipamento
SET qtd = qtd - 6
WHERE idEquipamento = 4;


/* TAREFA 10 */ -------------------------------------


SELECT nomeCliente, email FROM cliente
ORDER BY nomeCliente;


/* TAREFA 11 */ -------------------------------------

SELECT nomeFuncionario, celular FROM funcionario
ORDER BY nomeFuncionario ASC


/* TAREFA 12 */ -------------------------------------

SELECT * FROM aluguel
ORDER BY dataHoraRetirada;


/* TAREFA 13 */ -------------------------------------

SELECT * FROM aluguel
ORDER BY dataHoraRetirada;


/* TAREFA 14 */ -------------------------------------

SELECT nomeCliente, cidade, estado FROM cliente
WHERE cidade IN ('Santos', 'São Vicente', 'Praia Grande', 'Guarujá', 'Cubatão', 'Mongaguá', 'Itanhaém', 'Peruíbe')
ORDER BY nomeCliente ASC;


/* TAREFA 15 */ -------------------------------------

SELECT nomeEquipamento, qtd FROM Equipamento
ORDER BY qtd DESC;


/* TAREFA 16 */ -------------------------------------

SELECT nomeCliente, estado FROM cliente
WHERE estado <> 'SP'


/* TAREFA 17 */ -------------------------------------

SELECT nomeCliente FROM cliente
WHERE nomeCliente LIKE 'A%';


/* TAREFA 18 */ -------------------------------------

SELECT * FROM cliente
WHERE nomeCliente LIKE 'M%'
AND estado = 'PE';


/* TAREFA 19 */ -------------------------------------

SELECT nomeEquipamento, qtd FROM Equipamento
WHERE nomeEquipamento LIKE 'Cadeira%'
ORDER BY qtd DESC;


/* TAREFA 20 */ -------------------------------------

SELECT * FROM aluguel
WHERE dataHoraRetirada BETWEEN '2024-12-25 00:00:00' AND '2024-12-31 23:59:59'
ORDER BY dataHoraRetirada ASC;






/*DESAFIO Como inserir datas no SQL de forma que fiquem corretas? 

R: Respeitar o formato americano de datas (ano/mes/dia) */



