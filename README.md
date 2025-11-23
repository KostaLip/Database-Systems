# Parking System Database

A comprehensive relational database system for managing parking infrastructure across multiple cities. This project demonstrates advanced SQL Server development including complex schema design, stored procedures, triggers, and user-defined functions.

## Project Overview

This database system models a complete parking management infrastructure with support for:
- Multiple cities with parking zones
- Various types of parking facilities (street parking, garages, temporary parking)
- Different payment methods and parking spot types
- Parking regulations and enforcement
- Multi-city parking service coordination

## Technologies Used

- **Microsoft SQL Server** - Database management system
- **T-SQL** - Stored procedures, triggers, functions, and complex queries
- **Entity-Relationship Modeling** - Database design and normalization

## Database Architecture

### Core Entities

#### **Zona (Parking Zone)**
- Zone identification and naming
- Pricing structure (hourly rate, daily ticket price)
- SMS payment integration
- Auto-incrementing sequence for zone IDs

#### **Grad (City)**
- City information and districts
- Parking service department details
- Contact information and email
- Auto-incrementing sequence for city IDs

#### **Parkiraliste (Parking Lot)**
- Capacity management
- Daily ticket permissions
- Regulation date tracking
- Links to parking regulations

#### **Parking_mesto (Parking Spot)**
- Individual spot tracking
- Type classification (standard, disabled, reserved, etc.)
- Association with parking lots

#### **Ulica (Street)**
- Street-level parking locations
- Multi-key relationship (street, city, zone)
- Links parking lots to specific streets

#### **Garaza (Garage)**
- Multi-level parking structures
- Hourly pricing
- Number of floors
- Inherits from Parkiraliste entity

#### **Privremeno_parkiraliste (Temporary Parking)**
- Event-based temporary parking
- Date range validity (from-to)
- Links to base parking lot entity

### Supporting Entities

- **Propis (Regulation)** - Parking rules and enforcement policies
- **Tip_naplate (Payment Type)** - Payment methods (SMS, parking meter, barrier, etc.)
- **Tip_parking_mesta (Spot Type)** - Spot classifications (standard, disabled, police, taxi, etc.)

### Relationship Tables

- **pripada** - Many-to-many relationship between zones and cities
- **putem** - Many-to-many relationship between payment types and parking lots

## Advanced SQL Features

### Stored Procedures

#### 1. **PrintGradoviIZone**
Displays all parking zones in a specified city with detailed statistics:
```sql
EXEC Parkiraliste.PrintGradoviIZone 'Uzice'
```
- Lists all zones with pricing information
- Calculates average prices per city
- Provides comprehensive zone overview
- Includes error handling for non-existent cities

#### 2. **PrintPropisTip**
Shows regulations and payment types for a specific parking lot:
```sql
EXEC Parkiraliste.PrintPropisTip 9
```
- Displays parking lot capacity and daily ticket status
- Lists all available payment methods
- Shows applicable regulations and dates
- Handles missing data gracefully

### Triggers

#### 1. **CheckCenaPoSatu** (Price Validation)
INSTEAD OF trigger on Garaza table:
- Validates garage hourly rate against zone pricing
- Ensures garage prices don't exceed zone rates
- Works on both INSERT and UPDATE operations
- Provides detailed error messages

```sql
-- Prevents invalid pricing
UPDATE Parkiraliste.Garaza SET Cena_po_satu = 1500 WHERE ID_garaze = 26
-- Output: "Garage hourly rate must be less than or equal to zone rate"
```

#### 2. **CheckSMS** (Payment Type Validation)
INSTEAD OF trigger on putem table:
- Validates SMS payment type assignments
- Checks if zone has SMS number configured
- Prevents invalid payment method configurations
- Ensures data integrity across related tables

### User-Defined Functions

#### 1. **GetParkingMjestoByZonaGrad** (Scalar Function)
Returns count of specific parking spot types in a zone within a city:
```sql
SELECT Parkiraliste.GetParkingMjestoByZonaGrad('Standardno parking mjesto', 'Plava zona', 'Beograd')
```
- Multi-table JOIN operation
- Aggregates parking spot data
- Filters by type, zone, and city

#### 2. **GetPrivremenaParkiralistaByGradDatum** (Table-Valued Function)
Returns all active temporary parking lots in a city for a specific date:
```sql
SELECT * FROM Parkiraliste.GetPrivremenaParkiralistaByGradDatum('Beograd', '2024-06-02')
```
- Returns complete result set as table
- Date range validation (BETWEEN clause)
- Useful for event management

## Complex Queries

