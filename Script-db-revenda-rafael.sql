create database db_revenda_rafael;

create table produto (
    id_produto serial primary key ,
    nome varchar(100) not null,
    tipo varchar(50) not null,
    preco decimal(6,2) not null,
    estoque int 
);

create table fornecedor (
    id_fornecedor serial primary key not null,
    nome varchar(100) not null,
    cnpj char(14) unique not null,
    telefone varchar(15),
    cidade varchar(50) not null
);

create table cliente (
    id_cliente serial primary key,
    nome varchar(100) not null,
    cpf char(11) unique not null,
    email varchar(100) unique,
    data_cadastro date 
);

create table pedido (
    id_pedido serial primary key,
    id_cliente int not null,
    data_pedido timestamp,
    valor_total decimal(8,2),
    status varchar(20) default 'pendente',
    foreign key (id_cliente) references cliente(id_cliente)
);

create table pedido_produto (
    id_pedido int not null,
    id_produto int not null,
    quantidade int not null check (quantidade > 0),
    preco_unitario decimal(6,2) not null,
    primary key (id_pedido, id_produto),
    foreign key (id_pedido) references pedido(id_pedido),
    foreign key (id_produto) references produto(id_produto)
);

create table entrega (
    id_entrega serial primary key,
    id_pedido int not null,
    endereco varchar(150) not null,
    data_entrega date,
    status varchar(20) default 'aguardando',
    foreign key (id_pedido) references pedido(id_pedido)
);

create view view_pedidos_clientes as
select 
    p.id_pedido,
    c.nome as cliente,
    p.data_pedido,
    p.valor_total,
    p.status
from pedido p
join cliente c on p.id_cliente = c.id_cliente;

create view view_detalhes_pedido as
select 
    pp.id_pedido,
    pr.nome as produto,
    pp.quantidade,
    pp.preco_unitario,
    (pp.quantidade * pp.preco_unitario) as subtotal
from pedido_produto pp
join produto pr on pp.id_produto = pr.id_produto;

insert into produto (nome, tipo, preco, estoque) values
('pão francês', 'pão', 0.50, 100),
('bolo de cenoura', 'bolo', 15.00, 10),
('croissant', 'pão', 4.00, 30),
('pastel de nata', 'doce', 3.50, 20),
('suco natural', 'bebida', 5.00, 25),
('pão integral', 'pão', 1.00, 50),
('bolo de chocolate', 'bolo', 18.00, 8),
('café expresso', 'bebida', 4.50, 40),
('pudim', 'doce', 6.00, 12),
('pão de queijo', 'pão', 2.00, 60);

insert into fornecedor (nome, cnpj, telefone, cidade) values
('panificadora são joão', '12345678000199', '21999999999', 'petrópolis'),
('delícias da serra', '98765432000188', '21988888888', 'teresópolis'),
('doces da vovó', '11122233000177', '21977777777', 'nova friburgo'),
('padaria do centro', '44455566000166', '21966666666', 'petrópolis'),
('sabores da serra', '77788899000155', '21955555555', 'teresópolis'),
('forno mágico', '99900011000144', '21944444444', 'petrópolis'),
('massa fina', '22233344000133', '21933333333', 'nova friburgo'),
('delícias caseiras', '55566677000122', '21922222222', 'petrópolis'),
('pão & arte', '88899900000111', '21911111111', 'teresópolis'),
('doce encanto', '00011122000100', '21900000000', 'petrópolis');

insert into cliente (nome, cpf, email) values
('ana souza', '12345678901', 'ana@email.com'),
('carlos lima', '98765432100', 'carlos@email.com'),
('mariana silva', '11122233344', 'mariana@email.com'),
('joão pereira', '55566677788', 'joao@email.com'),
('beatriz costa', '99988877766', 'beatriz@email.com'),
('lucas almeida', '44433322211', 'lucas@email.com'),
('fernanda dias', '77766655544', 'fernanda@email.com'),
('rodrigo santos', '22211100099', 'rodrigo@email.com'),
('juliana ribeiro', '88877766655', 'juliana@email.com'),
('rafael oliveira', '00099988877', 'rafael@email.com');

