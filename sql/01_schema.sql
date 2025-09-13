-- 01_schema.sql (ANSI-like, ajuste tipos para seu SGBD)
CREATE TABLE Usuarios (
    id_usuario INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    departamento VARCHAR(50),
    nivel_acesso VARCHAR(20)
);

CREATE TABLE Tecnicos (
    id_tecnico INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(50)
);

CREATE TABLE Categorias (
    id_categoria INT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    criticidade VARCHAR(20)
    -- CHECK (criticidade IN ('Baixa','Média','Alta','Crítica')) -- ative se suportado
);

CREATE TABLE Chamados (
    id_chamado INT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_categoria INT NOT NULL,
    id_tecnico INT NOT NULL,
    data_abertura DATETIME NOT NULL,
    data_fechamento DATETIME NULL,
    status VARCHAR(20),
    prioridade VARCHAR(20),
    sla_previsto INT NOT NULL, -- em horas
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario),
    FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria),
    FOREIGN KEY (id_tecnico) REFERENCES Tecnicos(id_tecnico)
);

CREATE TABLE Interacoes (
    id_interacao INT PRIMARY KEY,
    id_chamado INT NOT NULL,
    id_tecnico INT NOT NULL,
    data_interacao DATETIME NOT NULL,
    descricao TEXT,
    FOREIGN KEY (id_chamado) REFERENCES Chamados(id_chamado),
    FOREIGN KEY (id_tecnico) REFERENCES Tecnicos(id_tecnico)
);
