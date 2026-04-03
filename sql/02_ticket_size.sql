-- ============================================
-- Query 02: Average Ticket Size per Transaction
-- Purpose : Calculate average rupee value per UPI
--           transaction each month
-- Technique: Unit conversion (crore to rupees,
--            lakh to transaction count)
-- Insight  : Ticket size fell 14% from Rs 1516 to
--            Rs 1305 — UPI shifted to micro-payments
-- ============================================

SELECT
    month,
    ROUND(volume_lakh::numeric, 2) AS volume_lakh,
    ROUND(value_crore::numeric, 2) AS value_crore,
    ROUND(
        (value_crore * 10000000 / (volume_lakh * 100000))::numeric
    , 2) AS avg_ticket_size_rs
FROM upi_monthly
ORDER BY month;
