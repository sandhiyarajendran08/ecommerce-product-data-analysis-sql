CREATE OR REFRESH MATERIALIZED VIEW gold_layer
COMMENT "Gold layer: Business-level product and discount analysis"

AS

SELECT

    productCategory,

    discountStatus,

    COUNT(DISTINCT goodsId) AS totalProducts,

    ROUND(AVG(salePrice), 2) AS averageSalePrice,

    ROUND(AVG(promotePrice), 2) AS averagePromotePrice,

    ROUND(AVG(discountAmount), 2) AS averageDiscountAmount,

    ROUND(AVG(calculatedDiscountPercentage), 2)
        AS averageDiscountPercentage,

    MIN(salePrice) AS minimumSalePrice,

    MAX(salePrice) AS maximumSalePrice,

    SUM(discountValue) AS totalDiscountValue

FROM workspace.default.silver_layer

GROUP BY
    productCategory,
    discountStatus;

select * from gold_layer
