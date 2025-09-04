-- Make sure that you have run Airline_Creation_1 before proceeding.
-- And that you have imported the data utilizing the flat file wizard. 
USE Airline_Reporting_Carrier;
GO

SELECT * FROM stage.Flights_Staging;
GO

-- Create tables
-- This code is pulled from the first attempt at table creation. 
CREATE TABLE ops.Flights (
	FlightID INT PRIMARY KEY, -- See note about Identity(1,1)
	FlightDate DATE,
	TailNumber VARCHAR(8), -- Removed underscore
	CRSDepTime TIME,  -- hhmm
	FlightNumberReportingAirline INT, -- Removed underscores
	IATACodeReportingAirline CHAR(2), -- Removed underscores
	DepTime TIME,  -- hhmm
	DepDelay INT, -- m
	DepDelayMinutes INT, -- m
	DepDel15 INT,
	DepartureDelayGroups INT,
	TaxiOut INT, -- m
	WheelsOff TIME,  -- hhmm
	WheelsOn TIME,   -- hhmm
	TaxiIn INT, -- m
	CRSArrTime TIME,  -- hhmm
	ArrDelay INT, -- m
	ArrDelayMinutes INT, -- m
	ArrDel15 INT,
	ArrivalDelayGroups INT,
	Cancelled TINYINT,
	Diverted TINYINT,
	CRSElapsedTime INT, --m
	ActualElapsedTime INT, -- m
	AirTime INT, -- m
	Distance INT,
	DistanceGroup INT,
	OriginAirportSeqID INT,
	DestAirportSeqID INT,
	DOTIDReportingAirline INT, -- Removed underscores
	ArrTime TIME  -- hhmm
);
GO

CREATE TABLE ops.Destination (
    DestinationID INT IDENTITY(1,1) PRIMARY KEY, -- Emergency surrogate key
    DestAirportSeqID INT,
    DestAirportID INT,
    DestCityMarketID INT,
    Dest CHAR(3),
    DestCityName VARCHAR(20),
    DestState CHAR(2),
    DestStateFips INT,
    DestStateName VARCHAR(12),
    DestWac INT
);
GO

CREATE TABLE ops.Origin (
	OriginID INT IDENTITY(1,1) PRIMARY KEY,
	OriginAirportSeqID INT,
	OriginAirportID INT,
	OriginCityMarketID CHAR(5),
	OriginState CHAR(2), 
	OriginStateFips INT,
	OriginStateName VARCHAR(12),
	OriginWac INT
);
GO

CREATE TABLE meta.Departure (
	DepartureID INT IDENTITY(1,1) PRIMARY KEY,
	CRSDepTime TIME, -- hhmm
	DepTimeBlk VARCHAR(10)
);
GO

CREATE TABLE meta.Arrival (
	ArrivalID INT IDENTITY(1,1) PRIMARY KEY,
	ArrTime TIME, -- hhmm
	ArrTimeBlk VARCHAR(10)
);
GO

CREATE TABLE meta.ReportingAirline (
	ReportingAirlineID INT IDENTITY(1,1) PRIMARY KEY,
	DOTIDReportingAirline INT,
	ReportingAirline CHAR(2) -- Removed underscore
);
GO

