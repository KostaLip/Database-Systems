IF OBJECT_ID('Parkiraliste.CheckCenaPoSatu', 'TR') IS NOT NULL
	DROP TRIGGER Parkiraliste.CheckCenaPoSatu
GO
CREATE TRIGGER Parkiraliste.CheckCenaPoSatu
ON Parkiraliste.Garaza
INSTEAD OF UPDATE, INSERT
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN
	DECLARE @ID_garaze NUMERIC, @Cena_po_satu NUMERIC, @Broj_spratova NUMERIC, @Naziv_garaze varchar(20), @Cena_zone NUMERIC
	SET @ID_garaze = (SELECT ID_garaze FROM INSERTED)
	SET @Cena_po_satu = (SELECT Cena_po_satu FROM INSERTED)
	SET @Broj_spratova = (SELECT Broj_spratova FROM INSERTED)
	SET @Naziv_garaze = (SELECT Naziv_garaze FROM INSERTED)
	SET @Cena_zone = (SELECT z.Cena_po_satu
					  FROM Parkiraliste.Garaza g
					  JOIN Parkiraliste.Parkiraliste p ON g.ID_garaze = p.ID_parkiralista
					  JOIN Parkiraliste.Ulica u ON p.ID_parkiralista = u.ID_parkiralista
					  JOIN Parkiraliste.Zona z ON u.ID_zone = z.ID_zone
					  WHERE g.ID_garaze = @ID_garaze)
	IF(SELECT COUNT(*) FROM INSERTED) != 0 AND (SELECT COUNT(*) FROM DELETED) = 0
		BEGIN
			IF UPDATE(Cena_po_satu)
				BEGIN
					IF(@Cena_po_satu > @Cena_zone)
						BEGIN
							PRINT 'Cijena po satu garaze mora biti manja ili jednaka od cijene po satu zone u kojoj se garaza nalazi'
							RETURN
						END
				END
			INSERT INTO Parkiraliste.Garaza VALUES(@ID_garaze, @Cena_po_satu, @Broj_spratova, @Naziv_garaze)
		END
	ELSE
		DECLARE @OldID NUMERIC
		SET @OldID = (SELECT ID_garaze FROM DELETED)
		BEGIN
			IF UPDATE(Cena_po_satu)
				BEGIN
					IF(@Cena_po_satu > @Cena_zone)
						BEGIN
							PRINT 'Cijena po satu garaze mora biti manja ili jednaka od cijene po satu zone u kojoj se garaza nalazi'
							RETURN
						END
				END
			UPDATE Parkiraliste.Garaza SET ID_garaze = @ID_garaze, Cena_po_satu = @Cena_po_satu, Broj_spratova = @Broj_spratova, Naziv_garaze = @Naziv_garaze
			WHERE ID_garaze = @OldID
		END
END
GO

update Parkiraliste.Garaza set Cena_po_satu = 70 where ID_garaze = 26
update Parkiraliste.Garaza set Cena_po_satu = 1500 where ID_garaze = 26

IF OBJECT_ID('Parkiraliste.CheckSMS', 'TR') IS NOT NULL
	DROP TRIGGER Parkiraliste.CheckSMS
GO
CREATE TRIGGER Parkiraliste.CheckSMS
ON Parkiraliste.putem
INSTEAD OF UPDATE, INSERT
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	DECLARE @ID_tipa_naplate int, @ID_parkiralista int, @SMS_broj varchar(20), @Tip varchar(20)
	SET @ID_tipa_naplate = (SELECT ID_tipa_naplate FROM INSERTED)
	SET @ID_parkiralista = (SELECT ID_parkiralista FROM INSERTED)
	/*SET @SMS_broj = */(SELECT TOP 1 @SMS_broj = 
					 CASE
						WHEN MAX(ISNULL(z.SMS_broj, '')) = '' THEN NULL
						ELSE MIN(z.SMS_broj) 
					 END
					 FROM Parkiraliste.putem p JOIN Parkiraliste.Parkiraliste pk
					 ON(p.ID_parkiralista = pk.ID_parkiralista)
					 JOIN Parkiraliste.Ulica u ON(pk.ID_parkiralista = u.ID_parkiralista)
					 JOIN Parkiraliste.Zona z ON(u.ID_zone = u.ID_zone)
					 WHERE p.ID_parkiralista = @ID_parkiralista)
	SET @Tip = (SELECT Naziv_tipa_naplate FROM Parkiraliste.Tip_naplate WHERE ID_tipa_naplate = @ID_tipa_naplate)
	IF(SELECT COUNT(*) FROM INSERTED) != 0 AND (SELECT COUNT(*) FROM DELETED) = 0
		BEGIN
			IF UPDATE(ID_tipa_naplate)
				BEGIN
					IF @SMS_broj = '' AND @Tip = 'SMS'
						BEGIN
							PRINT 'Ovom parkiralistu ne mozete dodijeliti tip naplate SMS zato sto SMS broj za zonu, u kojoj se nalazi to parkiraliste, nije poznat'
							RETURN;
						END
				END
			INSERT INTO Parkiraliste.putem VALUES (@ID_tipa_naplate, @ID_parkiralista)
		END
	ELSE
		BEGIN
			DECLARE @idt INT, @idp INT
			SET @idt = (SELECT ID_tipa_naplate FROM DELETED)
			SET @idp = (SELECT ID_parkiralista FROM DELETED)
			IF UPDATE(ID_tipa_naplate)
				BEGIN
					IF @SMS_broj = NULL AND @Tip = 'SMS'
						BEGIN
							PRINT 'Ovom parkiralistu ne mozete dodijeliti tip naplate SMS zato sto SMS broj za zonu, u kojoj se nalazi to parkiraliste, nije poznat'
							RETURN;
						END
				END
			UPDATE Parkiraliste.putem set ID_tipa_naplate = @ID_tipa_naplate, ID_parkiralista = @ID_parkiralista
			WHERE ID_tipa_naplate = @idt AND ID_parkiralista = @idp
		END
END
GO

INSERT INTO Parkiraliste.putem VALUES (1, 5)