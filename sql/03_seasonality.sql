-- ============================================
-- Query 03: Seasonal Patterns by Calendar Month
-- Purpose : Find which months consistently show
--           highest and lowest UPI volumes
-- Technique: GROUP BY with EXTRACT and TO_CHAR
-- Insight  : November is peak (avg 186429 lakh)
--            March is weakest (avg 141044 lakh)
-- ============================================

SELECT
    TO_CHAR(month::date, 'Mon') AS month_name,
    EXTRACT(MONTH FROM month::date) AS month_num,
    ROUND(AVG(volume_lakh)::numeric, 2) AS avg_volume_lakh,
    ROUND(MIN(volume_lakh)::numeric, 2) AS min_volume_lakh,
    ROUND(MAX(volume_lakh)::numeric, 2) AS max_volume_lakh
FROM upi_monthly
GROUP BY month_name, month_num
ORDER BY month_num;
