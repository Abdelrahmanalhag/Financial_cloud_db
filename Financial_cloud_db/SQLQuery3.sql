CREATE VIEW vw_DimStatuses AS
SELECT 1 AS StatusID, 'In Process' AS [Status] UNION ALL
SELECT 2 AS StatusID, 'Approved' AS [Status] UNION ALL
SELECT 3 AS StatusID, 'Backordered' AS [Status] UNION ALL
SELECT 4 AS StatusID, 'Rejected' AS [Status] UNION ALL
SELECT 5 AS StatusID, 'Shipped' AS [Status] UNION ALL
SELECT 6 AS StatusID, 'Cancelled' AS [Status]