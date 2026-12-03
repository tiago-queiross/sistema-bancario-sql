create table emprestimos_consignados (
id_contrato int not null auto_increment,
mutuario varchar(30),
valor_liberado decimal(10,2),
primary key (id_contrato)
)default charset = utf8mb4 ;

alter table emprestimos_consignados
modify column mutuario varchar(100) not null;

alter table emprestimos_consignados
add column cpf_mutuario varchar(11) not null unique after mutuario;

alter table emprestimos_consignados
add column coconvenio varchar(20) default 'INSS' first;

alter table emprestimos_consignados
add column status_contrato varchar(15) default 'Ativo';

desc emprestimos_consignados;

alter table emprestimos_consignados
drop column coconvenio;

select * from emprestimos_consignados;

insert into emprestimos_consignados (mutuario, cpf_mutuario, valor_liberado, parcelas) values
('Antonio Carlos Pereira', '55566677788', 15000.00, 48),
('Maria Helena Souza', '66677788899', 8500.00, 36),
('Jose Roberto Lima', '77788899900', 25000.00, 60),
('Sandra Regina Costa', '88899900011', 4200.00, 24); 



alter table emprestimos_consignados
add column parcelas int after valor_liberado;

update emprestimos_consignados
set status_contrato = 'Quitado'
where id_contrato = 2;

select * from emprestimos_consignados
where parcelas >= 48;

select * from emprestimos_consignados
where status_contrato = 'Ativo'
order by valor_liberado desc;