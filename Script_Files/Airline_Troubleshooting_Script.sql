/* -- Troubleshooting code
DROP TABLE ops.Flights;
DROP TABLE meta.Arrival;

SELECT COUNT(*) AS NullCount
FROM ops.Flights
WHERE ArrTime IS NULL;

SELECT DISTINCT ArrTime
FROM stage.Flights_Staging
WHERE ISNUMERIC(ArrTime) = 0 OR LEN(ArrTime) NOT BETWEEN 1 AND 4;

SELECT DISTINCT ArrTime
FROM stage.Flights_Staging
WHERE ArrTime NOT LIKE '[0-9][0-9][0-9][0-9]'
      AND ArrTime NOT IN ('', ' ', NULL, '2400');


SELECT DISTINCT CRSDepTime
FROM stage.Flights_Staging
WHERE LEN(CAST(CRSDepTime AS VARCHAR)) < 4; -- Returns several 3 digit time values

SELECT DISTINCT ArrTime
FROM stage.Flights_Staging
WHERE LEN(CAST(ArrTime AS VARCHAR)) < 4; -- Also returns several 3 digit time values

SELECT COUNT(*) AS NullCount
FROM stage.Flights_Staging
WHERE CRSDepTime IS NULL; -- Returns zero

SELECT COUNT(*) AS NullCount
FROM stage.Flights_Staging
WHERE ArrTime IS NULL; -- Returns zero

SELECT COUNT(*) AS NullCount
FROM ops.Flights
WHERE CRSDepTime IS NULL; -- Returns zero

SELECT COUNT(*) AS NullCount
FROM ops.Flights
WHERE ArrTime IS NULL; -- Returns 220191

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Flights'
  AND COLUMN_NAME IN ('ArrTime', 'CRSDepTime')
  AND TABLE_SCHEMA = 'ops'; -- Both return data type of Time

SELECT ArrTime, CRSDepTime
FROM ops.Flights;

SELECT COUNT(*) AS NullCount
FROM ops.Flights
WHERE ArrTime IS NULL; -- Returns zero

SELECT COUNT(*) AS NullCount
FROM meta.Arrival
WHERE ArrTime IS NULL; -- Returns nineteen.

*/
