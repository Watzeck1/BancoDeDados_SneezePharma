CREATE DATABASE SneezePharma;

USE SneezePharma;
GO


CREATE TABLE Clientes (
    idCliente INT NOT NULL PRIMARY KEY IDENTITY (1,1),
    Nome VARCHAR(50) NOT NULL,
    CPF NUMERIC NOT NULL UNIQUE,
    DataNascimento DATE NOT NULL,
    DataCadastro DATE NOT NULL,
    UltimaCompra DATE,
    FoneDDD NUMERIC(2,0) NOT NULL,
    FoneNumero NUMERIC(9,0) NOT NULL,
    Situacao CHAR(1) NOT NULL CHECK (Situacao IN ('A', 'I'))
);


CREATE TABLE ClientesRestritos(
    idCliente INT NOT NULL PRIMARY KEY,
    FOREIGN KEY (idCliente) REFERENCES Clientes(idCliente)
);

CREATE TABLE VendaMedicamentos(
    idVendaMedicamento INT NOT NULL PRIMARY KEY IDENTITY (1,1),
    DataVenda DATE NOT NULL,
    idCliente INT NOT NULL FOREIGN KEY REFERENCES Clientes(idCliente)
);

CREATE TABLE ItemVendaMedicamentos(
    idItemVendaMedicamento INT NOT NULL PRIMARY KEY IDENTITY (1,1),
    Quantidade INT NOT NULL,
    ValorUnitario DECIMAL(6,2) NOT NULL,
    idVendaMedicamento INT NOT NULL FOREIGN KEY REFERENCES VendaMedicamentos(idVendaMedicamento),
    idMedicamento INT NOT NULL FOREIGN KEY REFERENCES Medicamentos(idMedicamento)
);

CREATE TABLE Medicamentos(
    idMedicamento INT NOT NULL PRIMARY KEY IDENTITY (1,1),
    Nome VARCHAR(50) NOT NULL,
    ValorVenda DECIMAL(8,2) NOT NULL,
    CodigoDeBarras CHAR(13) NOT NULL UNIQUE,
    CONSTRAINT CB
    CHECK (CodigoDeBarras NOT LIKE '%[^0-9]%'),
    Categoria CHAR(1) NOT NULL CHECK (Categoria IN ('A', 'B', 'I', 'V')),
    Situacao CHAR(1) NOT NULL CHECK (Situacao IN ('A', 'I')),
    UltimaVenda DATE,
    DataCadastro DATE NOT NULL
);

CREATE TABLE ProducaoMedicamentos(
    idProducaoMedicamento INT NOT NULL PRIMARY KEY IDENTITY (1,1),
    DataProducao DATE NOT NULL,
    idMedicamento INT NOT NULL FOREIGN KEY REFERENCES Medicamentos(idMedicamento)
);

CREATE TABLE ItemProducaoMedicamentos(
    idItemProducaoMedicamento INT NOT NULL PRIMARY KEY IDENTITY (1,1),
    QuantidadePrincipioAtivo INT NOT NULL,
    idLetra CHAR(2) NOT NULL,
    idNumero CHAR(4) NOT NULL,
    idProducaoMedicamento INT NOT NULL FOREIGN KEY REFERENCES ProducaoMedicamentos(idProducaoMedicamento),
    CONSTRAINT FK_ItemProducaoMedicamentos_PrincipiosAtivos
    FOREIGN KEY (idLetra, idNumero) REFERENCES PrincipiosAtivos(idLetra, idNumero)
);

CREATE TABLE PrincipiosAtivos(
    idLetra CHAR(2) NOT NULL,
    idNumero CHAR(4) NOT NULL,
    CONSTRAINT CD
    CHECK (idNumero NOT LIKE '%[^0-9]%'),
    Nome VARCHAR(50) NOT NULL,
    Situacao CHAR(1) NOT NULL CHECK (Situacao IN ('A', 'I')),
    DataCadastro DATE NOT NULL,
    UltimaCompra DATE, 
    CONSTRAINT PK PRIMARY KEY (idLetra, idNumero)
);

CREATE TABLE CompraPrincipiosAtivos(
    idCompraPrincipiosAtivos INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    DataCompra DATE NOT NULL,
    idLetra CHAR(2) NOT NULL,
    idNumero CHAR(4) NOT NULL,
    CONSTRAINT FK_CompraMedicamentos_PrincipiosAtivos
    FOREIGN KEY (idLetra, idNumero) REFERENCES PrincipiosAtivos(idLetra, idNumero)
);

