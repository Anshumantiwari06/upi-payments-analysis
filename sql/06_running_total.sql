-- ============================================
-- Query 06: Cumulative Running Total
-- Purpose : Track total UPI transactions processed
--           since January 2024 month by month
-- Technique: SUM() OVER window function
-- Insight  : 43.4 billion total transactions
--            Each 10B milestone reached faster
-- ============================================

SELECT
    month,
    ROUND(volume_lakh::numeric, 2) AS volume_lakh,
    ROUND(
        SUM(volume_lakh::numeric) OVER (ORDER BY month)
    , 2) AS cumulative_volume_lakh
FROM upi_monthly
ORDER BY month;
