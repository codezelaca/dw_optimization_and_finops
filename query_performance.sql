-- Aggregation query by region 
SELECT      
region,      
SUM(amount) as total_sales,     
COUNT(*) as transaction_count,     
AVG(amount) as avg_transaction_value 
FROM sales 
GROUP BY region 
ORDER BY total_sales 
DESC;


-- Aggregation query by product
SELECT
    -- Query Identification
    query_id,

    -- Short Preview of Query Text (First 60 Characters)
    LEFT(query_text, 60) AS query_preview,

    -- Warehouse Information
    warehouse_name,
    warehouse_size,

    -- Execution Status
    execution_status,

    -- Execution Time (Converted to Seconds)
    total_elapsed_time / 1000 AS execution_seconds,

    -- Data Scan Information
    bytes_scanned,
    ROUND(bytes_scanned / 1024 / 1024, 2) AS mb_scanned,

    -- Output Volume
    rows_produced

FROM TABLE(INFORMATION_SCHEMA.QUERY_HISTORY())

WHERE
    -- Only queries that contain SUM(amount)
    query_text LIKE '%SUM(amount)%'

    -- Exclude this monitoring query itself
    AND query_text NOT LIKE '%QUERY_HISTORY%'

    -- Only successful executions
    AND execution_status = 'SUCCESS'

ORDER BY start_time DESC

LIMIT 3;

