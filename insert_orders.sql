-- Insert new orders from source table into target table

INSERT INTO dbo.orders_target (
    order_id,
    customer_id,
    order_amount,
    order_date
)
SELECT
    s.order_id,
    s.customer_id,
    s.order_amount,
    s.order_date
FROM dbo.orders_source s
LEFT JOIN dbo.orders_target t
    ON t.order_id = s.order_id
WHERE t.order_id IS NULL;
