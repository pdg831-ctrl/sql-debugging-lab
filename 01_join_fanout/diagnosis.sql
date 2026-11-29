
-- CASE 01: JOIN FAN-OUT DIAGNOSIS
-- Objective: Identify why revenue is being overstated.

-- ------------------------------------------------
-- QUERY 1: Inspect the joined records for order 1002
-- ------------------------------------------------

SELECT
    o.order_id,
    oi.order_item_id,
    oi.product_id,
    oi.quantity,
    oi.unit_price,
    p.payment_id,
    p.amount AS payment_amount
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.order_id = 1002
  AND p.payment_status = 'Completed'
ORDER BY oi.order_item_id, p.payment_id;


-- ------------------------------------------------
-- QUERY 2: Identify orders with multiple payments
-- ------------------------------------------------

SELECT
    o.order_id,
    COUNT(DISTINCT oi.order_item_id) AS item_lines,
    COUNT(DISTINCT p.payment_id) AS payment_count,
    SUM(oi.quantity * oi.unit_price) AS inflated_revenue,
    SUM(DISTINCT oi.quantity * oi.unit_price)
        AS distinct_line_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered'
  AND p.payment_status = 'Completed'
GROUP BY o.order_id
HAVING COUNT(DISTINCT p.payment_id) > 1
ORDER BY o.order_id;


-- ------------------------------------------------
-- ROOT CAUSE
-- ------------------------------------------------
-- Order 1002 contains:
-- 2 order-item records
-- 2 completed payment records
--
-- The join creates 4 rows instead of 2.
-- Each order-item revenue is counted twice.
--
-- Important:
-- SUM(DISTINCT ...) is shown only as a diagnostic.
-- It is NOT a generally safe solution because two
-- legitimate item lines can have equal values.
