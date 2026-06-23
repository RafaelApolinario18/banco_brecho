create database brecho;

create table cliente (
    cod_cliente int primary key auto_increment,
    nome varchar(100) not null,
    cpf varchar(11) unique,
    cnpj varchar(14) unique,
    telefone varchar(15) not null,
    logradouro varchar(100) not null,
    cep varchar(8) not null
);

create table produto (
    cod_produto int primary key auto_increment,
    nome varchar(100) not null,
    descricao varchar(200),
    preco decimal(10,2) not null,
    marca varchar(50) not null,
    categoria varchar(50) not null,
    tamanho varchar(10) not null,
    cor varchar(20) not null,
    estado_conservacao varchar(20) not null,
    data_entrada date not null
);

create table estoque (
    cod_estoque int primary key auto_increment,
    cod_produto int,
    quantidade int not null,
    data_entrada date not null,
    data_saida date,
    foreign key (cod_produto) references produto(cod_produto)
);

create table venda (
    cod_venda int primary key auto_increment,
    cod_cliente int,
    modo_pagamento varchar(20) not null,
    valor_total decimal(10,2) not null,
    foreign key (cod_cliente) references cliente(cod_cliente)
);

create table contem_venda (
    cod_venda int,
    cod_produto int,
    data_venda date not null,
    status_venda varchar(20) not null,
    primary key (cod_venda, cod_produto),
    foreign key (cod_venda) references venda(cod_venda),
    foreign key (cod_produto) references produto(cod_produto)
);

create table pessoa_fisica (
    cod_funcionario int primary key auto_increment,
    nome varchar(100) not null,
    cpf varchar(11) unique,
    salario decimal(10,2) not null,
    data_ferias date not null,
    cota_beneficio decimal(10,2) not null
);

create table pessoa_juridica (
    cod_pj int primary key auto_increment,
    nome varchar(100) not null,
    cnpj varchar(14) unique,
    funcao_empresa varchar(50) not null
);

create table fornecedor (
    cod_fornecedor int primary key auto_increment,
    nome varchar(100) not null,
    cnpj varchar(14) unique,
    cpf varchar(11) unique,
    telefone varchar(15) not null,
    logradouro varchar(100) not null,
    cep varchar(8) not null
);