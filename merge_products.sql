-- Merge products data from source table into target table

MERGE dbo.products_target AS target
USING dbo.products_source AS source
ON target.product_id = source.product_id

WHEN MATCHED THEN
    UPDATE SET
        target.product_name  = source.product_name,
        target.price         = source.price,
        target.last_updated  = GETDATE()

WHEN NOT MATCHED BY TARGET THEN
    INSERT (
        product_id,
        product_name,
        price,
        created_date
    )
    VALUES (
        source.product_id,
        source.product_name,
        source.price,
        GETDATE()
    );
