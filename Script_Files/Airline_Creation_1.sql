-- Create the new database
CREATE DATABASE Airline_Reporting_Carrier;
GO

USE Airline_Reporting_Carrier;
GO

IF OBJECT_ID('stage.Flights_Staging', 'U') IS NOT NULL
DROP TABLE stage.Flights_Staging;
GO

IF OBJECT_ID('ops.Flights', 'U') IS NOT NULL
DROP TABLE ops.Flights;
GO

IF OBJECT_ID('ops.Origin', 'U') IS NOT NULL
DROP TABLE ops.Origin;
GO

IF OBJECT_ID('ops.Destination', 'U') IS NOT NULL
DROP TABLE ops.Destination;
GO

IF OBJECT_ID('meta.Arrival', 'U') IS NOT NULL
DROP TABLE meta.Arrival;
GO

IF OBJECT_ID('meta.Departure', 'U') IS NOT NULL
DROP TABLE meta.Departure;
GO

IF OBJECT_ID('meta.ReportingAirline', 'U') IS NOT NULL
DROP TABLE meta.ReportingAirline;
GO

IF SCHEMA_ID('meta') IS NOT NULL
DROP SCHEMA meta;
GO

IF SCHEMA_ID('stage') IS NOT NULL
DROP SCHEMA stage;
GO

IF SCHEMA_ID('ops') IS NOT NULL
DROP SCHEMA ops;
GO

-- Create the 'ops' schema
CREATE SCHEMA ops;
GO

-- Create the 'meta' schema
CREATE SCHEMA meta;
GO

-- Create the 'stage' schema
CREATE SCHEMA stage; 
GO

/*
Now, open and utilize the Flat File Import Wizard
1. Make sure that the schema selected is 'stage'.
2. Make sure that the table name is 'Flights_Staging'
3. Make sure that nulls are allowed.
4. Make sure that rich text detection is disabled. 
*/