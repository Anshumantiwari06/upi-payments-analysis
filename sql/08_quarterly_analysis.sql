-- ============================================
-- Query 08: Quarterly Analysis (India FY)
-- Purpose : Compare UPI performance by financial
--           quarter — India FY runs April to March
-- Technique: CASE WHEN + GROUP BY quarter
-- Insight  : Q3 (Oct-Dec) peak every year driven
--            by Diwali festive season
--            Q4 (Jan-Mar) weakest but fastest
--            growing at 37.2% YoY
-- ============================================

SELECT
    EXTRACT(YEAR FROM month::date) AS year,
    CASE
        WHEN EXTRACT(MONTH FROM month::date) IN (4,5,6)   THEN 'Q1 (Apr-Jun)'
        WHEN EXTRACT(MONTH FROM month::date) IN (7,8,9)   THEN 'Q2 (Jul-Sep)'
        WHEN EXTRACT(MONTH FROM month::date) IN (10,11,12) THEN 'Q3 (Oct-Dec)'
        WHEN EXTRACT(MONTH FROM month::date) IN (1,2,3)   THEN 'Q4 (Jan-Mar)'
    END AS financial_quarter,
    COUNT(*) AS months,
    ROUND(SUM(volume_lakh)::numeric, 2) AS total_volume_lakh,
    ROUND(AVG(volume_lakh)::numeric, 2) AS avg_monthly_volume,
    ROUND(
        AVG(value_crore * 10000000 / (volume_lakh * 100000))::numeric
    , 2) AS avg_ticket_size_rs
FROM upi_monthly
GROUP BY year, financial_quarter
ORDER BY year, financial_quarter;
