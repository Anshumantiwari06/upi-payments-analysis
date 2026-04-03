-- ============================================
-- Query 04: Year over Year Comparison
-- Purpose : Compare total and average monthly
--           performance across 2024, 2025, 2026
-- Technique: Subquery + GROUP BY year
-- Insight  : Volume grew 33.4% from 2024 to 2025
--            Ticket size declined 8.6% YoY
-- ============================================

SELECT
    EXTRACT(YEAR FROM month::date) AS year,
    COUNT(*) AS months_of_data,
    ROUND(SUM(volume_lakh)::numeric, 2) AS total_volume_lakh,
    ROUND(AVG(volume_lakh)::numeric, 2) AS avg_monthly_volume,
    ROUND(SUM(value_crore)::numeric, 2) AS total_value_crore,
    ROUND(AVG(avg_ticket_size_rs)::numeric, 2) AS avg_ticket_size_rs
FROM (
    SELECT
        month,
        volume_lakh,
        value_crore,
        (value_crore * 10000000 / (volume_lakh * 100000)) AS avg_ticket_size_rs
    FROM upi_monthly
) subquery
GROUP BY year
ORDER BY year;
