-- ============================================
-- Query 05: Value vs Volume Cumulative Growth
-- Purpose : Measure how volume and value growth
--           have diverged since January 2024
-- Technique: FIRST_VALUE() window function
-- Insight  : Volume grew 80.56% vs value 55.43%
--            25pp gap widens every single month
-- ============================================

SELECT
    month,
    ROUND(volume_lakh::numeric, 2) AS volume_lakh,
    ROUND(value_crore::numeric, 2) AS value_crore,
    ROUND(
        (
            (volume_lakh - FIRST_VALUE(volume_lakh) OVER (ORDER BY month))
            / FIRST_VALUE(volume_lakh) OVER (ORDER BY month) * 100
        )::numeric
    , 2) AS volume_growth_since_start,
    ROUND(
        (
            (value_crore - FIRST_VALUE(value_crore) OVER (ORDER BY month))
            / FIRST_VALUE(value_crore) OVER (ORDER BY month) * 100
        )::numeric
    , 2) AS value_growth_since_start
FROM upi_monthly
ORDER BY month;
