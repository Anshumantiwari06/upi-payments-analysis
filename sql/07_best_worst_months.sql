-- ============================================
-- Query 07: Best and Worst Months Ever
-- Purpose : Find the single highest and lowest
--           volume and ticket size months
-- Technique: UNION ALL + ORDER BY + LIMIT 1
-- Insight  : Highest/lowest are last/first months
--            Perfect inverse relationship visible
-- ============================================

(
    SELECT
        'Highest Volume Month' AS label,
        month,
        ROUND(volume_lakh::numeric, 2) AS value
    FROM upi_monthly
    ORDER BY volume_lakh DESC
    LIMIT 1
)
UNION ALL
(
    SELECT
        'Lowest Volume Month' AS label,
        month,
        ROUND(volume_lakh::numeric, 2) AS value
    FROM upi_monthly
    ORDER BY volume_lakh ASC
    LIMIT 1
)
UNION ALL
(
    SELECT
        'Highest Ticket Size' AS label,
        month,
        ROUND(
            (value_crore * 10000000 / (volume_lakh * 100000))::numeric
        , 2) AS value
    FROM upi_monthly
    ORDER BY (value_crore / volume_lakh) DESC
    LIMIT 1
)
UNION ALL
(
    SELECT
        'Lowest Ticket Size' AS label,
        month,
        ROUND(
            (value_crore * 10000000 / (volume_lakh * 100000))::numeric
        , 2) AS value
    FROM upi_monthly
    ORDER BY (value_crore / volume_lakh) ASC
    LIMIT 1
);
