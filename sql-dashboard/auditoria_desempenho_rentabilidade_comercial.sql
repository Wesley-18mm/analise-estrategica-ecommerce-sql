-- Auditoria de desempenho e rentabilidade comercial
-- Consultas utilizadas para gerar as tabelas de análise do dashboard no Power BI
-- Banco de dados: PostgreSQL
-- Schema: sales


-- 1. Eficiência Comercial

SELECT
    COUNT(visit_page_date) AS "Visitaram Plataforma",
    COUNT(paid_date) AS "Compraram",
    COUNT(paid_date) * 1.0 / COUNT(*) AS "Proporção",
    COUNT(visit_page_date) - COUNT(paid_date) AS "Visitaram e Não Compraram"
FROM sales.funnel;


-- 2. Desempenho Financeiro

SELECT
    ROUND(SUM(pro.price * (1 + fun.discount))
        FILTER (WHERE fun.paid_date IS NOT NULL), 2)
        AS "Faturamento Realizado",

    ROUND(AVG(pro.price * (1 + fun.discount))
        FILTER (WHERE fun.paid_date IS NOT NULL), 2)
        AS "Ticket Médio",

    ROUND(MAX(pro.price * (1 + fun.discount))
        FILTER (WHERE fun.paid_date IS NOT NULL), 2)
        AS "Maior Valor de Compra",

    ROUND(MIN(pro.price * (1 + fun.discount))
        FILTER (WHERE fun.paid_date IS NOT NULL), 2)
        AS "Menor Valor de Compra",

    ROUND(SUM(pro.price)
        FILTER (WHERE fun.paid_date IS NULL
                AND fun.visit_page_date IS NOT NULL), 2)
        AS "Potencial Não Convertido (preço de tabela)"
FROM sales.funnel AS fun
LEFT JOIN sales.products AS pro
    ON fun.product_id = pro.product_id;


-- 3. Desempenho dos Produtos

SELECT
    pro.model AS "Modelo",
    pro.price AS "Preço Unitário",

    COALESCE(
        ROUND(SUM(pro.price * (1.0 + fun.discount))
            FILTER (WHERE fun.paid_date IS NOT NULL), 2),
        0
    ) AS "Faturamento",

    COUNT(fun.paid_date) AS "Unidades Vendidas",

    COUNT(fun.visit_page_date)
        FILTER (WHERE fun.paid_date IS NULL)
        AS "Visitas Sem Compras",

    AVG(fun.discount)
        FILTER (WHERE fun.paid_date IS NOT NULL)
        AS "Desconto Médio",

    COUNT(fun.paid_date) * 1.0
        / NULLIF(COUNT(fun.visit_page_date), 0)
        AS "Taxa de Conversão"
FROM sales.products AS pro
LEFT JOIN sales.funnel AS fun
    ON pro.product_id = fun.product_id
GROUP BY pro.model, pro.price
ORDER BY "Faturamento" DESC;


-- 4. Desempenho das Unidades Comerciais (Lojas)

SELECT
    sto.store_name AS "Lojas",

    COUNT(fun.paid_date) AS "Compras",

    SUM(pro.price * (1.0 + fun.discount))
        FILTER (WHERE fun.paid_date IS NOT NULL)
        AS "Faturamento",

    COUNT(DISTINCT fun.customer_id)
        FILTER (WHERE fun.paid_date IS NULL)
        AS "Clientes Sem Compras",

    COUNT(fun.paid_date) * 1.0
        / NULLIF(COUNT(fun.visit_page_date), 0)
        AS "Taxa de Conversão"
FROM sales.stores AS sto
LEFT JOIN sales.funnel AS fun
    ON sto.store_id = fun.store_id
LEFT JOIN sales.products AS pro
    ON pro.product_id = fun.product_id
GROUP BY sto.store_name
ORDER BY "Faturamento" DESC NULLS LAST;


-- 5. Perfil Financeiro dos Clientes

SELECT
    CASE
        WHEN cus.income <= 15000 THEN 'Baixa Renda'
        WHEN cus.income <= 35000 THEN 'Média Renda'
        ELSE 'Alta Renda'
    END AS "Faixa Salarial",

    SUM(pro.price * (1.0 + fun.discount))
        FILTER (WHERE fun.paid_date IS NOT NULL)
        AS "Valor Gerado Por Grupo",

    AVG(pro.price * (1.0 + fun.discount))
        FILTER (WHERE fun.paid_date IS NOT NULL)
        AS "Ticket Médio"
FROM sales.customers AS cus
LEFT JOIN sales.funnel AS fun
    ON cus.customer_id = fun.customer_id
LEFT JOIN sales.products AS pro
    ON pro.product_id = fun.product_id
GROUP BY "Faixa Salarial"
ORDER BY "Valor Gerado Por Grupo" DESC;
