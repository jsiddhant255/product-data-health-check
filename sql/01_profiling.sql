-- Part-1: completeness
-- Q: How much is filled in?
SELECT 
    COUNT(*)                                                            AS total_products,
    COUNT(NULLIF(TRIM(brands),''))                                      AS brands_filled,
    ROUND(100.0*COUNT(NULLIF(TRIM(brands),''))/COUNT(*),1)              AS brands_pct_filled,
    COUNT(NULLIF(TRIM(product_name_en),''))                             AS product_name_filled,
    ROUND(100.0*COUNT(NULLIF(TRIM(product_name_en),''))/COUNT(*),1)     AS product_name_pct_filled,
    COUNT(NULLIF(TRIM(quantity),''))                                    AS quantity_filled,
    ROUND(100.0*COUNT(NULLIF(TRIM(quantity),''))/COUNT(*),1)            AS quantity_pct_filled,
    COUNT(NULLIF(TRIM(serving_size),''))                                AS serving_size_filled,
    ROUND(100.0*COUNT(NULLIF(TRIM(serving_size),''))/COUNT(*),1)        AS serving_size_pct_filled,
    COUNT(NULLIF(TRIM(categories),''))                                  AS categories_filled,
    ROUND(100.0*COUNT(NULLIF(TRIM(categories),''))/count(*),1)          AS categories_pct_filled,
    COUNT(NULLIF(TRIM(ingredients_text_en),''))                         AS ingredients_text_filled,
    ROUND(100.0*COUNT(NULLIF(TRIM(ingredients_text_en),''))/COUNT(*),1) AS ingredients_text_pct_filled
FROM workspace.product_data_health.off_india_snacks_raw;
