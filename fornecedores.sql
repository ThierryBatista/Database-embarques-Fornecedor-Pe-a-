create database Importacao;
use Importacao;
create table Peca(CodPeca char(2) primary key,
NomePeca varchar(15),
CorPeca varchar(15),
PesoPeca smallint,
CidadePeca varchar(15)
);

create table Fornec(CodFornec char(2) primary key,
NomeFornec varchar(15),
StatusFornec smallint,
CidadeFornec varchar(15)
);

create table Embarq(CodFornec char(2),
foreign key(CodFornec) references Fornec(CodFornec),
CodPeca char(2),
foreign key(CodPeca) references Peca(CodPeca),
QtdeEmbarc int
);

insert into Peca(CodPeca, NomePeca, CorPeca, PesoPeca, CidadePeca) values 
("P1", "Eixo", "Cinza", 10, "Poa"),
("P2", "Rolamento", "Preto", 16, "Rio"),
("P3", "Mancal", "Verde", 30, "São_Paulo");

insert into Fornec(CodFornec, NomeFornec, StatusFornec, CidadeFornec) values 
("F1", "Silva", 5, "São_Paulo"),
("F2", "Souza", 10, "Rio"),
("F3", "Alvares", 5, "São_Paulo"),
("F4", "Tavares", 8, "Rio");

insert into Embarq(CodFornec, CodPeca, QtdeEmbarc) values 
("F1", "P1", 300),
("F2", "P1", 400),
("F3", "P1", 200),
("F1", "P2", 300),
("F4", "P2", 350);

select count(NomeFornec) from Fornec;
select count(distinct CidadeFornec) from Fornec;
select count(distinct NomeFornec) from Fornec;
select max(QtdeEmbarc) from Embarq;
select count(QtdeEmbarc), NomeFornec from Embarq e join Fornec f On e.CodFornec = f.CodFornec group by NomeFornec;
select sum(QtdeEmbarc), NomeFornec from Embarq e join Fornec f On e.CodFornec = f.CodFornec group by NomeFornec having sum(QtdeEmbarc) > 300;
SELECT SUM(QtdeEmbarc), NomeFornec, NomePeca, CorPeca FROM Embarq e JOIN Fornec f ON e.CodFornec = f.CodFornec JOIN Peca p ON e.CodPeca = p.CodPeca WHERE CorPeca = "Cinza" GROUP BY NomeFornec, NomePeca, CorPeca;
select sum(QtdeEmbarc), NomeFornec from Embarq e join Fornec f On e.CodFornec = f.CodFornec group by NomeFornec order by sum(QtdeEmbarc)desc;
select f.CodFornec, count(QtdeEmbarc) FROM Embarq e JOIN Fornec f ON e.CodFornec = f.CodFornec JOIN Peca p ON e.CodPeca = p.CodPeca WHERE CorPeca = "Cinza" group by f.CodFornec having count(QtdeEmbarc) > 500;