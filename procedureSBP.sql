IF OBJECT_ID('Parkiraliste.PrintGradoviIZone', 'P') IS NOT NULL
	DROP PROCEDURE Parkiraliste.PrintGradoviIZone
GO
CREATE PROCEDURE Parkiraliste.PrintGradoviIZone
    @NazivGrada AS VARCHAR(30)
AS
BEGIN
	DECLARE @ID_GRADA INT, @okrug varchar(30)
	IF(SELECT COUNT(ID_grada) FROM Parkiraliste.Grad WHERE Naziv_grada = @NazivGrada) = 0
		BEGIN
			PRINT CONCAT('Ne postoji grad sa nazivom: ', @NazivGrada)
			RETURN;
		END
	SET @ID_GRADA = (SELECT ID_grada FROM Parkiraliste.Grad where Naziv_grada = @NazivGrada)
	SET @okrug = (SELECT Okrug FROM Parkiraliste.Grad WHERE ID_grada = @ID_GRADA)
	IF(SELECT COUNT(*) FROM Parkiraliste.pripada WHERE ID_grada = @ID_GRADA) = 0
		BEGIN
			PRINT CONCAT('U gradu sa nazivom: ', @NazivGrada, ' i ID: ', @ID_GRADA, ' nema parking zona!!!')
			RETURN;
		END
	ELSE
		BEGIN	
			DECLARE @rbr INT, @curnaz VARCHAR(30), @cursms VARCHAR(30), @curcps NUMERIC, @curcdk NUMERIC
			SET @rbr = 1
			PRINT CONCAT('U gradu: ', @NazivGrada, ' u okrugu: ', @okrug, ' sa ID ', @ID_GRADA, ' se nalaze sledece zone: ')
			DECLARE zona_cursor CURSOR FOR
				SELECT Naziv_zone, SMS_broj, Cena_po_satu, Cena_dnevne_karte
				FROM Parkiraliste.pripada p join Parkiraliste.Zona z ON (p.ID_zone = z.ID_zone)
				WHERE p.ID_grada = @ID_GRADA
			OPEN zona_cursor
				FETCH NEXT FROM zona_cursor INTO @curnaz, @cursms, @curcps, @curcdk
				WHILE(@@FETCH_STATUS = 0) 
					BEGIN
						PRINT CONCAT(@rbr, ' Zona: ', @curnaz, ', SMS: ', @cursms, ', Cijena po satu: ', @curcps, ', Cijena dnevne karte: ', @curcdk)
						SET @rbr = @rbr + 1
						FETCH NEXT FROM zona_cursor INTO @curnaz, @cursms, @curcps, @curcdk
					END
				PRINT CONCAT('Ukupno zona u gradu: ', @NazivGrada, ' ima: ', @rbr - 1)
				DECLARE @prosjecnaSat numeric, @prosjecnaDnevna numeric
				SET @prosjecnaSat = (SELECT AVG(z.Cena_po_satu)
				FROM Parkiraliste.pripada p join Parkiraliste.Zona z ON (p.ID_zone = z.ID_zone)
				WHERE p.ID_grada = @ID_GRADA)
				SET @prosjecnaDnevna = (SELECT AVG(z.Cena_dnevne_karte)
				FROM Parkiraliste.pripada p join Parkiraliste.Zona z ON (p.ID_zone = z.ID_zone)
				WHERE p.ID_grada = @ID_GRADA)
				PRINT CONCAT('Prosjecna cijena obicne karte: ', @prosjecnaSat)
				PRINT CONCAT('Prosjecna cijena dnevne karte: ', @prosjecnaDnevna)
			CLOSE zona_cursor
			DEALLOCATE zona_cursor
		END
RETURN;
END
GO

exec Parkiraliste.PrintGradoviIZone 'Uzice'

IF OBJECT_ID('Parkiraliste.PrintPropisTip', 'P') IS NOT NULL
	DROP PROCEDURE Parkiraliste.PrintPropisTip
GO
CREATE PROCEDURE Parkiraliste.PrintPropisTip
	@parkiraliste_id int
AS
BEGIN
	IF(SELECT COUNT(*) FROM Parkiraliste.Parkiraliste WHERE	ID_parkiralista = @parkiraliste_id) = 0
		BEGIN
			PRINT CONCAT('Ne postoji parkiraliste sa ID: ', @parkiraliste_id)
			RETURN;
		END
	IF(SELECT COUNT(ID_propisa) FROM Parkiraliste.Parkiraliste WHERE ID_parkiralista = @parkiraliste_id) = 0
		BEGIN
			PRINT CONCAT('Ne postoji propis za parkiraliste sa ID: ', @parkiraliste_id)
		END
	IF(SELECT COUNT(*) FROM Parkiraliste.putem WHERE ID_parkiralista = @parkiraliste_id) = 0
		BEGIN
			PRINT CONCAT('Na parkiralistu sa ID: ', @parkiraliste_id, ' nema specijalizovanog tipa naplate')
		END
	ELSE
		BEGIN
			DECLARE @kapacitet numeric, @dkdoz bit
			SET @kapacitet = (SELECT Kapacitet FROM Parkiraliste.Parkiraliste WHERE ID_parkiralista = @parkiraliste_id)
			SET @dkdoz = (SELECT Dnevna_karta_dozvoljena FROM Parkiraliste.Parkiraliste WHERE ID_parkiralista = @parkiraliste_id)
			IF @dkdoz = 1
				BEGIN
					PRINT CONCAT('Parkiraliste sa ID: ', @parkiraliste_id, ' ima kapacitet od ', @kapacitet, ' mjesta i dnevna karta je dozvoljena!')
					PRINT 'IMA SLEDECE TIPOVE NAPLATA:'
				END
			IF @dkdoz = 0
				BEGIN
					PRINT CONCAT('Parkiraliste sa ID: ', @parkiraliste_id, ' ima kapacitet od ', @kapacitet, ' mjesta i dnevna karta nije dozvoljena!')
					PRINT 'IMA SLEDECE TIPOVE NAPLATA:'
				END
			DECLARE @rbr int, @curnaz varchar(50), @propis varchar(50), @datprop date
			SET @propis = (SELECT p.Naziv FROM Parkiraliste.Parkiraliste pr join Parkiraliste.Propis p ON (pr.ID_propisa = p.ID_propisa)
							WHERE pr.ID_parkiralista = @parkiraliste_id)
			SET @datprop = (SELECT Datum_propisivanja FROM Parkiraliste.Parkiraliste WHERE ID_parkiralista = @parkiraliste_id)
			SET @rbr = 1
			DECLARE tip_cursor CURSOR FOR
				SELECT Naziv_tipa_naplate
				FROM Parkiraliste.putem p join Parkiraliste.Tip_naplate tp ON (p.ID_tipa_naplate = tp.ID_tipa_naplate)
				WHERE p.ID_parkiralista = @parkiraliste_id
				ORDER BY Naziv_tipa_naplate DESC
			OPEN tip_cursor
				FETCH NEXT FROM tip_cursor INTO @curnaz
				WHILE(@@FETCH_STATUS = 0)
					BEGIN
						PRINT CONCAT(@rbr, ' ', @curnaz)
						SET @rbr = @rbr + 1
						FETCH NEXT FROM tip_cursor INTO @curnaz
					END
				PRINT CONCAT('Propis na parkingu: ', @propis, ' je propisan datuma: ', @datprop)
			CLOSE tip_cursor
			DEALLOCATE tip_cursor
		END
RETURN;
END
GO

exec Parkiraliste.PrintPropisTip 9