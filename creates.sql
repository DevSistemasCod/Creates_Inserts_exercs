CREATE DATABASE banco_modelo02;
USE banco_modelo02;

CREATE TABLE departamento (
    sigla VARCHAR(20) PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    qtd_funcionarios INT NOT NULL DEFAULT 0 CHECK (qtd_funcionarios >= 0)
);

CREATE TABLE funcionario (
    codigo INT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cargo VARCHAR(100) NOT NULL,
    sigla_depto VARCHAR(20) NULL,
    data_admissao DATE NOT NULL,
    salario DECIMAL(10,2) NOT NULL CHECK (salario >= 0),
    CONSTRAINT fk_departamento_funcionario FOREIGN KEY (sigla_depto) 
    REFERENCES departamento(sigla) ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE projeto (
    codigo INT PRIMARY KEY,
    sigla VARCHAR(20) NOT NULL UNIQUE,
    nome VARCHAR(50) NOT NULL UNIQUE,
    codigo_responsavel INT NULL,
    sigla_depto VARCHAR(20) NULL,
    CONSTRAINT fk_departamento_projeto FOREIGN KEY (sigla_depto) 
    REFERENCES departamento(sigla) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_funcionario_projeto FOREIGN KEY (codigo_responsavel) 
    REFERENCES funcionario(codigo) ON DELETE SET NULL ON UPDATE CASCADE
);
