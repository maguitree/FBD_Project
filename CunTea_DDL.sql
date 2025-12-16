
DROP TABLE IF EXISTS LikesComentario;
DROP TABLE IF EXISTS FollowUser;
DROP TABLE IF EXISTS Roupa;
DROP TABLE IF EXISTS EstilistaCriaColecao;
DROP TABLE IF EXISTS Segue;
DROP TABLE IF EXISTS GostaDe;


DROP TABLE IF EXISTS Look;
DROP TABLE IF EXISTS Comentario; 


DROP TABLE IF EXISTS Colecao;
DROP TABLE IF EXISTS Estilista;


DROP TABLE IF EXISTS Evento;
DROP TABLE IF EXISTS Modelo;


DROP TABLE IF EXISTS Marca;


DROP TABLE IF EXISTS Utilizador;
DROP TABLE IF EXISTS Seguivel;
DROP TABLE IF EXISTS Conteudo;

GO





CREATE TABLE Utilizador (
    username    VARCHAR(30),    
    password    VARCHAR(30) NOT NULL,
    email       VARCHAR(50),
	is_admin 	BIT DEFAULT 0,
    PRIMARY KEY(username)
);

CREATE TABLE Seguivel(
    id  INT PRIMARY KEY
);

CREATE TABLE Conteudo(
    id INT PRIMARY KEY
);

CREATE TABLE Segue(
    username    VARCHAR(30),
    id          INT,
    PRIMARY KEY (username, id),
    FOREIGN KEY (username) REFERENCES Utilizador(username) ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id) REFERENCES Seguivel(id) ON DELETE CASCADE
);

CREATE TABLE GostaDe(
    username    VARCHAR(30),
    id          INT,
    PRIMARY KEY (username, id),
    FOREIGN KEY (username) REFERENCES Utilizador(username) ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id) REFERENCES Conteudo(id) ON DELETE CASCADE
);

CREATE TABLE Marca(
    id              INT,
    nome            VARCHAR(50) NOT NULL,
    sede            VARCHAR(50),
    data_criacao    DATE,
    PRIMARY KEY (id),
    FOREIGN KEY (id) REFERENCES Seguivel (id) ON DELETE CASCADE
);

CREATE TABLE Evento(
    idEvento    INT,
    idMarca     INT,
    ano         INT NOT NULL,
    epoca       VARCHAR(30) NOT NULL,
    local       VARCHAR(50),
    descricao   VARCHAR(400),
    PRIMARY KEY (idEvento, idMarca),
    UNIQUE (idMarca, ano, epoca),
    FOREIGN KEY (idMarca) REFERENCES Marca (id) ON DELETE CASCADE
);

CREATE TABLE Modelo(
    id      INT,
    nome    VARCHAR(50),
    tipo    VARCHAR(30),
    idade   INT,
    origem  VARCHAR(30),
    PRIMARY KEY (id),
    FOREIGN KEY (id) REFERENCES Seguivel(id) ON DELETE CASCADE,
    CHECK (idade >= 18 AND idade <= 99)
);

CREATE TABLE Estilista(
    id      INT,
    nome    VARCHAR(30) NOT NULL,
    idMarca INT,
    PRIMARY KEY (id),
    FOREIGN KEY (idMarca) REFERENCES Marca (id) ON DELETE SET NULL,
    FOREIGN KEY (id) REFERENCES Seguivel(id)
);

CREATE TABLE Colecao(
    id          INT,
    nome        VARCHAR(30) NOT NULL,
    idEvento    INT,
    idMarca     INT,
    PRIMARY KEY (id),
    FOREIGN KEY (id) REFERENCES Conteudo (id) ON DELETE CASCADE,
    FOREIGN KEY (idEvento, idMarca) REFERENCES Evento(idEvento, idMarca) ON DELETE CASCADE
);

CREATE TABLE EstilistaCriaColecao(
    idEstilista INT,
    idColecao   INT,
    PRIMARY KEY (idEstilista, idColecao),
    FOREIGN KEY (idEstilista) REFERENCES Estilista (id) ON DELETE CASCADE,
    FOREIGN KEY (idColecao) REFERENCES Colecao (id) ON DELETE CASCADE
);

CREATE TABLE Look(
    idLook      INT,
    idColecao   INT NOT NULL,
    descricao   VARCHAR(100),
    idModelo    INT,
    PRIMARY KEY (idLook),
    FOREIGN KEY (idColecao) REFERENCES Colecao(id),
    FOREIGN KEY (idLook) REFERENCES Conteudo(id) ON DELETE CASCADE,
    FOREIGN KEY (idModelo) REFERENCES Modelo(id) ON DELETE SET NULL
);

CREATE TABLE Roupa(
    idRoupa     INT,
    idLook      INT,
    cor         VARCHAR(30),
    nome        VARCHAR(30),
    PRIMARY KEY (idRoupa, idLook),
    FOREIGN KEY (idLook) REFERENCES Look(idLook) ON UPDATE CASCADE ON DELETE CASCADE
);


CREATE TABLE Comentario (
    idComentario INT IDENTITY(1,1) PRIMARY KEY,
    texto VARCHAR(500),
    data_hora DATETIME DEFAULT GETDATE(),
    nLikes INT DEFAULT 0,
    username VARCHAR(30),
    idEvento INT,
    idMarca INT,
    FOREIGN KEY (username) REFERENCES Utilizador(username),
    FOREIGN KEY (idEvento, idMarca) REFERENCES Evento(idEvento, idMarca) ON DELETE CASCADE
);



CREATE TABLE LikesComentario (
    username VARCHAR(30),
    idComentario INT,
    data_like DATETIME DEFAULT GETDATE(),
    
    PRIMARY KEY (username, idComentario),
    
    FOREIGN KEY (username) REFERENCES Utilizador(username) ON DELETE NO ACTION, 
    FOREIGN KEY (idComentario) REFERENCES Comentario(idComentario) ON DELETE CASCADE
);

CREATE TABLE FollowUser (
    username_seguidor VARCHAR(30), 
    username_seguido VARCHAR(30),  
    data_follow DATETIME DEFAULT GETDATE(),

    PRIMARY KEY (username_seguidor, username_seguido),
    
    FOREIGN KEY (username_seguidor) REFERENCES Utilizador(username), 
    FOREIGN KEY (username_seguido) REFERENCES Utilizador(username)   
);