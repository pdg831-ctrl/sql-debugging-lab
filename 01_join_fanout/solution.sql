-- CASE 01: JOIN FAN-OUT SOLUTIONS
-- Objective: Calculate delivered-order revenue without duplicating item rows.

-- SOLUTION A: Use EXISTS when checking whether a completed payment exists.
SELECT
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
  AND EXISTS (
      SELECT 1
      FROM payments p
      WHERE p.order_id = o.order_id
        AND p.payment_status = 'Completed'
  );

-- Expected result: 34574


-- SOLUTION B: Aggregate each one-to-many table before joining.
-- This keeps each CTE to one row per order.

WITH order_revenue AS (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS item_revenue
    FROM order_items
    GROUP BY order_id
),
completed_payments AS (
    SELECT
        order_id,
        SUM(amount) AS payment_total,
        COUNT(*) AS payment_count
    FROM payments
    WHERE payment_status = 'Completed'
    GROUP BY order_id
)
SELECT
    SUM(r.item_revenue) AS total_revenue
FROM orders o
JOIN order_revenue r
    ON o.order_id = r.order_id
JOIN completed_payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered';

-- Expected result: 34574