insert into pedido (id_cliente, valor_total, status) values
(1, 25.00, 'finalizado'),
(2, 12.50, 'pendente'),
(3, 30.00, 'finalizado'),
(4, 18.00, 'cancelado'),
(5, 22.00, 'pendente'),
(6, 15.50, 'finalizado'),
(7, 10.00, 'pendente'),
(8, 40.00, 'finalizado'),
(9, 5.00, 'pendente'),
(10, 60.00, 'finalizado');

insert into pedido_produto (id_pedido, id_produto, quantidade, preco_unitario) values
(1, 1, 10, 0.50),
(1, 2, 1, 15.00),
(2, 3, 2, 4.00),
(2, 5, 1, 5.00),
(3, 6, 5, 1.00),
(3, 7, 1, 18.00),
(4, 4, 3, 3.50),
(5, 10, 5, 2.00),
(6, 8, 2, 4.50),
(7, 9, 1, 6.00);

insert into entrega (id_pedido, endereco, data_entrega, status) values
(1, 'rua das flores, 123', '2025-08-26', 'entregue'),
(2, 'av. central, 456', '2025-08-27', 'aguardando'),
(3, 'rua do limoeiro, 789', '2025-08-28', 'entregue'),
(4, 'travessa azul, 321', '2025-08-29', 'cancelado'),
(5, 'rua verde, 654', '2025-08-30', 'aguardando'),
(6, 'av. das palmeiras, 987', '2025-08-31', 'entregue'),
(7, 'rua do sol, 111', '2025-09-01', 'aguardando'),
(8, 'estrada velha, 222', '2025-09-02', 'entregue'),
(9, 'rua nova, 333', '2025-09-03', 'aguardando'),
(10, 'av. imperial, 444', '2025-09-04', 'entregue');

select * from view_pedidos_clientes;
select * from view_detalhes_pedido;

select * from cliente where nome like 'ana%';

explain select * from cliente where nome like 'ana%';

create index idx_cliente_nome on cliente(nome);

explain select * from cliente where nome like 'ana%';

create database db_revenda_rafael;

create table produto (
    id_produto serial primary key ,
    nome varchar(100) not null,
    tipo varchar(50) not null,
    preco decimal(6,2) not null,
    estoque int 
);

create table fornecedor (
    id_fornecedor serial primary key not null,
    nome varchar(100) not null,
    cnpj char(14) unique not null,
    telefone varchar(15),
    cidade varchar(50) not null
);

create table cliente (
    id_cliente serial primary key,
    nome varchar(100) not null,
    cpf char(11) unique not null,
    email varchar(100) unique,
    data_cadastro date 
);

create table pedido (
    id_pedido serial primary key,
    id_cliente int not null,
    data_pedido timestamp,
    valor_total decimal(8,2),
    status varchar(20) default 'pendente',
    foreign key (id_cliente) references cliente(id_cliente)
);

create table pedido_produto (
    id_pedido int not null,
    id_produto int not null,
    quantidade int not null check (quantidade > 0),
    preco_unitario decimal(6,2) not null,
    primary key (id_pedido, id_produto),
    foreign key (id_pedido) references pedido(id_pedido),
    foreign key (id_produto) references produto(id_produto)
);

create table entrega (
    id_entrega serial primary key,
    id_pedido int not null,
    endereco varchar(150) not null,
    data_entrega date,
    status varchar(20) default 'aguardando',
    foreign key (id_pedido) references pedido(id_pedido)
);

create view view_pedidos_clientes as
select 
    p.id_pedido,
    c.nome as cliente,
    p.data_pedido,
    p.valor_total,
    p.status
from pedido p
join cliente c on p.id_cliente = c.id_cliente;

create view view_detalhes_pedido as
select 
    pp.id_pedido,
    pr.nome as produto,
    pp.quantidade,
    pp.preco_unitario,
    (pp.quantidade * pp.preco_unitario) as subtotal
from pedido_produto pp
join produto pr on pp.id_produto = pr.id_produto;

insert into produto (nome, tipo, preco, estoque) values
('pão francês', 'pão', 0.50, 100),
('bolo de cenoura', 'bolo', 15.00, 10),
('croissant', 'pão', 4.00, 30),
('pastel de nata', 'doce', 3.50, 20),
('suco natural', 'bebida', 5.00, 25),
('pão integral', 'pão', 1.00, 50),
('bolo de chocolate', 'bolo', 18.00, 8),
('café expresso', 'bebida', 4.50, 40),
('pudim', 'doce', 6.00, 12),
('pão de queijo', 'pão', 2.00, 60);

