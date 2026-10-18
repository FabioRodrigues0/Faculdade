/* =====================================================================
   schema.sql — Esquema da base de dados do Stand Automóvel
   SGBD: Microsoft SQL Server
   Executar no SSMS / Azure Data Studio / sqlcmd:
       sqlcmd -S localhost -U sa -P <password> -i schema.sql
   ===================================================================== */

IF DB_ID(N'StandCarros') IS NULL
    CREATE DATABASE StandCarros;
GO

USE StandCarros;
GO

/* Remover tabelas pela ordem inversa das dependências (FKs) */
DROP TABLE IF EXISTS dbo.TestDrives;
DROP TABLE IF EXISTS dbo.Vendas;
DROP TABLE IF EXISTS dbo.Clientes;
DROP TABLE IF EXISTS dbo.Veiculos;
GO

/* ---------------------------------------------------------------------
   Veiculos — inventário do stand
   --------------------------------------------------------------------- */
CREATE TABLE dbo.Veiculos (
    id            INT IDENTITY(1,1) NOT NULL,
    marca         NVARCHAR(50)      NOT NULL,
    modelo        NVARCHAR(80)      NOT NULL,
    ano           SMALLINT          NOT NULL,
    preco         DECIMAL(10,2)     NOT NULL,
    quilometragem INT               NOT NULL CONSTRAINT DF_Veiculos_km DEFAULT (0),
    combustivel   NVARCHAR(20)      NOT NULL,
    disponivel    BIT               NOT NULL CONSTRAINT DF_Veiculos_disp DEFAULT (1),
    imagem_url    NVARCHAR(500)     NULL,

    CONSTRAINT PK_Veiculos PRIMARY KEY (id),
    CONSTRAINT CK_Veiculos_ano   CHECK (ano BETWEEN 1950 AND 2100),
    CONSTRAINT CK_Veiculos_preco CHECK (preco >= 0),
    CONSTRAINT CK_Veiculos_km    CHECK (quilometragem >= 0),
    CONSTRAINT CK_Veiculos_comb  CHECK (combustivel IN
        (N'Gasolina', N'Gasóleo', N'Híbrido', N'Elétrico', N'GPL'))
);

/* ---------------------------------------------------------------------
   Clientes
   --------------------------------------------------------------------- */
CREATE TABLE dbo.Clientes (
    id       INT IDENTITY(1,1) NOT NULL,
    nome     NVARCHAR(120)     NOT NULL,
    email    NVARCHAR(120)     NOT NULL,
    telefone NVARCHAR(20)      NULL,
    nif      CHAR(9)           NOT NULL,

    CONSTRAINT PK_Clientes       PRIMARY KEY (id),
    CONSTRAINT UQ_Clientes_email UNIQUE (email),
    CONSTRAINT UQ_Clientes_nif   UNIQUE (nif),
    -- NIF português: exatamente 9 dígitos
    CONSTRAINT CK_Clientes_nif   CHECK (nif NOT LIKE '%[^0-9]%' AND LEN(nif) = 9)
);

/* ---------------------------------------------------------------------
   Vendas — relação N:1 com Clientes e 1:1 com Veiculos
   (um veículo só pode ser vendido uma vez → UNIQUE em veiculo_id)
   --------------------------------------------------------------------- */
CREATE TABLE dbo.Vendas (
    id          INT IDENTITY(1,1) NOT NULL,
    cliente_id  INT               NOT NULL,
    veiculo_id  INT               NOT NULL,
    data_venda  DATETIME2(0)      NOT NULL CONSTRAINT DF_Vendas_data DEFAULT (SYSDATETIME()),
    preco_final DECIMAL(10,2)     NOT NULL,

    CONSTRAINT PK_Vendas         PRIMARY KEY (id),
    CONSTRAINT FK_Vendas_Cliente FOREIGN KEY (cliente_id) REFERENCES dbo.Clientes(id),
    CONSTRAINT FK_Vendas_Veiculo FOREIGN KEY (veiculo_id) REFERENCES dbo.Veiculos(id),
    CONSTRAINT UQ_Vendas_Veiculo UNIQUE (veiculo_id),
    CONSTRAINT CK_Vendas_preco   CHECK (preco_final >= 0)
);

