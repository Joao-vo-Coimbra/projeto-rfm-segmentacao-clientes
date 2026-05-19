-- ================================================
-- Projeto RFM - Segmentação de Clientes
-- Autor: [seu nome]
-- Data: 2026-05
-- Dataset: Online Retail II (Kaggle)
-- ================================================

-- 1. BANCO DE DADOS
-- ================================================
CREATE DATABASE IF NOT EXISTS rfm_project;
USE rfm_project;

-- 2. VIEW BASE - Calcula R, F e M por cliente
-- ================================================
-- Recência: dias desde a última compra (referência: 2011-12-10)
-- Frequência: número de pedidos distintos
-- Monetário: valor total gasto
CREATE OR REPLACE VIEW vw_rfm AS
SELECT
    `Customer ID`,
    DATEDIFF('2011-12-10', MAX(InvoiceDate)) AS recencia,
    COUNT(DISTINCT Invoice)                   AS frequencia,
    ROUND(SUM(TotalPrice), 2)                AS monetario
FROM transactions
GROUP BY `Customer ID`;

-- 3. VIEW SCORES - Pontua cada dimensão de 1 a 5
-- ================================================
-- NTILE(5) divide os clientes em 5 grupos iguais automaticamente
-- Score 5 = melhor grupo em cada dimensão
CREATE OR REPLACE VIEW vw_rfm_scores AS
SELECT
    `Customer ID`,
    recencia,
    frequencia,
    monetario,
    NTILE(5) OVER (ORDER BY recencia DESC)  AS r_score,
    NTILE(5) OVER (ORDER BY frequencia ASC) AS f_score,
    NTILE(5) OVER (ORDER BY monetario ASC)  AS m_score
FROM vw_rfm;

-- 4. VIEW SEGMENTOS - Classifica cada cliente
-- ================================================
CREATE OR REPLACE VIEW vw_rfm_segmentos AS
SELECT
    `Customer ID`,
    recencia,
    frequencia,
    monetario,
    r_score,
    f_score,
    m_score,
    CONCAT(r_score, f_score, m_score) AS rfm_score,
    CASE
        WHEN r_score = 5 AND f_score >= 4 AND m_score >= 4 THEN 'Campeão'
        WHEN r_score >= 4 AND f_score >= 3                  THEN 'Cliente fiel'
        WHEN r_score >= 3 AND f_score = 1                   THEN 'Novo cliente'
        WHEN r_score >= 3 AND f_score >= 3                  THEN 'Potencial'
        WHEN r_score = 2 AND f_score >= 3                   THEN 'Em risco'
        WHEN r_score = 1 AND f_score >= 3                   THEN 'Perdido valioso'
        ELSE 'Perdido'
    END AS segmento
FROM vw_rfm_scores;

-- 5. ANÁLISE FINAL - Resumo por segmento
-- ================================================
SELECT
    segmento,
    COUNT(*)                   AS total_clientes,
    ROUND(AVG(monetario), 2)  AS ticket_medio,
    ROUND(AVG(recencia), 0)   AS recencia_media
FROM vw_rfm_segmentos
GROUP BY segmento
ORDER BY ticket_medio DESC;