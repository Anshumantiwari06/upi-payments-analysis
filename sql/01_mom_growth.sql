-- ============================================
-- Query 01: Month over Month Growth Rate
-- Purpose : Calculate how much UPI volume changed
--           each month compared to the previous month
-- Technique: LAG() window function
-- Insight  : April and November are peak growth months
--            March and December consistently dip
-- ============================================

SELECT
    month,
    ROUND(volume_lakh::numeric, 2) AS volume_lakh,
    ROUND(
        (
            (volume_lakh - LAG(volume_lakh) OVER (ORDER BY month))
            / LAG(volume_lakh) OVER (ORDER BY month) * 100
        )::numeric
    , 2) AS mom_growth_pct
FROM upi_monthly
ORDER BY month;