CREATE TABLE ItemCompraPrincipiosAtivos(
    idItemCompraPrincipiosAtivo INT NOT NULL PRIMARY KEY IDENTITY (1,1),
    Quantidade INT NOT NULL,
    ValorUnitario DECIMAL(8,2) NOT NULL,
    idCompraPrincipiosAtivos INT NOT NULL FOREIGN KEY REFERENCES CompraPrincipiosAtivos(idCompraPrincipiosAtivos)
);

CREATE TABLE Fornecedores_ItemCompraPrincipiosAtivos(
    idItemCompraPrincipiosAtivo INT NOT NULL,
    idFornecedor INT NOT NULL,
    CONSTRAINT PK_ItemCompraPrincipiosAtivo_Fornecedor PRIMARY KEY (idItemCompraPrincipiosAtivo, idFornecedor),

    CONSTRAINT FK_ItemCompraPrincipioAtivo FOREIGN KEY (idItemCompraPrincipiosAtivo) 
    REFERENCES ItemCompraPrincipiosAtivos(idItemCompraPrincipiosAtivo),

    CONSTRAINT FK_Fornecedor FOREIGN KEY (idFornecedor) REFERENCES Fornecedores(idFornecedor)
);

CREATE TABLE Fornecedores(
    idFornecedor INT NOT NULL PRIMARY KEY IDENTITY (1,1),
    CNPJ NUMERIC NOT NULL UNIQUE,
    RazaoSocial VARCHAR(50) NOT NULL,
    Pais VARCHAR(30) NOT NULL,
    DataAbertura DATE NOT NULL,
    DataCadastro DATE NOT NULL,
    UltimoFornecimento DATE,
    Situacao CHAR(1) NOT NULL CHECK (Situacao IN ('A', 'I')),
);

CREATE TABLE FornecedoresBloqueados(
    idFornecedor INT NOT NULL PRIMARY KEY,
    FOREIGN KEY (idFornecedor) REFERENCES Fornecedores(idFornecedor)
);

--Populando o Banco de Dados

INSERT INTO Clientes (Nome, CPF, DataNascimento,DataCadastro, UltimaCompra, FoneDDD,FoneNumero,Situacao)
VALUES ('Ana MAria da Silva', '13246579811', '1985/02/13', '2018/01/07', ' ', '16', '982167477', 'A'); 

SELECT * FROM Clientes

INSERT INTO Clientes(Nome, CPF, DataNascimento,DataCadastro, UltimaCompra, FoneDDD,FoneNumero,Situacao)
VALUES ('Pedro Nascimento Lima', '13245789414', '1970/07/11', '2023/12/01', ' ', '14', '992057719', 'A'),
       ('Alexandre Gomes', '98765432122', '1990/01/02', '2024/05/10', '2025/03/17', '33', '996331511', 'I'),
       ('Carol Brito', '52364793258', '2000/07/07', '2021/08/03', ' ', '66', '995550836', 'I'),
       ('Marcos Nanini', '69728633125', '1963/05/20', '2019/11/13', '2025/07/29', '67', '981146799', 'A');

SELECT * FROM Clientes

INSERT INTO ClientesRestritos(idCliente)
VALUES (4), (5);

INSERT INTO VendaMedicamentos(DataVenda, idCliente)
VALUES ('2020/02/28', '3'),
       ('2024/06/11', '2'),
       ('2025/09/19', '6');

SELECT * FROM VendaMedicamentos

INSERT INTO Medicamentos(Nome, ValorVenda, CodigoDeBarras, Categoria, Situacao, UltimaVenda, DataCadastro)
VALUES ('Dipirona','5.50','1234567891234','A','A','2025/11/05','2015/07/07'),
       ('Dorflex','8.75','1452400015369','A','A','2025/07/04','2015/07/07'),
       ('Centrum','110.00','1412300010599','V','I','2025/11/07','2020/02/02');

SELECT * FROM Medicamentos

INSERT INTO Fornecedores(CNPJ, RazaoSocial, Pais, DataAbertura, DataCadastro, UltimoFornecimento,Situacao)
VALUES ('12345678915963','MedicamentoLTDA','Brasil','2010/05/20','2020/10/10',NULL,'A'),
       ('13568721568321','DiodeFarm','Brasil','2018/03/14','2022/11/01','2024/07/08','I');

SELECT * FROM Fornecedores