/* ---------------------------------------------------------------------
   TestDrives — agendamentos (relação N:M entre Clientes e Veiculos)
   Um veículo não pode ter dois test drives à mesma hora.
   --------------------------------------------------------------------- */
CREATE TABLE dbo.TestDrives (
    id          INT IDENTITY(1,1) NOT NULL,
    cliente_id  INT               NOT NULL,
    veiculo_id  INT               NOT NULL,
    data_hora   DATETIME2(0)      NOT NULL,
    estado      NVARCHAR(20)      NOT NULL CONSTRAINT DF_TD_estado DEFAULT (N'Pendente'),
    observacoes NVARCHAR(500)     NULL,

    CONSTRAINT PK_TestDrives         PRIMARY KEY (id),
    CONSTRAINT FK_TestDrives_Cliente FOREIGN KEY (cliente_id) REFERENCES dbo.Clientes(id) ON DELETE CASCADE,
    CONSTRAINT FK_TestDrives_Veiculo FOREIGN KEY (veiculo_id) REFERENCES dbo.Veiculos(id) ON DELETE CASCADE,
    CONSTRAINT UQ_TestDrives_slot    UNIQUE (veiculo_id, data_hora),
    CONSTRAINT CK_TestDrives_estado  CHECK (estado IN
        (N'Pendente', N'Confirmado', N'Realizado', N'Cancelado'))
);
GO

/* Índices de apoio aos filtros de pesquisa da página inicial */
CREATE INDEX IX_Veiculos_marca       ON dbo.Veiculos(marca);
CREATE INDEX IX_Veiculos_combustivel ON dbo.Veiculos(combustivel);
CREATE INDEX IX_Veiculos_preco       ON dbo.Veiculos(preco);
GO

/* =====================================================================
   Dados de teste
   ===================================================================== */
INSERT INTO dbo.Veiculos (marca, modelo, ano, preco, quilometragem, combustivel, disponivel, imagem_url) VALUES
 (N'Volkswagen', N'Golf 1.6 TDI',      2019, 17950.00,  84500, N'Gasóleo',  1, N'https://images.unsplash.com/photo-1541899481282-d53bffe3c35d?w=800'),
 (N'BMW',        N'320d Touring',      2020, 29900.00,  62000, N'Gasóleo',  1, N'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=800'),
 (N'Tesla',      N'Model 3 Long Range',2022, 38500.00,  31000, N'Elétrico', 1, N'https://images.unsplash.com/photo-1560958089-b8a1929cea89?w=800'),
 (N'Toyota',     N'Corolla Hybrid',    2021, 23400.00,  45000, N'Híbrido',  1, NULL),
 (N'Renault',    N'Clio 1.0 TCe',      2018, 11990.00,  98000, N'Gasolina', 1, NULL),
 (N'Dacia',      N'Sandero Bi-Fuel',   2023, 14500.00,  12000, N'GPL',      0, NULL);

INSERT INTO dbo.Clientes (nome, email, telefone, nif) VALUES
 (N'Ana Silva',     N'ana.silva@example.pt',   N'912345678', '123456789'),
 (N'Bruno Costa',   N'bruno.costa@example.pt', N'934567890', '234567890'),
 (N'Carla Mendes',  N'carla.m@example.pt',     NULL,         '345678901');

INSERT INTO dbo.Vendas (cliente_id, veiculo_id, data_venda, preco_final) VALUES
 (2, 6, '2026-09-01T11:00:00', 14000.00);

INSERT INTO dbo.TestDrives (cliente_id, veiculo_id, data_hora, estado, observacoes) VALUES
 (1, 3, '2026-10-02T10:00:00', N'Confirmado', N'Cliente interessado em financiamento'),
 (3, 1, '2026-10-03T15:30:00', N'Pendente',   NULL);
GO