### Average Daily Ticket Price by City
```sql
SELECT g.Naziv_grada AS 'Grad', AVG(z.Cena_dnevne_karte) AS 'Prosjecna cijena dnevne karte'
FROM Parkiraliste.Grad g
LEFT JOIN Parkiraliste.pripada p ON p.ID_grada = g.ID_grada
LEFT JOIN Parkiraliste.Zona z ON z.ID_zone = p.ID_zone
GROUP BY g.Naziv_grada
ORDER BY AVG(z.Cena_dnevne_karte) DESC;
```

### Parking Spots by Type for SMS Payment
```sql
SELECT t.Naziv_tipa_parking_mesta, COUNT(pm.ID_parking_mesta) AS 'Broj mjesta'
FROM Parkiraliste.Tip_parking_mesta t 
JOIN Parkiraliste.Parking_mesto pm ON t.ID_tipa_parking_mesta = pm.ID_tipa_parking_mesta
JOIN Parkiraliste.Parkiraliste p ON pm.ID_parkiralista = p.ID_parkiralista
JOIN Parkiraliste.putem pu ON p.ID_parkiralista = pu.ID_parkiralista
JOIN Parkiraliste.Tip_naplate tn ON pu.ID_tipa_naplate = tn.ID_tipa_naplate
WHERE tn.Naziv_tipa_naplate = 'SMS'
GROUP BY t.Naziv_tipa_parking_mesta
ORDER BY t.Naziv_tipa_parking_mesta DESC;
```

### Cities with Average Number of Streets
```sql
SELECT g.Naziv_grada as 'Grad', COUNT(u.ID_ulice) AS 'Broj ulica'
FROM Parkiraliste.Grad g
JOIN Parkiraliste.Ulica u ON g.ID_grada = u.ID_grada
GROUP BY g.Naziv_grada
HAVING COUNT(u.ID_ulice) = (
    SELECT AVG(Broj_ulica)
    FROM (
        SELECT COUNT(u2.ID_ulice) AS Broj_ulica
        FROM Parkiraliste.Ulica u2
        GROUP BY u2.ID_grada
    ) AS AvgBrojUlica
);
```

## Key Features

### Database Design
- **Normalization:** 3NF compliance with proper entity relationships
- **Inheritance:** ISA relationship (Garaza and Privremeno_parkiraliste inherit from Parkiraliste)
- **Sequences:** Auto-incrementing IDs for zones and cities
- **Constraints:** CHECK constraints for data validation
- **Multi-column Keys:** Complex primary keys where appropriate

### Data Integrity
- **Foreign Key Constraints:** Enforced referential integrity
- **Triggers:** Business logic validation on data modification
- **Check Constraints:** Price validation (must be > 0), date validation
- **Unique Constraints:** Parking service IDs are unique per city

### Business Logic
- **Cursor Implementation:** Iterative data processing in stored procedures
- **Conditional Logic:** IF-ELSE statements with error handling
- **Data Aggregation:** Complex GROUP BY and HAVING clauses
- **Subqueries:** Nested queries for advanced filtering

## Getting Started

### Prerequisites
- Microsoft SQL Server 2016 or later
- SQL Server Management Studio (SSMS)

### Installation

1. **Create the schema**

2. **Insert sample data**

3. **Create stored procedures**

4. **Create triggers**

5. **Create functions**

6. **Test with queries**

## Key Learning Points

- **Advanced T-SQL:** Mastered stored procedures, triggers, and functions
- **Database Design:** Implemented normalized schema with inheritance patterns
- **Cursors:** Used for iterative row processing in stored procedures
- **Data Validation:** Implemented business logic through triggers
- **Complex Queries:** Multi-table JOINs, subqueries, and aggregations
- **Sequences:** Auto-incrementing ID generation
- **Error Handling:** Conditional logic and validation in procedures

## Use Cases

This database system supports:
- **City Parking Management** - Track all parking infrastructure across cities
- **Dynamic Pricing** - Zone-based pricing with daily and hourly rates
- **Payment Integration** - Multiple payment method support
- **Temporary Events** - Handle event-based temporary parking
- **Garage Management** - Multi-level parking structure tracking
- **Regulation Compliance** - Link parking lots to specific regulations
- **Service Coordination** - Manage parking services across districts

## Sample Data

The database includes sample data for:
- **10 cities** across Serbia (Belgrade, Novi Sad, Užice, etc.)
- **10 parking zones** (Blue, Yellow, Red, Green, Premium, VIP, etc.)
- **40 parking lots** with various capacities
- **10 parking spot types** (standard, disabled, police, taxi, etc.)
- **10 payment methods** (SMS, parking meter, barrier, kiosk, etc.)
- **10 regulations** with detailed parking rules
- **25 temporary parking lots** with date ranges
- **15 garages** with multi-level structures
