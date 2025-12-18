-- Insert new customers from source table into target table

INSERT INTO dbo.customers_target (
    customer_id,
    customer_name,
    email,
    created_date
)
SELECT
    s.customer_id,
    s.customer_name,
    s.email,
    s.created_date
FROM dbo.customers_source s
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.customers_target t
    WHERE t.customer_id = s.customer_id
);
