create table contas_correntes (
num_conta int not null auto_increment,
id_cliente int not null,
tipo_conta varchar(15) default 'Corrente',
saldo decimal(10,2) default 0.00,
primary key (num_conta)
) default charset = utf8mb4;

alter table contas_correntes
add column agencia varchar(4) default '0001';

desc contas_correntes;


select * from contas_correntes;

alter table contas_correntes
add column status_conta varchar(15) default 'Ativa';


alter table contas_correntes
modify column agencia
varchar(4) default '0001' first;




create table movimentacoes (
id_mov int not null auto_increment,
num_conta int not null,
tipo_operacao varchar(20),
valor decimal(10,2) not null,
data_mov date,
primary key (id_mov)
)default charset = utf8mb4;

insert into cliente_banco (nome,cpf, score_credito, cidade) values
('Lucas Ferreira Lima', '11122233344', 780, 'Sao Paulo'),
('Beatriz Santos Alves', '22233344455', 620, 'Campinas'),
('Thiago Rocha Mendes','33344455566', 410, 'Sao Paulo'),
('Camila Nogueira Dias', '44455566677', 850, 'Rio de Janeiro');

insert into contas_correntes (id_cliente, tipo_conta, saldo) values
(1, 'Corrente', 3500.00),
(2, 'Salario', 1200.50),
(3,'Corrente', 150.00),
(4, 'Black', 18500.00);

insert into movimentacoes (num_conta, tipo_operacao, valor, data_mov) values
('1', 'Pix Enviado', 450.00, '2026-11-28'),
('1', 'Deposito', 1200.00, '2026-11-29'),
('2', 'Saque', 300.00, '2026-11-29'),
('4', 'Pix Recebido', 5000.00, '2026-11-30'),
('3', 'Pix Enviado', 50.00, '2026-11-30'); 

update contas_correntes
set status_conta = 'Bloqueada'
where num_conta = 3;

select * from cliente_banco
where cidade = 'Sao Paulo';

select * from contas_correntes
where saldo >  2000.00;

select * from movimentacoes
where tipo_operacao = 'Pix Enviado';




