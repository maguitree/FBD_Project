--Drop Referenced Tables
DROP TABLE IF EXISTS EstilistaCriaColecao;
DROP TABLE IF EXISTS Roupa;
DROP TABLE IF EXISTS Look;
DROP TABLE IF EXISTS Colecao;
DROP TABLE IF EXISTS Modelo;
DROP TABLE IF EXISTS Evento;
DROP TABLE IF EXISTS Estilista;
DROP TABLE IF EXISTS Marca;
DROP TABLE IF EXISTS Segue;
DROP TABLE IF EXISTS GostaDe;


--Drop Referencing Tables
DROP TABLE IF EXISTS Utilizador;
DROP TABLE IF EXISTS Seguivel;
DROP TABLE IF EXISTS Conteudo;


--Create Tables
CREATE TABLE Utilizador (
	username	VARCHAR(30),	
	password	VARCHAR(30)	NOT NULL,
	email		VARCHAR(50),

	PRIMARY KEY(username)
	);

CREATE TABLE Seguivel(
	id	INT PRIMARY KEY
	);

CREATE TABLE Conteudo(
	id INT PRIMARY KEY
	);

CREATE TABLE Segue(
	username	VARCHAR(30),
	id			INT,

	PRIMARY KEY (username, id),
	FOREIGN KEY (username) REFERENCES Utilizador(username)
		ON UPDATE CASCADE	ON DELETE CASCADE,
	FOREIGN KEY (id) REFERENCES Seguivel(id)
		ON DELETE CASCADE
	);

CREATE TABLE GostaDe(
	username	VARCHAR(30),
	id			INT,

	PRIMARY KEY (username, id),
	FOREIGN KEY (username) REFERENCES Utilizador(username)
		ON UPDATE CASCADE	ON DELETE CASCADE,
	FOREIGN KEY (id) REFERENCES Conteudo(id)
		ON DELETE CASCADE
	);

CREATE TABLE Marca(
	id				INT,
	nome			VARCHAR(50)	NOT NULL,
	sede			VARCHAR(50),
	data_criacao	DATE,

	PRIMARY KEY (id),
	FOREIGN KEY (id) REFERENCES Seguivel (id)
		ON DELETE CASCADE
	);

CREATE TABLE Evento(
	idEvento	INT,
	idMarca		INT,
	ano			INT	NOT NULL,
	epoca		VARCHAR(30)	NOT NULL,
	local		VARCHAR(50),
	descricao	VARCHAR(400),

	PRIMARY KEY (idEvento, idMarca),
	UNIQUE (idMarca, ano, epoca),
	FOREIGN KEY (idMarca) REFERENCES Marca (id)
		ON DELETE CASCADE
	);

CREATE TABLE Modelo(
	id		INT,
	nome	VARCHAR(50),
	tipo	VARCHAR(30),
	idade	INT,
	origem	VARCHAR(30),

	PRIMARY KEY (id),
	FOREIGN KEY (id) REFERENCES Seguivel(id)
		ON DELETE CASCADE,

	CHECK (idade >= 18 AND idade <= 99)
	);

CREATE TABLE Estilista(
	id		INT,
	nome	VARCHAR(30)	NOT NULL,
	idMarca	INT,

	PRIMARY KEY (id),
	FOREIGN KEY (idMarca) REFERENCES Marca (id)
		ON DELETE SET NULL,
	FOREIGN KEY (id) REFERENCES Seguivel(id)
	);

CREATE TABLE Colecao(
	id			INT,
	nome		VARCHAR(30)	NOT NULL,
	idEvento	INT,
	idMarca		INT,

	PRIMARY KEY (id),
	FOREIGN KEY (id) REFERENCES Conteudo (id)
		ON DELETE CASCADE,
	FOREIGN KEY (idEvento, idMarca) REFERENCES Evento(idEvento, idMarca)
		ON DELETE CASCADE
	);

CREATE TABLE EstilistaCriaColecao(
	idEstilista	INT,
	idColecao	INT,

	PRIMARY KEY (idEstilista, idColecao),
	FOREIGN KEY (idEstilista) REFERENCES Estilista (id)
		ON DELETE CASCADE,
	FOREIGN KEY (idColecao) REFERENCES Colecao (id)
		ON DELETE CASCADE
	);

CREATE TABLE Look(
	idLook	INT,
	idColecao	INT,
	descricao	VARCHAR(100),
	idModelo	INT,

	PRIMARY KEY (idLook, idColecao),
	FOREIGN KEY (idColecao) REFERENCES Colecao(id),
	FOREIGN KEY (idLook) REFERENCES Conteudo(id)
		ON DELETE CASCADE,
	FOREIGN KEY (idModelo) REFERENCES Modelo(id)
		ON DELETE SET NULL
	);

CREATE TABLE Roupa(
	idRoupa		INT,
	idLook		INT,
	idColecao	INT,
	cor			VARCHAR(30),
	nome		VARCHAR(30),

	PRIMARY KEY (idRoupa, idLook, idColecao),
	FOREIGN KEY (idLook, idColecao) REFERENCES Look(idLook, idColecao)
		ON UPDATE CASCADE	ON DELETE CASCADE
	);