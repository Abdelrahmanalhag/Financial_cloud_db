CREATE VIEW vw_DimProduct AS
SELECT 
    p.ProductID
    , p.[Name] AS Product
    , ps.[Name] AS Subcategory
	, pc.[Name] As Category
FROM Production.Product p
LEFT JOIN Production.ProductSubcategory ps ON ps.ProductSubcategoryID = p.ProductSubcategoryID
LEFT JOIN Production.ProductCategory pc ON pc.ProductCategoryID = ps.ProductCategoryID