insert into fornecedor (nome, cnpj, telefone, cidade) values
('panificadora são joão', '12345678000199', '21999999999', 'petrópolis'),
('delícias da serra', '98765432000188', '21988888888', 'teresópolis'),
('doces da vovó', '11122233000177', '21977777777', 'nova friburgo'),
('padaria do centro', '44455566000166', '21966666666', 'petrópolis'),
('sabores da serra', '77788899000155', '21955555555', 'teresópolis'),
('forno mágico', '99900011000144', '21944444444', 'petrópolis'),
('massa fina', '22233344000133', '21933333333', 'nova friburgo'),
('delícias caseiras', '55566677000122', '21922222222', 'petrópolis'),
('pão & arte', '88899900000111', '21911111111', 'teresópolis'),
('doce encanto', '00011122000100', '21900000000', 'petrópolis');

insert into cliente (nome, cpf, email) values
('ana souza', '12345678901', 'ana@email.com'),
('carlos lima', '98765432100', 'carlos@email.com'),
('mariana silva', '11122233344', 'mariana@email.com'),
('joão pereira', '55566677788', 'joao@email.com'),
('beatriz costa', '99988877766', 'beatriz@email.com'),
('lucas almeida', '44433322211', 'lucas@email.com'),
('fernanda dias', '77766655544', 'fernanda@email.com'),
('rodrigo santos', '22211100099', 'rodrigo@email.com'),
('juliana ribeiro', '88877766655', 'juliana@email.com'),
('rafael oliveira', '00099988877', 'rafael@email.com');

insert into pedido (id_cliente, valor_total, status) values
(1, 25.00, 'finalizado'),
(2, 12.50, 'pendente'),
(3, 30.00, 'finalizado'),
(4, 18.00, 'cancelado'),
(5, 22.00, 'pendente'),
(6, 15.50, 'finalizado'),
(7, 10.00, 'pendente'),
(8, 40.00, 'finalizado'),
(9, 5.00, 'pendente'),
(10, 60.00, 'finalizado');

insert into pedido_produto (id_pedido, id_produto, quantidade, preco_unitario) values
(1, 1, 10, 0.50),
(1, 2, 1, 15.00),
(2, 3, 2, 4.00),
(2, 5, 1, 5.00),
(3, 6, 5, 1.00),
(3, 7, 1, 18.00),
(4, 4, 3, 3.50),
(5, 10, 5, 2.00),
(6, 8, 2, 4.50),
(7, 9, 1, 6.00);

insert into entrega (id_pedido, endereco, data_entrega, status) values
(1, 'rua das flores, 123', '2025-08-26', 'entregue'),
(2, 'av. central, 456', '2025-08-27', 'aguardando'),
(3, 'rua do limoeiro, 789', '2025-08-28', 'entregue'),
(4, 'travessa azul, 321', '2025-08-29', 'cancelado'),
(5, 'rua verde, 654', '2025-08-30', 'aguardando'),
(6, 'av. das palmeiras, 987', '2025-08-31', 'entregue'),
(7, 'rua do sol, 111', '2025-09-01', 'aguardando'),
(8, 'estrada velha, 222', '2025-09-02', 'entregue'),
(9, 'rua nova, 333', '2025-09-03', 'aguardando'),
(10, 'av. imperial, 444', '2025-09-04', 'entregue');

select * from view_pedidos_clientes;
select * from view_detalhes_pedido;

select * from cliente where nome like 'ana%';

explain select * from cliente where nome like 'ana%';

create index idx_cliente_nome on cliente(nome);

explain select * from cliente where nome like 'ana%';

alter table produto alter column tipo type int using tipo::int;

alter table produto alter column estoque type varchar using estoque::varchar;

create user rafael with password 'rafael123';
grant all privileges on all tables in schema public to rafael;
grant all privileges on all sequences in schema public to rafael;

create user colega with password 'colega123';
grant select on cliente to colega;

select * from produto inner join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto left join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto right join pedido_produto on produto.id_produto = pedido_produto.id_produto;

select * from cliente inner join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente left join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente right join pedido on cliente.id_cliente = pedido.id_cliente;

select * from pedido inner join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido left join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido right join entrega on pedido.id_pedido = entrega.id_pedido;

