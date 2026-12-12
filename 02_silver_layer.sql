CREATE OR REFRESH STREAMING TABLE silver_layer
COMMENT "Silver layer: Cleaned and transformed Savana product data"

AS

SELECT

    pageIndex,

    goodsId,

    UPPER(TRIM(goodsName)) AS goodsName,

    salePrice,

    promotePrice,

    salePriceText,

    promotePriceText,

    COALESCE(discountValue, 0) AS discountValue,

    discountValueText,

    -- Calculate discount amount
    salePrice - promotePrice AS discountAmount,

    -- Calculate discount percentage
    ROUND(
        ((salePrice - promotePrice) / salePrice) * 100,
        2
    ) AS calculatedDiscountPercentage,

    -- Identify discount status
    CASE
        WHEN promotePrice < salePrice THEN 'DISCOUNTED'
        ELSE 'NO DISCOUNT'
    END AS discountStatus,

    -- Categorize products
    CASE
        WHEN LOWER(goodsName) LIKE '%tote%' THEN 'TOTE BAG'
        WHEN LOWER(goodsName) LIKE '%shoulder%' THEN 'SHOULDER BAG'
        WHEN LOWER(goodsName) LIKE '%crossbody%' THEN 'CROSSBODY BAG'
        WHEN LOWER(goodsName) LIKE '%wallet%' THEN 'WALLET'
        WHEN LOWER(goodsName) LIKE '%clutch%' THEN 'CLUTCH'
        WHEN LOWER(goodsName) LIKE '%laptop%' THEN 'LAPTOP BAG'
        WHEN LOWER(goodsName) LIKE '%card case%' THEN 'CARD CASE'
        WHEN LOWER(goodsName) LIKE '%top handle%' THEN 'TOP HANDLE BAG'
        WHEN LOWER(goodsName) LIKE '%waist%' THEN 'WAIST BAG'
        ELSE 'OTHER'
    END AS productCategory,

    imageURL

FROM STREAM(workspace.default.bronze_layer)
WITH (SKIPCHANGECOMMITS)

WHERE goodsId IS NOT NULL
  AND goodsName IS NOT NULL
  AND salePrice > 0
  AND promotePrice > 0;

  SELECT * FROM silver_layer





