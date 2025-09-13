-- 03_queries.sql (Consultas analíticas)

-- 1) Chamados por categoria e criticidade
SELECT cat.nome_categoria, cat.criticidade, COUNT(*) AS total
FROM Chamados c
JOIN Categorias cat ON cat.id_categoria = c.id_categoria
GROUP BY cat.nome_categoria, cat.criticidade
ORDER BY total DESC;

-- 2) Abertos x Fechados x Em Andamento x Pendente
SELECT status, COUNT(*) AS total
FROM Chamados
GROUP BY status;

-- 3) SLA cumprido x violado (somente fechados)
-- Ajuste a função TIMESTAMPDIFF conforme seu SGBD (Postgres: DATE_PART/AGE; SQL Server: DATEDIFF)
SELECT
  SUM(CASE WHEN (strftime('%s', c.data_fechamento) - strftime('%s', c.data_abertura))/3600.0 <= c.sla_previsto THEN 1 ELSE 0 END) AS sla_cumprido,
  SUM(CASE WHEN (strftime('%s', c.data_fechamento) - strftime('%s', c.data_abertura))/3600.0 > c.sla_previsto THEN 1 ELSE 0 END) AS sla_violado
FROM Chamados c
WHERE c.status = 'Fechado';

-- 3b) Tempo médio de resolução por técnico (horas)
SELECT t.nome AS tecnico,
       AVG( (strftime('%s', c.data_fechamento) - strftime('%s', c.data_abertura))/3600.0 ) AS tempo_medio_h
FROM Chamados c
JOIN Tecnicos t ON t.id_tecnico = c.id_tecnico
WHERE c.status = 'Fechado'
GROUP BY t.nome
ORDER BY tempo_medio_h ASC;

-- 4) Top 5 usuários que mais abrem chamados
SELECT u.nome, u.departamento, COUNT(*) AS total
FROM Chamados c
JOIN Usuarios u ON u.id_usuario = c.id_usuario
GROUP BY u.nome, u.departamento
ORDER BY total DESC
LIMIT 5;

-- 5) Heatmap por dia da semana x hora de abertura (útil no Power BI)
SELECT
  CAST (strftime('%w', c.data_abertura) AS INT) AS dia_semana_num,
  CAST (strftime('%H', c.data_abertura) AS INT) AS hora,
  COUNT(*) AS total
FROM Chamados c
GROUP BY 1,2
ORDER BY total DESC;