select * from fornecedor f1 inner join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 left join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 right join fornecedor f2 on f1.cidade = f2.cidade;

update cliente set email = null where id_cliente in (2, 4, 6);
update entrega set data_entrega = null where id_entrega in (3, 6, 9);

select * from produto inner join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto left join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto right join pedido_produto on produto.id_produto = pedido_produto.id_produto;

select * from cliente inner join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente left join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente right join pedido on cliente.id_cliente = pedido.id_cliente;

select * from pedido inner join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido left join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido right join entrega on pedido.id_pedido = entrega.id_pedido;

select * from fornecedor f1 inner join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 left join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 right join fornecedor f2 on f1.cidade = f2.cidade;
create database db_revenda_rafael;

create table produto (
    id_produto serial primary key ,
    nome varchar(100) not null,
    tipo varchar(50) not null,
    preco decimal(6,2) not null,
    estoque int 
);

create table fornecedor (
    id_fornecedor serial primary key not null,
    nome varchar(100) not null,
    cnpj char(14) unique not null,
    telefone varchar(15),
    cidade varchar(50) not null
);

create table cliente (
    id_cliente serial primary key,
    nome varchar(100) not null,
    cpf char(11) unique not null,
    email varchar(100) unique,
    data_cadastro date 
);

create table pedido (
    id_pedido serial primary key,
    id_cliente int not null,
    data_pedido timestamp,
    valor_total decimal(8,2),
    status varchar(20) default 'pendente',
    foreign key (id_cliente) references cliente(id_cliente)
);

create table pedido_produto (
    id_pedido int not null,
    id_produto int not null,
    quantidade int not null check (quantidade > 0),
    preco_unitario decimal(6,2) not null,
    primary key (id_pedido, id_produto),
    foreign key (id_pedido) references pedido(id_pedido),
    foreign key (id_produto) references produto(id_produto)
);

create table entrega (
    id_entrega serial primary key,
    id_pedido int not null,
    endereco varchar(150) not null,
    data_entrega date,
    status varchar(20) default 'aguardando',
    foreign key (id_pedido) references pedido(id_pedido)
);

create view view_pedidos_clientes as
select 
    p.id_pedido,
    c.nome as cliente,
    p.data_pedido,
    p.valor_total,
    p.status
from pedido p
join cliente c on p.id_cliente = c.id_cliente;

create view view_detalhes_pedido as
select 
    pp.id_pedido,
    pr.nome as produto,
    pp.quantidade,
    pp.preco_unitario,
    (pp.quantidade * pp.preco_unitario) as subtotal
from pedido_produto pp
join produto pr on pp.id_produto = pr.id_produto;

insert into produto (nome, tipo, preco, estoque) values
('pão francês', 'pão', 0.50, 100),
('bolo de cenoura', 'bolo', 15.00, 10),
('croissant', 'pão', 4.00, 30),
('pastel de nata', 'doce', 3.50, 20),
('suco natural', 'bebida', 5.00, 25),
('pão integral', 'pão', 1.00, 50),
('bolo de chocolate', 'bolo', 18.00, 8),
('café expresso', 'bebida', 4.50, 40),
('pudim', 'doce', 6.00, 12),
('pão de queijo', 'pão', 2.00, 60);

insert into fornecedor (nome, cnpj, telefone, cidade) values
('panificadora são joão', '12345678000199', '21999999999', 'petrópolis'),
('delícias da serra', '98765432000188', '21988888888', 'teresópolis'),
('doces da vovó', '11122233000177', '21977777777', 'nova friburgo'),
('padaria do centro', '44455566000166', '21966666666', 'petrópolis'),
('sabores da serra', '77788899000155', '21955555555', 'teresópolis'),
('forno mágico', '99900011000144', '21944444444', 'petrópolis'),
('massa fina', '22233344000133', '21933333333', 'nova friburgo'),
('delícias caseiras', '55566677000122', '21922222222', 'petrópolis'),
('pão & arte', '88899900000111', '21911111111', 'teresópolis'),
('doce encanto', '00011122000100', '21900000000', 'petrópolis');

