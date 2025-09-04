-- Create the new database
CREATE DATABASE Airline_Reporting_Carrier;
GO

USE Airline_Reporting_Carrier
GO

-- Create the 'ops' schema
CREATE SCHEMA ops;
GO

-- Create the 'meta' schema
CREATE SCHEMA meta;
GO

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
	DestAirportSeqID INT PRIMARY KEY, 
	DestAirportID INT,
	DestCityMarketID INT,
	Dest CHAR(3),
	DestCityName VARCHAR(20),
	DestState CHAR(2),
	DeestStateFips INT,
	DestStateName VARCHAR(12),
	DestWac INT
)
GO

CREATE TABLE ops.Origin (
	OriginAirportSeqID INT PRIMARY KEY,
	OriginAirportID INT,
	OriginCityMarketID CHAR(5),
	OriginState CHAR(2), 
	OriginStateFips INT,
	OriginStateName VARCHAR(12),
	OriginWac INT
)
GO

CREATE TABLE meta.Departure (
	CRSDepTime TIME PRIMARY KEY,
	DepTimeBlk VARCHAR(10)
)
GO

CREATE TABLE meta.Arrival (
	ArrTime TIME PRIMARY KEY,
	ArrTimeBlk VARCHAR(10)
)
GO

CREATE TABLE meta.ReportingAirline (
	DOTIDReportingAirline INT PRIMARY KEY,
	ReportingAirline CHAR(2) -- Removed underscore
)
GO

-- Create Foreign Keys in Flights
ALTER TABLE ops.Flights
ADD CONSTRAINT FK_Flights_OriginAirportSeqID
	FOREIGN KEY (OriginAirportSeqID)
	REFERENCES ops.Origin(OriginAirportSeqID),

	CONSTRAINT FK_Flights_DestAirportSeqID
	FOREIGN KEY (DestAirportSeqID)
	REFERENCES ops.Destination(DestAirportSeqID),

	CONSTRAINT FK_Flights_DOT_ID_Reporting_Airline
	FOREIGN KEY (DOTIDReportingAirline)
	REFERENCES meta.ReportingAirline(DOTIDReportingAirline),

	CONSTRAINT FK_Flights_ArrTime
	FOREIGN KEY (ArrTime)
	REFERENCES meta.Arrival(ArrTime),

	CONSTRAINT FK_Flights_CRSDepTime
	FOREIGN KEY (CRSDepTime)
	REFERENCES meta.Departure(CRSDepTime);
GO

