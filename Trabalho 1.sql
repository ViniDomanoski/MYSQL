CREATE DATABASE up_proj_infeliz;

use up_proj_infeliz;

CREATE TABLE contas_correntes (
    id_conta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT, 
    numero_conta VARCHAR(20) NOT NULL UNIQUE,
    data_abertura DATE,
    data_ultima_movimentacao DATE,
    data_encerramento DATE,
    saldo DECIMAL(10, 2) DEFAULT 0.00,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id)
);

create table clientes (
	id int not null auto_increment primary key,
	nome varchar(20) not null,
	rgm varchar(10) not null,
	email varchar(30) not null,
	telefone varchar(20) not null,
	genero enum('M', 'F') not null,
	nascimento date not null,
	senha varchar(100) not null
);

create table movimentacoes (
	id_movitacao int not null auto_increment primary key,
	id_conta int,
	tipo_movimento enum('credito','debito')  not null,
	data_movimentacao date not null,
	descricao varchar(256), 
	valor_movimentado decimal(10,2) not null,
	foreign key (id_conta) references contas_correntes(id_conta)
);

insert into clientes values
(default, 'Allan Vogt','40658597','allanvogt693@gmail.com','41988264749','M','2006-06-01','1234'),
(default, 'Vinicius Domanoski','40731642','vinidomanoski@yahoo.com','43998391657','M','2002-06-03','4321'),
(default, 'Vitor Krachinski','40394620','vitoremanuel2408@gmail.com','4797806551','M','2003-08-24','2408'),
(default, 'Alexandre Douve','41055837','ettuosalexandre@gmail.com','41992553456','M','2003-04-27','7890');

INSERT INTO contas_correntes (id_cliente, numero_conta, data_abertura, data_ultima_movimentacao, saldo)
VALUES 
(1, '00123456789', '2024-10-08', '2024-10-09', 15000.00),
(2, '00123456790', '2024-10-08', '2024-10-09', 25000.00),
(3, '00123456791', '2024-10-08', '2024-10-09', 10000.00),
(4, '00123456792', '2024-10-08', '2024-10-09', 5000.00);

INSERT INTO contas_correntes (id_cliente, numero_conta, data_abertura, data_ultima_movimentacao, saldo)
VALUES 
(1, '00123456793', '2024-10-01', '2024-10-06', 8000.00),
(2, '00123456794', '2024-10-01', '2024-10-05', 18000.00);

insert into movimentacoes values
(default, '1', 'credito', '2024-10-09', 'Deposito inicial', '15000.00'),
(default, '2', 'credito', '2024-11-21', 'Compra do carro', '25000.00'),
(default, '3', 'credito', '2024-11-13', 'Compra da moto', '10000.00'),
(default, '4', 'debito', '2024-12-23', 'Compra Playstation 5', '5000.00'),
(default, '5', 'debito', '2024-12-23', 'Compra Placa de video', '8000.00'),
(default, '2', 'debito', '2025-02-14', 'Viajem Rio De Janeiro', '2500.00');

-- CONSULTAR POR GENERO
SELECT genero, COUNT(*) as total_clientes FROM clientes
GROUP BY genero;

-- CONSULTAR DATA DE NASCIMENTO DE UM PERIUDO ESPECIFICO
select nome, nascimento from clientes
WHERE month(nascimento) = 4;  -- DEFINE O MES A SER PESQUISADO DO CLIENTE


-- LISTAGEM DE CONTA E SALDO
select c.nome, cc.numero_conta, cc.saldo FROM contas_correntes
cc JOIN clientes c ON cc.id_cliente = c.id;

-- EXTRATO DA CONTA CORRENTE A SER DEFINIDO NO ID CONTA
SELECT tipo_movimento, data_movimentacao, descricao, valor_movimentado from movimentacoes where id_conta = 2
order by data_movimentacao desc limit 10;