insert into cliente (nome, cpf, email) values
('ana souza', '12345678901', 'ana@email.com'),
('carlos lima', '98765432100', 'carlos@email.com'),
('mariana silva', '11122233344', 'mariana@email.com'),
('joão pereira', '55566677788', 'joao@email.com'),
('beatriz costa', '99988877766', 'beatriz@email.com'),
('lucas almeida', '44433322211', 'lucas@email.com'),
('fernanda dias', '77766655544', 'fernanda@email.com'),
('rodrigo santos', '22211100099', 'rodrigo@email.com'),
('juliana ribeiro', '88877766655', 'juliana@email.com'),
('rafael oliveira', '00099988877', 'rafael@email.com');

insert into pedido (id_cliente, valor_total, status) values
(1, 25.00, 'finalizado'),
(2, 12.50, 'pendente'),
(3, 30.00, 'finalizado'),
(4, 18.00, 'cancelado'),
(5, 22.00, 'pendente'),
(6, 15.50, 'finalizado'),
(7, 10.00, 'pendente'),
(8, 40.00, 'finalizado'),
(9, 5.00, 'pendente'),
(10, 60.00, 'finalizado');

insert into pedido_produto (id_pedido, id_produto, quantidade, preco_unitario) values
(1, 1, 10, 0.50),
(1, 2, 1, 15.00),
(2, 3, 2, 4.00),
(2, 5, 1, 5.00),
(3, 6, 5, 1.00),
(3, 7, 1, 18.00),
(4, 4, 3, 3.50),
(5, 10, 5, 2.00),
(6, 8, 2, 4.50),
(7, 9, 1, 6.00);

insert into entrega (id_pedido, endereco, data_entrega, status) values
(1, 'rua das flores, 123', '2025-08-26', 'entregue'),
(2, 'av. central, 456', '2025-08-27', 'aguardando'),
(3, 'rua do limoeiro, 789', '2025-08-28', 'entregue'),
(4, 'travessa azul, 321', '2025-08-29', 'cancelado'),
(5, 'rua verde, 654', '2025-08-30', 'aguardando'),
(6, 'av. das palmeiras, 987', '2025-08-31', 'entregue'),
(7, 'rua do sol, 111', '2025-09-01', 'aguardando'),
(8, 'estrada velha, 222', '2025-09-02', 'entregue'),
(9, 'rua nova, 333', '2025-09-03', 'aguardando'),
(10, 'av. imperial, 444', '2025-09-04', 'entregue');

select * from view_pedidos_clientes;
select * from view_detalhes_pedido;

select * from cliente where nome like 'ana%';

explain select * from cliente where nome like 'ana%';

create index idx_cliente_nome on cliente(nome);

explain select * from cliente where nome like 'ana%';

alter table produto alter column tipo type int using tipo::int;

alter table produto alter column estoque type varchar using estoque::varchar;

create user rafael with password 'rafael123';
grant all privileges on all tables in schema public to rafael;
grant all privileges on all sequences in schema public to rafael;

create user colega with password 'colega123';
grant select on cliente to colega;

select * from produto inner join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto left join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto right join pedido_produto on produto.id_produto = pedido_produto.id_produto;

select * from cliente inner join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente left join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente right join pedido on cliente.id_cliente = pedido.id_cliente;

select * from pedido inner join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido left join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido right join entrega on pedido.id_pedido = entrega.id_pedido;

select * from fornecedor f1 inner join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 left join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 right join fornecedor f2 on f1.cidade = f2.cidade;

update cliente set email = null where id_cliente in (2, 4, 6);
update entrega set data_entrega = null where id_entrega in (3, 6, 9);

select * from produto inner join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto left join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto right join pedido_produto on produto.id_produto = pedido_produto.id_produto;

select * from cliente inner join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente left join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente right join pedido on cliente.id_cliente = pedido.id_cliente;

select * from pedido inner join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido left join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido right join entrega on pedido.id_pedido = entrega.id_pedido;

select * from fornecedor f1 inner join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 left join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 right join fornecedor f2 on f1.cidade = f2.cidade;
create database db_revenda_rafael;

create table produto (
    id_produto serial primary key ,
    nome varchar(100) not null,
    tipo varchar(50) not null,
    preco decimal(6,2) not null,
    estoque int 
);

create table fornecedor (
    id_fornecedor serial primary key not null,
    nome varchar(100) not null,
    cnpj char(14) unique not null,
    telefone varchar(15),
    cidade varchar(50) not null
);

