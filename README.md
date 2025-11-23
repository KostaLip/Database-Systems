Parking System Database 
A comprehensive relational database system for managing parking infrastructure across multiple cities. This project demonstrates advanced SQL Server development including complex schema design, stored procedures, triggers, and user-defined functions.


-- Project Overview
This database system models a complete parking management infrastructure with support for:

Multiple cities with parking zones
Various types of parking facilities (street parking, garages, temporary parking)
Different payment methods and parking spot types
Parking regulations and enforcement
Multi-city parking service coordination

-- Technologies Used

Microsoft SQL Server - Database management system
T-SQL - Stored procedures, triggers, functions, and complex queries
Entity-Relationship Modeling - Database design and normalization

-- Database Architecture
Core Entities
Zona (Parking Zone)

Zone identification and naming
Pricing structure (hourly rate, daily ticket price)
SMS payment integration
Auto-incrementing sequence for zone IDs

Grad (City)

City information and districts
Parking service department details
Contact information and email
Auto-incrementing sequence for city IDs

Parkiraliste (Parking Lot)

Capacity management
Daily ticket permissions
Regulation date tracking
Links to parking regulations

Parking_mesto (Parking Spot)

Individual spot tracking
Type classification (standard, disabled, reserved, etc.)
Association with parking lots

Ulica (Street)

Street-level parking locations
Multi-key relationship (street, city, zone)
Links parking lots to specific streets

Garaza (Garage)

Multi-level parking structures
Hourly pricing
Number of floors
Inherits from Parkiraliste entity

Privremeno_parkiraliste (Temporary Parking)

Event-based temporary parking
Date range validity (from-to)
Links to base parking lot entity

Supporting Entities

Propis (Regulation) - Parking rules and enforcement policies
Tip_naplate (Payment Type) - Payment methods (SMS, parking meter, barrier, etc.)
Tip_parking_mesta (Spot Type) - Spot classifications (standard, disabled, police, taxi, etc.)

Relationship Tables

pripada - Many-to-many relationship between zones and cities
putem - Many-to-many relationship between payment types and parking lots

-- Advanced SQL Features
Stored Procedures
1. PrintGradoviIZone
Displays all parking zones in a specified city with detailed statistics:

Lists all zones with pricing information
Calculates average prices per city
Provides comprehensive zone overview
Includes error handling for non-existent cities

2. PrintPropisTip
Shows regulations and payment types for a specific parking lot:

Displays parking lot capacity and daily ticket status
Lists all available payment methods
Shows applicable regulations and dates
Handles missing data gracefully

Triggers
1. CheckCenaPoSatu (Price Validation)
INSTEAD OF trigger on Garaza table:

Validates garage hourly rate against zone pricing
Ensures garage prices don't exceed zone rates
Works on both INSERT and UPDATE operations
Provides detailed error messages

2. CheckSMS (Payment Type Validation)
INSTEAD OF trigger on putem table:

Validates SMS payment type assignments
Checks if zone has SMS number configured
Prevents invalid payment method configurations
Ensures data integrity across related tables

User-Defined Functions
1. GetParkingMjestoByZonaGrad (Scalar Function)
Returns count of specific parking spot types in a zone within a city:

Multi-table JOIN operation
Aggregates parking spot data
Filters by type, zone, and city

2. GetPrivremenaParkiralistaByGradDatum (Table-Valued Function)
Returns all active temporary parking lots in a city for a specific date:

Returns complete result set as table
Date range validation (BETWEEN clause)
Useful for event management

-- Complex Queries
Average Daily Ticket Price by City
Parking Spots by Type for SMS Payment
Cities with Average Number of Streets

--Key Features
Database Design

Normalization: 3NF compliance with proper entity relationships
Inheritance: ISA relationship (Garaza and Privremeno_parkiraliste inherit from Parkiraliste)
Sequences: Auto-incrementing IDs for zones and cities
Constraints: CHECK constraints for data validation
Multi-column Keys: Complex primary keys where appropriate

Data Integrity

Foreign Key Constraints: Enforced referential integrity
Triggers: Business logic validation on data modification
Check Constraints: Price validation (must be > 0), date validation
Unique Constraints: Parking service IDs are unique per city

Business Logic

Cursor Implementation: Iterative data processing in stored procedures
Conditional Logic: IF-ELSE statements with error handling
Data Aggregation: Complex GROUP BY and HAVING clauses
Subqueries: Nested queries for advanced filtering

-- Getting Started
Prerequisites

Microsoft SQL Server 2016 or later
SQL Server Management Studio (SSMS)

Installation

Create the schema

Insert sample data

Create stored procedures

Create triggers

Create functions

Test with queries

-- Key Learning Points

Advanced T-SQL: Mastered stored procedures, triggers, and functions
Database Design: Implemented normalized schema with inheritance patterns
Cursors: Used for iterative row processing in stored procedures
Data Validation: Implemented business logic through triggers
Complex Queries: Multi-table JOINs, subqueries, and aggregations
Sequences: Auto-incrementing ID generation
Error Handling: Conditional logic and validation in procedures

-- Use Cases
This database system supports:

City Parking Management - Track all parking infrastructure across cities
Dynamic Pricing - Zone-based pricing with daily and hourly rates
Payment Integration - Multiple payment method support
Temporary Events - Handle event-based temporary parking
Garage Management - Multi-level parking structure tracking
Regulation Compliance - Link parking lots to specific regulations
Service Coordination - Manage parking services across districts

-- Sample Data
The database includes sample data for:

10 cities across Serbia (Belgrade, Novi Sad, Užice, etc.)
10 parking zones (Blue, Yellow, Red, Green, Premium, VIP, etc.)
40 parking lots with various capacities
10 parking spot types (standard, disabled, police, taxi, etc.)
10 payment methods (SMS, parking meter, barrier, kiosk, etc.)
10 regulations with detailed parking rules
25 temporary parking lots with date ranges
15 garages with multi-level structures
