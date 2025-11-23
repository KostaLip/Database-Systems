if OBJECT_ID('Parkiraliste.Garaza', 'U') is not null
	drop table Parkiraliste.Garaza
go

IF OBJECT_ID('Parkiraliste.Privremeno_parkiraliste', 'U') IS NOT NULL
    DROP TABLE Parkiraliste.Privremeno_parkiraliste;
GO

IF OBJECT_ID('Parkiraliste.Ulica', 'U') IS NOT NULL
    DROP TABLE Parkiraliste.Ulica;
GO

IF OBJECT_ID('Parkiraliste.pripada', 'U') IS NOT NULL
    DROP TABLE Parkiraliste.pripada;
GO

IF OBJECT_ID('Parkiraliste.putem', 'U') IS NOT NULL
    DROP TABLE Parkiraliste.putem;
GO

IF OBJECT_ID('Parkiraliste.Parking_mesto', 'U') IS NOT NULL
    DROP TABLE Parkiraliste.Parking_mesto;
GO

IF OBJECT_ID('Parkiraliste.Tip_parking_mesta', 'U') IS NOT NULL
    DROP TABLE Parkiraliste.Tip_parking_mesta;
GO

IF OBJECT_ID('Parkiraliste.Parkiraliste', 'U') IS NOT NULL
    DROP TABLE Parkiraliste.Parkiraliste;
GO

IF OBJECT_ID('Parkiraliste.Propis', 'U') IS NOT NULL
    DROP TABLE Parkiraliste.Propis;
GO

IF OBJECT_ID('Parkiraliste.Tip_naplate', 'U') IS NOT NULL
    DROP TABLE Parkiraliste.Tip_naplate;
GO

IF OBJECT_ID('Parkiraliste.Grad', 'U') IS NOT NULL
    DROP TABLE Parkiraliste.Grad;
GO

IF OBJECT_ID('Parkiraliste.Zona', 'U') IS NOT NULL
    DROP TABLE Parkiraliste.Zona;
GO

IF OBJECT_ID('Parkiraliste.ZonaID', 'SO') IS NOT NULL
    DROP SEQUENCE Parkiraliste.ZonaID;
GO

IF OBJECT_ID('Parkiraliste.GradID', 'SO') IS NOT NULL
    DROP SEQUENCE Parkiraliste.GradID;
GO

IF OBJECT_ID('Parkiraliste.GetParkingMjestoByZonaGrad', 'FN') IS NOT NULL
	DROP FUNCTION Parkiraliste.GetParkingMjestoByZonaGrad;
GO

IF EXISTS (
    SELECT 1 
    FROM INFORMATION_SCHEMA.ROUTINES
    WHERE ROUTINE_TYPE = 'FUNCTION'
    AND ROUTINE_SCHEMA = 'Parkiraliste'
    AND ROUTINE_NAME = 'GetPrivremenaParkiralistaByGradDatum'
)
BEGIN
    DROP FUNCTION Parkiraliste.GetPrivremenaParkiralistaByGradDatum;
END
GO

IF OBJECT_ID('Parkiraliste.PrintGradoviIZone', 'P') IS NOT NULL
	DROP PROCEDURE Parkiraliste.PrintGradoviIZone
GO

IF OBJECT_ID('Parkiraliste.PrintPropisTip', 'P') IS NOT NULL
	DROP PROCEDURE Parkiraliste.PrintPropisTip
GO

IF OBJECT_ID('Parkiraliste.CheckCenaPoSatu', 'TR') IS NOT NULL
	DROP TRIGGER Parkiraliste.CheckCenaPoSatu
GO

IF OBJECT_ID('Parkiraliste.CheckSMS', 'TR') IS NOT NULL
	DROP TRIGGER Parkiraliste.CheckSMS
GO

IF SCHEMA_ID('Parkiraliste') IS NOT NULL
    DROP SCHEMA Parkiraliste;
GO
CREATE SCHEMA Parkiraliste;
GO

CREATE SEQUENCE Parkiraliste.ZonaID AS INT 
START WITH 1 
MINVALUE 1 
INCREMENT BY 1 
MAXVALUE 50000
CYCLE;
GO

CREATE SEQUENCE Parkiraliste.GradID AS INT
START WITH 1
MINVALUE 1
INCREMENT BY 1
MAXVALUE 50000
CYCLE;
GO

create table Parkiraliste.Zona (
	ID_zone numeric(5) default (next value for Parkiraliste.ZonaID) not null,
	Naziv_zone varchar(16) not null,
	SMS_broj varchar(12),
	Cena_po_satu numeric(5) not null,
	Cena_dnevne_karte numeric(5),
	constraint PK_Zona primary key (ID_zone),
	constraint CHK_Cena_po_satu check (Cena_po_satu > 0),
	constraint CHK_Cena_dnevne_karte check (Cena_dnevne_karte > 0)
)

