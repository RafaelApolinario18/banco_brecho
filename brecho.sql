create database brecho;
create table brecho.produto (
    id int not null auto_increment primary key,
    nome varchar(100) not null,
    descricao text,
    preco decimal(10,2) not null,
    quantidade int not null
);