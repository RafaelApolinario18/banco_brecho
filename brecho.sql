create database brecho;

create table pessoa (
    id_pessoa int primary key auto_increment,
    nome varchar(100) not null,
    telefone varchar(15) not null,
    logradouro varchar(100) not null,
    cep varchar(10) not null  
);

create table pessoa_fisica (
    id_pessoa int primary key,
    cpf varchar(11) not null unique,
    foreign key (id_pessoa) references pessoa(id_pessoa)
    on delete cascade
);

create table pessoa_juridica (
    id_pessoa int primary key,
    cnpj varchar(14) not null unique,
    foreign key (id_pessoa) references pessoa(id_pessoa)
    on delete cascade
);

create table funcionario (
    id_funcionario int primary key auto_increment,
    id_pessoa int not null,
    salario decimal(10,2) not null,
    cota_beneficios decimal(10,2) not null,
    cargo varchar(50) not null,
    foreign key (id_pessoa) references pessoa(id_pessoa)
    on delete cascade
);

create table marca (
    cod_marca int primary key auto_increment,
    nome varchar(100) not null unique
);
create table categoria (
    cod_categoria int primary key auto_increment,
    nome varchar(100) not null unique
);

create table produto (
    cod_produto int primary key auto_increment,
    nome varchar(100) not null,
    descricao varchar(200),
    preco decimal(10,2) not null,
    tamanho varchar(10) not null,
    cor varchar(20) not null,
    estado_conservacao varchar(20) not null,
    check (estado_conservacao in ('Novo', 'Usado', 'Reformado')),
    data_entrada date not null,
    quantidade_estoque int not null,
    cod_marca int,
    cod_categoria int,
    foreign key (cod_marca) references marca(cod_marca),
    foreign key (cod_categoria) references categoria(cod_categoria)
);

create table venda (
    cod_venda int primary key auto_increment,
    id_cliente int not null,
    data_venda date not null,
    modo_pagamento varchar(20) not null,
    valor_total decimal(10,2) not null,
    status_venda varchar(50) not null,
    foreign key (id_cliente) references pessoa(id_pessoa)
);

create table produto_venda (
    cod_venda int not null,
    cod_produto int not null,
    preco_unitario decimal(10,2) not null,
    quantidade int not null,
    primary key (cod_venda, cod_produto),
    foreign key (cod_venda) references venda(cod_venda),
    foreign key (cod_produto) references produto(cod_produto)
);

insert into pessoa (id_pessoa, nome, telefone, logradouro, cep) values 
(1, "Maria Aparecida", "81984967234", "Rua Florida, 98", "52000-000"),
(2, "Rafael Apolinario", "81984967234", "Rua Florida, 98", "52000-000"),
(3, "João da Silva", "81984967234", "Rua Florida, 98", "52000-000"),
(4, "Ana Beatriz", "81984967234", "Rua Florida, 98", "52000-000"),
(5, "Carlos Eduardo", "81984967234", "Rua Florida, 98", "52000-000");

insert into funcionario values 
(1, 1, 15000.00, 5000.00, "Dono"),
(2, 4, 1600.00, 800.00, "Vendedor");

insert into pessoa_fisica (id_pessoa, cpf) values 
(1, "12345678901"),
(2, "23456789012"),
(3, "34567890123"),
(4, "45678901234"),
(5, "56789012345");

insert into pessoa (id_pessoa, nome, telefone, logradouro, cep) values 
(6, "Amanda Carolina", "819019283", "Av méxico 2", "5300-111"),
(7, "Loja Amparo", "81912345678", "Rua Dois, 56", "5110-528"),
(8, "Valentina Ferrez", "81904312897", "Av Brasil, 92", "5002-772"),
(9, "Shopping Recife", "8134646464", "R. Padre Carapuceiro, 777", "51020-900"),
(10, "Isabel Gomes", "81987654323", "Av N.Ferreira, 9", "5220-877");

insert into pessoa_fisica (id_pessoa, cpf) values 
(6, "04409920448"),
(8, "01283457823"),
(10, "09876543210");

insert into pessoa_juridica (id_pessoa, cnpj) values 
(7, "01823557835956"),
(9, "08961229000102");

delete from pessoa where id_pessoa = 3;

update pessoa set nome = "Saphyra Andreia" where id_pessoa = 4;
update pessoa set logradouro = "Av Holanda, 18" where id_pessoa = 4;
update pessoa set cep = "5678-000" where id_pessoa = 4;

insert into marca values 
(1, "Nike"),
(2, "Adidas"),
(3, "Puma"),
(4, "Gucci"),
(5, "Prada"),
(6, "Reebok"),
(7, "Fila"),
(8, "New Balance"),
(9, "Under Armour"),
(10, "Pandora");

insert into categoria values 
(1, "Calçados"),
(2, "Roupas"),
(3, "Acessórios"),
(4, "Bolsas"),
(5, "Relógios"),
(6, "Óculos"),
(7, "Joias"),
(8, "Esportes"),
(9, "Infantil");

insert into produto values 

(1, "Tênis Nike Air Max", 
"Tênis de corrida com amorteciento",
 499.99, "42", "Preto", "Novo", "2026-05-29", 2, 1, 1),

(2, "Camiseta Adidas", "Camiseta esportiva de algodão", 
79.99, "M", "Branca", "Reformado", "2026-05-29", 5, 2, 2),

(3, "Relógio Puma", "Relógio esportivo à prova d'água", 
199.99, "Único", "Preto", "Novo", "2026-05-29", 3, 3, 5),

(4, "Bolsa Gucci", "Bolsa de couro legítimo", 
1499.99, "Único", "Marrom", "Novo", "2026-05-29", 1, 4, 4),

(5, "Tênis Reebok Classic", "Tênis casual com design retrô", 
299.99, "40", "Branco", "Usado", "2026-05-29", 4, 6, 1),

(6, "Par de brincos Pandora", "Par de brincos de prata com detalhes perolados", 
399.90, "Único", "Prata", "Novo", "2026-01-31", 1, 10, 7),

(7, "Tênis infantis Home-Aranha Fila", "Tênis temáticos do homem-aranha",
 129.90, "16", "Azul", "Novo", "2026-06-20", 12, 7, 9),

(8, "Óculos Prada Dourado", "Óculos de sol Prada banhado a ouro", 
299.90, "Único", "Dourado", "Usado", "2026-06-12", 1, 5, 6);

insert into venda values 
(1, 2, "2026-06-13", "Cartão de débito", 299.90+79.99, "Paga"),
(2, 5, "2026-06-21", "Cartão de Crédito", 499.99+(299.99*2)+1499.99, "Paga");

insert into produto_venda values 
(1, 5, 299.90, 1),
(1, 2, 79.99, 1),
(2, 1, 499.99, 1),
(2, 5, 299.99, 2),
(2, 4, 1499.99, 1);

select * from pessoa;
select from * produto where cod_marca = 4;
select from * venda where status_venda = "Paga";
