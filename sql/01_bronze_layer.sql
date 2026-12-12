CREATE OR REFRESH STREAMING TABLE workspace.default.bronze_layer
COMMENT "Bronze layer: Raw data records from source table"
AS
SELECT 
  *,
  current_timestamp() AS ingestion_timestamp
FROM STREAM(workspace.default.savana_products_all_pages2);