create table cliente (
    id_cliente serial primary key,
    nome varchar(100) not null,
    cpf char(11) unique not null,
    email varchar(100) unique,
    data_cadastro date 
);

create table pedido (
    id_pedido serial primary key,
    id_cliente int not null,
    data_pedido timestamp,
    valor_total decimal(8,2),
    status varchar(20) default 'pendente',
    foreign key (id_cliente) references cliente(id_cliente)
);

create table pedido_produto (
    id_pedido int not null,
    id_produto int not null,
    quantidade int not null check (quantidade > 0),
    preco_unitario decimal(6,2) not null,
    primary key (id_pedido, id_produto),
    foreign key (id_pedido) references pedido(id_pedido),
    foreign key (id_produto) references produto(id_produto)
);

create table entrega (
    id_entrega serial primary key,
    id_pedido int not null,
    endereco varchar(150) not null,
    data_entrega date,
    status varchar(20) default 'aguardando',
    foreign key (id_pedido) references pedido(id_pedido)
);

create view view_pedidos_clientes as
select 
    p.id_pedido,
    c.nome as cliente,
    p.data_pedido,
    p.valor_total,
    p.status
from pedido p
join cliente c on p.id_cliente = c.id_cliente;

create view view_detalhes_pedido as
select 
    pp.id_pedido,
    pr.nome as produto,
    pp.quantidade,
    pp.preco_unitario,
    (pp.quantidade * pp.preco_unitario) as subtotal
from pedido_produto pp
join produto pr on pp.id_produto = pr.id_produto;

insert into produto (nome, tipo, preco, estoque) values
('pão francês', 'pão', 0.50, 100),
('bolo de cenoura', 'bolo', 15.00, 10),
('croissant', 'pão', 4.00, 30),
('pastel de nata', 'doce', 3.50, 20),
('suco natural', 'bebida', 5.00, 25),
('pão integral', 'pão', 1.00, 50),
('bolo de chocolate', 'bolo', 18.00, 8),
('café expresso', 'bebida', 4.50, 40),
('pudim', 'doce', 6.00, 12),
('pão de queijo', 'pão', 2.00, 60);

insert into fornecedor (nome, cnpj, telefone, cidade) values
('panificadora são joão', '12345678000199', '21999999999', 'petrópolis'),
('delícias da serra', '98765432000188', '21988888888', 'teresópolis'),
('doces da vovó', '11122233000177', '21977777777', 'nova friburgo'),
('padaria do centro', '44455566000166', '21966666666', 'petrópolis'),
('sabores da serra', '77788899000155', '21955555555', 'teresópolis'),
('forno mágico', '99900011000144', '21944444444', 'petrópolis'),
('massa fina', '22233344000133', '21933333333', 'nova friburgo'),
('delícias caseiras', '55566677000122', '21922222222', 'petrópolis'),
('pão & arte', '88899900000111', '21911111111', 'teresópolis'),
('doce encanto', '00011122000100', '21900000000', 'petrópolis');

insert into cliente (nome, cpf, email) values
('ana souza', '12345678901', 'ana@email.com'),
('carlos lima', '98765432100', 'carlos@email.com'),
('mariana silva', '11122233344', 'mariana@email.com'),
('joão pereira', '55566677788', 'joao@email.com'),
('beatriz costa', '99988877766', 'beatriz@email.com'),
('lucas almeida', '44433322211', 'lucas@email.com'),
('fernanda dias', '77766655544', 'fernanda@email.com'),
('rodrigo santos', '22211100099', 'rodrigo@email.com'),
('juliana ribeiro', '88877766655', 'juliana@email.com'),
('rafael oliveira', '00099988877', 'rafael@email.com');

insert into pedido (id_cliente, valor_total, status) values
(1, 25.00, 'finalizado'),
(2, 12.50, 'pendente'),
(3, 30.00, 'finalizado'),
(4, 18.00, 'cancelado'),
(5, 22.00, 'pendente'),
(6, 15.50, 'finalizado'),
(7, 10.00, 'pendente'),
(8, 40.00, 'finalizado'),
(9, 5.00, 'pendente'),
(10, 60.00, 'finalizado');

