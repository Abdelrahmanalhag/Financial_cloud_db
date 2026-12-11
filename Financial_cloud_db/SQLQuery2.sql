CREATE VIEW vw_DimTerritories AS
SELECT 
    TerritoryID
    , [Name] AS Territory
    , CountryRegionCode
    , [Group]
FROM Sales.SalesTerritory