-- Modify and cast in the datatypes of each column.
INSERT INTO ops.Flights (
    FlightID,
    FlightDate,
    TailNumber,
    CRSDepTime,
    FlightNumberReportingAirline,
    IATACodeReportingAirline,
    DepTime,
    DepDelay,
    DepDelayMinutes,
    DepDel15,
    DepartureDelayGroups,
    TaxiOut,
    WheelsOff,
    WheelsOn,
    TaxiIn,
    CRSArrTime,
    ArrDelay,
    ArrDelayMinutes,
    ArrDel15,
    ArrivalDelayGroups,
    Cancelled,
    Diverted,
    CRSElapsedTime,
    ActualElapsedTime,
    AirTime,
    Distance,
    DistanceGroup,
    OriginAirportSeqID,
    DestAirportSeqID,
    DOTIDReportingAirline,
    ArrTime
)
SELECT DISTINCT
    TRY_CAST(FlightID AS INT),
    TRY_CAST(FlightDate AS DATE),
    TRY_CAST(TailNumber AS VARCHAR(8)),
    TRY_CAST(STUFF(RIGHT('0000' + CAST(CRSDepTime AS VARCHAR(4)), 4), 3, 0, ':') AS TIME) AS CRSDepTime,
    TRY_CAST(FlightNumberReportingAirline AS INT),
    TRY_CAST(IATACodeReportingAirline AS CHAR(2)),
    TRY_CAST(STUFF(RIGHT('0000' + CAST(DepTime AS VARCHAR(4)), 4), 3, 0, ':') AS TIME) AS DepTime,
    TRY_CAST(DepDelay AS INT),
    TRY_CAST(DepDelayMinutes AS INT),
    TRY_CAST(DepDel15 AS INT),
    TRY_CAST(DepartureDelayGroups AS INT),
    TRY_CAST(TaxiOut AS INT),
    TRY_CAST(STUFF(RIGHT('0000' + CAST(WheelsOff AS VARCHAR(4)), 4), 3, 0, ':') AS TIME) AS WheelsOff,
    TRY_CAST(STUFF(RIGHT('0000' + CAST(WheelsOn AS VARCHAR(4)), 4), 3, 0, ':') AS TIME) AS WheelsOn,
    TRY_CAST(TaxiIn AS INT),
    TRY_CAST(STUFF(RIGHT('0000' + CAST(CRSArrTime AS VARCHAR(4)), 4), 3, 0, ':') AS TIME) AS CRSArrTime,
    TRY_CAST(ArrDelay AS INT),
    TRY_CAST(ArrDelayMinutes AS INT),
    TRY_CAST(ArrDel15 AS INT),
    TRY_CAST(ArrivalDelayGroups AS INT),
    TRY_CAST(Cancelled AS TINYINT),
    TRY_CAST(Diverted AS TINYINT),
    TRY_CAST(CRSElapsedTime AS INT),
    TRY_CAST(ActualElapsedTime AS INT),
    TRY_CAST(AirTime AS INT),
    TRY_CAST(Distance AS INT),
    TRY_CAST(DistanceGroup AS INT),
    TRY_CAST(OriginAirportSeqID AS INT),
    TRY_CAST(DestAirportSeqID AS INT),
    TRY_CAST(DOTIDReportingAirline AS INT),
    TRY_CAST(
    STUFF(
        FORMAT(
            TRY_CAST(
                CASE
                    WHEN LTRIM(RTRIM(ArrTime)) = '2400' THEN '0'
                    ELSE LTRIM(RTRIM(ArrTime))
                END
            AS INT),
        '0000'),
    3, 0, ':')
AS TIME) AS ArrTime
FROM stage.Flights_Staging
WHERE FlightID IS NOT NULL;
GO

INSERT INTO ops.Destination (
    DestAirportSeqID,
    DestAirportID,
    DestCityMarketID,
    Dest,
    DestCityName,
    DestState,
    DestStateFips,
    DestStateName,
    DestWac
)
SELECT DISTINCT
    TRY_CAST(DestAirportSeqID AS INT),
    TRY_CAST(DestAirportID AS INT),
    TRY_CAST(DestCityMarketID AS INT),
    TRY_CAST(Dest AS CHAR(3)),
    TRY_CAST(DestCityName AS VARCHAR(20)),
    TRY_CAST(DestState AS CHAR(2)),
    TRY_CAST(DestStateFips AS INT),
    TRY_CAST(DestStateName AS VARCHAR(12)),
    TRY_CAST(DestWac AS INT)
FROM stage.Flights_Staging
WHERE DestAirportSeqID IS NOT NULL;
GO

INSERT INTO ops.Origin (
    OriginAirportSeqID,
    OriginAirportID,
    OriginCityMarketID,
    OriginState,
    OriginStateFips,
    OriginStateName,
    OriginWac
)
SELECT DISTINCT
    TRY_CAST(OriginAirportSeqID AS INT),
    TRY_CAST(OriginAirportID AS INT),
    TRY_CAST(OriginCityMarketID AS CHAR(5)),
    TRY_CAST(OriginState AS CHAR(2)),
    TRY_CAST(OriginStateFips AS INT),
    TRY_CAST(OriginStateName AS VARCHAR(12)),
    TRY_CAST(OriginWac AS INT)
FROM stage.Flights_Staging
WHERE OriginAirportSeqID IS NOT NULL;
GO

