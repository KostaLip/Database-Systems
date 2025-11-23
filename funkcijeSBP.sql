--FUNKCIJA KOJA VRACA BROJ PARKING MJESTA NEKOG TIPA U DATOJ ZONI U OKVIRU GRADA
CREATE FUNCTION Parkiraliste.GetParkingMjestoByZonaGrad (@NazivTipaParkingMjesta VARCHAR(30), @NazivZone VARCHAR(16), @NazivGrada VARCHAR(30))
RETURNS INT
AS
BEGIN
DECLARE @BrojParkingMjesta INT;
SELECT @BrojParkingMjesta = COUNT(pm.ID_parking_mesta)
FROM Parkiraliste.Parking_mesto pm INNER JOIN Parkiraliste.Tip_parking_mesta tpm ON pm.ID_tipa_parking_mesta = tpm.ID_tipa_parking_mesta
INNER JOIN Parkiraliste.Ulica u ON pm.ID_parkiralista = u.ID_parkiralista
INNER JOIN Parkiraliste.Zona z ON u.ID_zone = z.ID_zone
INNER JOIN Parkiraliste.Grad g ON u.ID_grada = g.ID_grada
WHERE tpm.Naziv_tipa_parking_mesta = @NazivTipaParkingMjesta
AND z.Naziv_zone = @NazivZone
AND g.Naziv_grada = @NazivGrada;
RETURN @BrojParkingMjesta;
END;
GO

--FUNKCIJA KOJA VRACA SVA PRIVREMENA PARKIRALISTA U NEKOM GRADU KOJA SU AKTIVNA NA PROSLIJEDJENI DATUM
CREATE FUNCTION Parkiraliste.GetPrivremenaParkiralistaByGradDatum (@Naziv_grada VARCHAR(30), @Datum DATE)
RETURNS TABLE
AS
RETURN
(
SELECT pp.ID_privremenog_parkiralista, pp.Datum_od, pp.Datum_do, park.Kapacitet, park.Dnevna_karta_dozvoljena
FROM Parkiraliste.Grad g JOIN Parkiraliste.Ulica u ON g.ID_grada = u.ID_grada
JOIN Parkiraliste.Parkiraliste park ON u.ID_parkiralista = park.ID_parkiralista
JOIN Parkiraliste.Privremeno_parkiraliste pp ON park.ID_parkiralista = pp.ID_privremenog_parkiralista
WHERE g.Naziv_grada = @Naziv_grada 
AND @Datum BETWEEN pp.Datum_od AND pp.Datum_do
);
GO

IF OBJECT_ID('Parkiraliste.GetParkingMjestoByZonaGrad', 'F') IS NOT NULL
	DROP FUNCTION Parkiraliste.GetParkingMjestoByZonaGrad

IF OBJECT_ID('Parkiraliste.GetPrivremenaParkiralistaByGradDatum', 'F') IS NOT NULL
	DROP FUNCTION Parkiraliste.GetPrivremenaParkiralistaByGradDatum