create table Parkiraliste.Grad (
	ID_grada numeric(5) default (next value for Parkiraliste.GradID) not null,
	Naziv_grada varchar(30) not null,
	Okrug varchar(30) not null,
	ID_parking_sluzbe numeric(5) not null,
	Naziv_parking_sluzbe varchar(30) not null,
	Kontakt_parking_sluzbe varchar(15) not null,
	Email_parking_sluzbe varchar(15),
	constraint PK_Grad primary key (ID_grada),
	constraint UNQ_Grad unique (ID_parking_sluzbe)
)

create table Parkiraliste.pripada (
	ID_zone numeric(5) not null,
	ID_grada numeric(5) not null,
	constraint PK_pripada primary key (ID_zone, ID_grada),
	constraint FK_pripada_Zona foreign key (ID_zone)
		references Parkiraliste.Zona (ID_zone),
	constraint FK_pripada_Grad foreign key (ID_grada)
		references Parkiraliste.Grad (ID_grada)
)

create table Parkiraliste.Propis (
	ID_propisa numeric(5) not null,
	Naziv varchar(40) not null,
	Opis varchar(5000) not null,
	constraint PK_Propis primary key (ID_propisa)
)

create table Parkiraliste.Tip_parking_mesta (
	ID_tipa_parking_mesta numeric(5) not null,
	Naziv_tipa_parking_mesta varchar(30) not null,
	constraint PK_Tip_parking_mesta primary key (ID_tipa_parking_mesta)
)

create table Parkiraliste.Tip_naplate (
	ID_tipa_naplate numeric(5) not null,
	Naziv_tipa_naplate varchar(30) not null,
	constraint PK_Tip_naplate primary key (ID_tipa_naplate)
)

create table Parkiraliste.Parkiraliste (
	ID_parkiralista numeric(5) not null,
	Kapacitet varchar(30) not null,
	Dnevna_karta_dozvoljena bit,
	Datum_propisivanja date not null default (getdate()),
	ID_propisa numeric(5) not null
	constraint PK_Parkiraliste primary key (ID_parkiralista),
	constraint FK_Parkiraliste_Propis foreign key (ID_propisa)
		references Parkiraliste.Propis (ID_propisa)
) 

create table Parkiraliste.Parking_mesto (
	ID_parking_mesta numeric(5) not null,
	ID_tipa_parking_mesta numeric(5) not null,
	ID_parkiralista numeric(5) not null,
	constraint PK_Parking_mesto primary key (ID_parking_mesta, ID_tipa_parking_mesta),
	constraint FK_Parking_mesto_Tip_parking_mesta foreign key (ID_tipa_parking_mesta)
		references Parkiraliste.Tip_parking_mesta (ID_tipa_parking_mesta),
	constraint FK_Parking_mesto_Parkiraliste foreign key (ID_parkiralista)
		references Parkiraliste.Parkiraliste (ID_parkiralista)
)

create table Parkiraliste.putem (
	ID_tipa_naplate numeric(5) not null,
	ID_parkiralista numeric(5) not null,
	constraint PK_putem primary key (ID_tipa_naplate, ID_parkiralista),
	constraint FK_putem_Tip_naplate foreign key (ID_tipa_naplate)
		references Parkiraliste.Tip_naplate (ID_tipa_naplate),
	constraint FK_putem_Parkiraliste foreign key (ID_parkiralista)
		references Parkiraliste.Parkiraliste (ID_parkiralista)
)

create table Parkiraliste.Ulica (
	ID_ulice numeric(5) not null,
	Naziv_ulice varchar(50) not null,
	ID_grada numeric(5) not null,
	ID_zone numeric(5) not null,
	ID_parkiralista numeric(5) not null,
	constraint PK_Ulica primary key (ID_ulice, ID_grada, ID_zone),
	constraint FK_Ulica_Grad foreign key (ID_grada)
		references Parkiraliste.Grad (ID_grada),
	constraint FK_Ulica_Zona foreign key (ID_zone)
		references Parkiraliste.Zona (ID_zone),
	constraint FK_Ulica_Parkiraliste foreign key (ID_parkiralista)
		references Parkiraliste.Parkiraliste (ID_parkiralista)
)

create table Parkiraliste.Privremeno_parkiraliste (
	ID_privremenog_parkiralista numeric(5) not null,
	Datum_od date not null default(getdate()),
	Datum_do date not null default(getdate()),
	constraint PK_Privremeno_parkiraliste primary key (ID_privremenog_parkiralista),
	constraint FK_Privremeno_parkiraliste_Parkiraliste foreign key (ID_privremenog_parkiralista)
		references Parkiraliste.Parkiraliste (ID_parkiralista),
	constraint CHK_Datum_od_Datum_do check (Datum_do >= Datum_od)
)

create table Parkiraliste.Garaza (
	ID_garaze numeric(5) not null,
	Cena_po_satu numeric(5) not null,
	Broj_spratova numeric(5),
	Naziv_garaze varchar(30) not null,
	constraint PK_Garaza primary key (ID_garaze),
	constraint FK_Garaza_Parkiraliste foreign key (ID_garaze)
		references Parkiraliste.Parkiraliste (ID_parkiralista),
	constraint CHK_Cena_po_satu_garaza check (Cena_po_satu > 0),
	constraint CHK_Broj_spratova check (Broj_spratova > 0)
)