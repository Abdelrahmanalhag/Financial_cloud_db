CREATE VIEW vw_DimShipMethods AS
SELECT 
    ShipMethodID
    , [Name] AS ShipMethod
FROM Purchasing.ShipMethod