INSERT INTO meta.Departure (
    CRSDepTime,
    DepTimeBlk
)
SELECT DISTINCT
    TRY_CAST(STUFF(RIGHT('0000' + CAST(CRSDepTime AS VARCHAR(4)), 4), 3, 0, ':') AS TIME) AS CRSDepTime,
    TRY_CAST(DepTimeBlk AS VARCHAR(10))
FROM stage.Flights_Staging
WHERE CRSDepTime IS NOT NULL;
GO

INSERT INTO meta.Arrival (
    ArrTime,
    ArrTimeBlk
)
SELECT DISTINCT
    TRY_CAST(
    STUFF(
        FORMAT(
            TRY_CAST(
                CASE
                    WHEN LTRIM(RTRIM(ArrTime)) = '2400' THEN '0'
                    ELSE LTRIM(RTRIM(ArrTime))
                END
            AS INT),
        '0000'),
    3, 0, ':')
AS TIME) AS ArrTime,
    TRY_CAST(ArrTimeBlk AS VARCHAR(10))
FROM stage.Flights_Staging
WHERE ArrTime IS NOT NULL;
GO

INSERT INTO meta.ReportingAirline (
    DOTIDReportingAirline,
    ReportingAirline
)
SELECT DISTINCT
    TRY_CAST(DOTIDReportingAirline AS INT),
    TRY_CAST(IATACodeReportingAirline AS CHAR(2))
FROM stage.Flights_Staging
WHERE DOTIDReportingAirline IS NOT NULL;
GO

-- Add in the surrogate keys to the main ops.Flights table, linking them together utilizing the original (sorta) natural key. 
ALTER TABLE ops.Flights
ADD DestinationID INT;
GO

-- Utilize a vanilla JOIN to link the columns together
UPDATE f
SET f.DestinationID = d.DestinationID
FROM ops.Flights f
JOIN ops.Destination d
  ON f.DestAirportSeqID = d.DestAirportSeqID;
GO

  -- Add OriginID
ALTER TABLE ops.Flights
ADD OriginID INT;
GO

UPDATE f
SET f.OriginID = o.OriginID
FROM ops.Flights f
JOIN ops.Origin o
  ON f.OriginAirportSeqID = o.OriginAirportSeqID;
GO

-- Add DepartureID
ALTER TABLE ops.Flights
ADD DepartureID INT;
GO

UPDATE f
SET f.DepartureID = d.DepartureID
FROM ops.Flights f
JOIN meta.Departure d
  ON f.CRSDepTime = d.CRSDepTime;
GO

-- Add ReportingAirlineID
ALTER TABLE ops.Flights
ADD ReportingAirlineID INT;
GO

UPDATE f
SET f.ReportingAirlineID = r.ReportingAirlineID
FROM ops.Flights f
JOIN meta.ReportingAirline r
  ON f.DOTIDReportingAirline = r.DOTIDReportingAirline;
GO

-- Add ArrivalID
ALTER TABLE ops.Flights
ADD ArrivalID INT;
GO

UPDATE f
SET f.ArrivalID = a.ArrivalID
FROM ops.Flights f
JOIN meta.Arrival a
  ON f.ArrTime = a.ArrTime;
GO

-- Add foreign keys. 

-- Add ArrivalID
ALTER TABLE ops.Flights
ADD CONSTRAINT FK_Flights_Arrival
FOREIGN KEY (ArrivalID)
REFERENCES meta.Arrival (ArrivalID);
GO

-- Add ReportingAirlineID
ALTER TABLE ops.Flights
ADD CONSTRAINT FK_Flights_ReportingAirline
FOREIGN KEY (ReportingAirlineID)
REFERENCES meta.ReportingAirline (ReportingAirlineID);
GO

-- Add DepartureID
ALTER TABLE ops.Flights
ADD CONSTRAINT FK_Flights_Departure
FOREIGN KEY (DepartureID)
REFERENCES meta.Departure (DepartureID);
GO

-- Add OriginID
ALTER TABLE ops.Flights
ADD CONSTRAINT FK_Flights_Origin
FOREIGN KEY (OriginID)
REFERENCES ops.Origin (OriginID);
GO

-- Add DestinationID
ALTER TABLE ops.Flights
ADD CONSTRAINT FK_Flights_Destination
FOREIGN KEY (DestinationID)
REFERENCES ops.Destination (DestinationID);
GO

