CREATE SCHEMA pegada_carbono;
USE pegada_carbono;
CREATE TABLE recomendacao (
    id_recomendacao INT NOT NULL AUTO_INCREMENT,
    descricao VARCHAR(250),
    beneficios VARCHAR(250),
    PRIMARY KEY (id_recomendacao)
);

CREATE TABLE pergunta (
    id_pergunta INT NOT NULL AUTO_INCREMENT,
    texto_pergunta VARCHAR(250),
    categoria VARCHAR(50),
    valor_pergunta INT,
    PRIMARY KEY (id_pergunta)
);


CREATE TABLE utilizador (
    id_utilizador INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(150),
    idade INT,
    email VARCHAR(50),
    password VARCHAR(50),
    PRIMARY KEY (id_utilizador)
);

CREATE TABLE resposta (
    id_resposta INT NOT NULL AUTO_INCREMENT,
    id_utilizador INT NOT NULL,
    id_pergunta INT NOT NULL,
    texto_resposta VARCHAR(250),
    PRIMARY KEY (id_resposta,id_pergunta,id_utilizador),
    FOREIGN KEY (id_pergunta) REFERENCES pergunta(id_pergunta),
    FOREIGN KEY (id_utilizador) REFERENCES utilizador(id_utilizador)
);

CREATE TABLE pegada_carbono (
    id_pegadaCarbono INT NOT NULL AUTO_INCREMENT,
    id_utilizador INT NOT NULL,
    casa INT,
    transporte_aerio INT,
    transporte_terrestre INT,
    reciclagem INT,
    total INT,
    PRIMARY KEY (id_pegadaCarbono,id_utilizador),
    FOREIGN KEY (id_utilizador) REFERENCES utilizador(id_utilizador)
);

CREATE TABLE recomendacao_pegadaCarbono (
    id_recomendacao_pegadaCarbono INT NOT NULL AUTO_INCREMENT,
    id_pegadaCarbono INT,
    id_recomendacao INT,
    PRIMARY KEY (id_recomendacao_pegadaCarbono,id_pegadaCarbono,id_recomendacao),
    FOREIGN KEY (id_pegadaCarbono) REFERENCES pegada_carbono(id_pegadaCarbono),
    FOREIGN KEY (id_recomendacao) REFERENCES recomendacao(id_recomendacao)
);



INSERT INTO pergunta (texto_pergunta,categoria,valor_pergunta)
VALUES ("Quanto paga de eletrecidade por mes?","casa",105),
("Quanto paga de gas por mes?","casa",105),
("Quanto paga de oleo por mes?","casa",113),
("Quantas viagens de 4 horas ou menos faz annualmente?","transporte_aerio",1100),
("Quantas viagens de 4 horas ou maior faz annualmente?","transporte_aerio",4400),
("Quantos quilometros faz com o seu automovel annualmente?","transporte terrestre",1),
("Recicla papel? (se sim introduza 1)","reciclagem",184),
("Recicla aluminio e latas? (se sim introduza 1)","reciclagem",166);

INSERT INTO recomendacao (descricao,beneficios)
VALUES ("Utilizar lampadas LED","Menor consumo energetico"),
("Tomar choveiros em vez de banhos","Menor uso de agua"),
("Instalar paineis solares","Menor consumo energetico"),
("Utilizar transporte publico","Menor criação de Co2"),
("Utilizar carros eletricos","Menor criação de Co2"),
("Reutilizar papel,plastico e metal quando possivel","Menor poluição"),
("Reciclar o lixo em ecopontos","Menor poluição");


INSERT INTO utilizador (nome,idade,email,password)
VALUES ("Ricardo Mendes",25,"Rmendes@gmail.com","passwrodABC"),
("Maria Alves",31,"Malves@gmail.com","password321"),
("Sergio Freitas",19,"SF123@gmail.com","sergiopassword"),
("Ana Sivla", 25,"Anasilva@gmail.com","anasilva123");

INSERT INTO resposta (id_utilizador,texto_resposta,id_pergunta)
VALUES (1,80,1),(1,25,2),(1,0,3),(1,0,4),(1,0,5),(1,11300,6),(1,1,7),(1,1,8),
(2,50,1),(2,35,2),(2,25,3),(2,2,4),(2,1,5),(2,8500,6),(2,1,7),(2,1,8),
(3,40,1),(3,0,2),(3,0,3),(3,0,4),(3,2,5),(3,5000,6),(3,0,7),(3,0,8),
(4,40,1),(4,20,2),(4,20,3),(4,2,4),(4,1,5),(4,5000,6),(4,0,7),(4,0,8),
(4,43,1),(4,25,2),(4,0,3),(4,2,4),(4,0,5),(4,5000,6),(4,1,7),(4,1,8);

INSERT INTO pegada_carbono (id_utilizador,casa,transporte_aerio,transporte_terrestre,reciclagem,total)
VALUES (1,1600,0,2500,0,4100),
(2,11645,6600,8500,0,26745),
(3,4080,8800,5000,350,18230),
(4,8560,6600,5000,184,20510),
(4,7140,2200,5000,0,14340);

INSERT INTO recomendacao_pegadaCarbono (id_pegadaCarbono,id_recomendacao)
VALUES (1,1),(1,2),(1,3),(1,4),(1,5),
(2,1),(2,3),(2,4),(2,5),
(3,5),
(4,1),(4,2),(4,3),(4,5),
(5,1),(5,3);

/////////////////////////////////////////////////////////////////////////////////////////////////
//EXEMPLO DE PEGADA DE CARBONO
SELECT utilizador.nome, pegada_carbono.total, pegada_carbono.data
FROM utilizador
INNER JOIN pegada_carbono ON utilizador.id_utilizador = pegada_carbono.id_utilizador;

//EXEMPLO DE UMA RESPOSTA A UMA PERGUNTA
SELECT utilizador.nome, pergunta.texto_pergunta, resposta.texto_resposta
FROM utilizador 
INNER JOIN resposta ON utilizador.id_utilizador = resposta.id_utilizador
INNER JOIN pergunta ON resposta.id_pergunta = pergunta.id_pergunta;

/////////////////////////////////////////////////////////////////////////////////////////////////
// exemplos do relatorio
SELECT * FROM utilizador;


UPDATE recomendacao
SET descricao = 'Nova descrição da recomendação'
WHERE id_recomendacao = 1;

SELECT AVG(idade) AS media_idade FROM utilizador;


DELETE FROM pegada_carbono
WHERE id_pegadaCarbono = 1 AND id_utilizador = 1;

SELECT * FROM pegada_carbono
WHERE id_utilizador = 1
ORDER BY data DESC
LIMIT 1;

SELECT p.texto_pergunta, r.texto_resposta
FROM pergunta p
INNER JOIN resposta r ON p.id_pergunta = r.id_pergunta
WHERE r.id_utilizador = 1;