insert into pedido_produto (id_pedido, id_produto, quantidade, preco_unitario) values
(1, 1, 10, 0.50),
(1, 2, 1, 15.00),
(2, 3, 2, 4.00),
(2, 5, 1, 5.00),
(3, 6, 5, 1.00),
(3, 7, 1, 18.00),
(4, 4, 3, 3.50),
(5, 10, 5, 2.00),
(6, 8, 2, 4.50),
(7, 9, 1, 6.00);

insert into entrega (id_pedido, endereco, data_entrega, status) values
(1, 'rua das flores, 123', '2025-08-26', 'entregue'),
(2, 'av. central, 456', '2025-08-27', 'aguardando'),
(3, 'rua do limoeiro, 789', '2025-08-28', 'entregue'),
(4, 'travessa azul, 321', '2025-08-29', 'cancelado'),
(5, 'rua verde, 654', '2025-08-30', 'aguardando'),
(6, 'av. das palmeiras, 987', '2025-08-31', 'entregue'),
(7, 'rua do sol, 111', '2025-09-01', 'aguardando'),
(8, 'estrada velha, 222', '2025-09-02', 'entregue'),
(9, 'rua nova, 333', '2025-09-03', 'aguardando'),
(10, 'av. imperial, 444', '2025-09-04', 'entregue');

select * from view_pedidos_clientes;
select * from view_detalhes_pedido;

select * from cliente where nome like 'ana%';

explain select * from cliente where nome like 'ana%';

create index idx_cliente_nome on cliente(nome);

explain select * from cliente where nome like 'ana%';

alter table produto alter column estoque type varchar using estoque::varchar;

select * from produto where nome like 'pão%';

create user rafael with password 'rafael123';
grant all privileges on all tables in schema public to rafael;
grant all privileges on all sequences in schema public to rafael;

create user colega with password 'colega123';
grant select on cliente to colega;

select * from produto inner join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto left join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto right join pedido_produto on produto.id_produto = pedido_produto.id_produto;

select * from cliente inner join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente left join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente right join pedido on cliente.id_cliente = pedido.id_cliente;

select * from pedido inner join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido left join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido right join entrega on pedido.id_pedido = entrega.id_pedido;

select * from fornecedor f1 inner join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 left join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 right join fornecedor f2 on f1.cidade = f2.cidade;

update cliente set email = null where id_cliente in (2, 4, 6);
update entrega set data_entrega = null where id_entrega in (3, 6, 9);

select * from produto inner join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto left join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto right join pedido_produto on produto.id_produto = pedido_produto.id_produto;

select * from cliente inner join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente left join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente right join pedido on cliente.id_cliente = pedido.id_cliente;

select * from pedido inner join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido left join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido right join entrega on pedido.id_pedido = entrega.id_pedido;

select * from fornecedor f1 inner join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 left join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 right join fornecedor f2 on f1.cidade = f2.cidade;


alter table produto alter column estoque type varchar using estoque::varchar;

create user rafael with password 'rafael123';
grant all privileges on all tables in schema public to rafael;
grant all privileges on all sequences in schema public to rafael;

create user colega with password 'colega123';
grant select on cliente to colega;

select * from produto inner join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto left join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto right join pedido_produto on produto.id_produto = pedido_produto.id_produto;

select * from cliente inner join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente left join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente right join pedido on cliente.id_cliente = pedido.id_cliente;

select * from pedido inner join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido left join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido right join entrega on pedido.id_pedido = entrega.id_pedido;

select * from fornecedor f1 inner join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 left join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 right join fornecedor f2 on f1.cidade = f2.cidade;

update cliente set email = null where id_cliente in (2, 4, 6);
update entrega set data_entrega = null where id_entrega in (3, 6, 9);

select * from produto inner join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto left join pedido_produto on produto.id_produto = pedido_produto.id_produto;
select * from produto right join pedido_produto on produto.id_produto = pedido_produto.id_produto;

select * from cliente inner join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente left join pedido on cliente.id_cliente = pedido.id_cliente;
select * from cliente right join pedido on cliente.id_cliente = pedido.id_cliente;

select * from pedido inner join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido left join entrega on pedido.id_pedido = entrega.id_pedido;
select * from pedido right join entrega on pedido.id_pedido = entrega.id_pedido;

select * from fornecedor f1 inner join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 left join fornecedor f2 on f1.cidade = f2.cidade;
select * from fornecedor f1 right join fornecedor f2 on f1.cidade = f2.cidade;
