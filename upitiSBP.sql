SELECT u.Naziv_ulice as 'Naziv ulice', p.Kapacitet as 'Kapacitet parkiralista'
FROM Parkiraliste.Ulica u JOIN Parkiraliste.Parkiraliste p ON u.ID_parkiralista = p.ID_parkiralista;

SELECT Kapacitet as 'Kapacitet parkiralista', ID_parkiralista, Dnevna_karta_dozvoljena, Datum_propisivanja, Naziv as 'Naziv propisa'
FROM Parkiraliste.Parkiraliste p JOIN Parkiraliste.Propis pr ON p.ID_propisa = pr.ID_propisa
WHERE p.Datum_propisivanja < GETDATE()

SELECT g.Naziv_grada AS 'Grad', AVG(z.Cena_dnevne_karte) AS 'Prosjecna cijena dnevne karte'
FROM Parkiraliste.Grad g
LEFT JOIN Parkiraliste.pripada p ON p.ID_grada = g.ID_grada
LEFT JOIN Parkiraliste.Zona z ON z.ID_zone = p.ID_zone
GROUP BY g.Naziv_grada
ORDER BY AVG(z.Cena_dnevne_karte) desc;

SELECT t.Naziv_tipa_parking_mesta, COUNT(pm.ID_parking_mesta) AS 'Broj mjesta'
FROM Parkiraliste.Tip_parking_mesta t JOIN Parkiraliste.Parking_mesto pm ON t.ID_tipa_parking_mesta = pm.ID_tipa_parking_mesta
JOIN Parkiraliste.Parkiraliste p ON pm.ID_parkiralista = p.ID_parkiralista
JOIN Parkiraliste.putem pu ON p.ID_parkiralista = pu.ID_parkiralista
JOIN Parkiraliste.Tip_naplate tn ON pu.ID_tipa_naplate = tn.ID_tipa_naplate
WHERE tn.Naziv_tipa_naplate = 'SMS'
GROUP BY t.Naziv_tipa_parking_mesta
ORDER BY t.Naziv_tipa_parking_mesta desc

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
