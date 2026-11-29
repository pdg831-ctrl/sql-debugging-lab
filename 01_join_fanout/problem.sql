
-- CASE 01: Revenue inflation due to join fan-out
-- Database: sql_debugging_lab
-- Purpose: Reproduce an incorrect revenue calculation.

SELECT
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered'
  AND p.payment_status = 'Completed';

-- Expected incorrect result: 39071
-- Correct revenue: 34574
-- Root cause: Multiple completed payments for order 1002
-- multiply the corresponding order-item rows.
