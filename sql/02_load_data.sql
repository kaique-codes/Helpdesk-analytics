-- 02_load_data.sql
-- Carregue os CSVs para seu SGBD. Exemplos:

-- MySQL/MariaDB (ajuste PATH e permissões de FILE):
-- LOAD DATA INFILE '/path/usuarios.csv' INTO TABLE Usuarios
-- FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;

-- PostgreSQL (psql + \copy):
-- \copy Usuarios FROM 'dataset/usuarios.csv' WITH (FORMAT csv, HEADER true);

-- SQL Server (BULK INSERT):
-- BULK INSERT Usuarios FROM 'C:\\dataset\\usuarios.csv' WITH (FIRSTROW=2, FIELDTERMINATOR=',', ROWTERMINATOR='\n', CODEPAGE='65001');

-- SQLite (sqlite3):
-- .mode csv
-- .import dataset/usuarios.csv Usuarios

-- Repita para as demais tabelas: Tecnicos, Categorias, Chamados, Interacoes.
