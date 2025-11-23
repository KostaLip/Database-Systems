--INSERT ZA TABELU Zona
insert into Parkiraliste.Zona (Naziv_zone, SMS_broj, Cena_po_satu, Cena_dnevne_karte)
values ('Plava zona', '123456', 100, 500);

insert into Parkiraliste.Zona (Naziv_zone, Cena_po_satu, Cena_dnevne_karte)
values ('Zuta zona', 80, 400);

insert into Parkiraliste.Zona (Naziv_zone, SMS_broj, Cena_po_satu, Cena_dnevne_karte)
values ('Crvena zona', '126426', 120, 600);

insert into Parkiraliste.Zona (Naziv_zone, SMS_broj, Cena_po_satu, Cena_dnevne_karte)
values ('Zelena zona', '048193', 60, 300);

insert into Parkiraliste.Zona (Naziv_zone, SMS_broj, Cena_po_satu, Cena_dnevne_karte)
values ('Bela zona', '481731', 90, 450);

insert into Parkiraliste.Zona (Naziv_zone, Cena_po_satu, Cena_dnevne_karte)
values ('Crna zona', 110, 620);

insert into Parkiraliste.Zona (Naziv_zone, SMS_broj, Cena_po_satu, Cena_dnevne_karte)
values ('Zlatna zona', '492816', 100, 500);

insert into Parkiraliste.Zona (Naziv_zone, SMS_broj, Cena_po_satu, Cena_dnevne_karte)
values ('Premium zona', '927195', 150, 700);

insert into Parkiraliste.Zona (Naziv_zone, SMS_broj, Cena_po_satu, Cena_dnevne_karte)
values ('VIP zona', '592793', 200, 1000);

insert into Parkiraliste.Zona (Naziv_zone, SMS_broj, Cena_po_satu, Cena_dnevne_karte)
values ('Roza zona', '827194', 40, 350);

--INSERT ZA TABELU Grad
insert into Parkiraliste.Grad (Naziv_grada, Okrug, ID_parking_sluzbe, Naziv_parking_sluzbe, Kontakt_parking_sluzbe, Email_parking_sluzbe)
values ('Beograd', 'Beogradski', 1, 'Parking servis Beograd', '123456789', 'info@parking.bg');

insert into Parkiraliste.Grad (Naziv_grada, Okrug, ID_parking_sluzbe, Naziv_parking_sluzbe, Kontakt_parking_sluzbe, Email_parking_sluzbe)
values ('Novi Sad', 'Južnobački', 2, 'Parking servis Novi Sad', '987654321', 'info@parking.ns');

insert into Parkiraliste.Grad (Naziv_grada, Okrug, ID_parking_sluzbe, Naziv_parking_sluzbe, Kontakt_parking_sluzbe, Email_parking_sluzbe)
values ('Uzice', 'Zlatiborski', 3, 'Parking servis Uzice', '113456989', 'info@parking.ue');

insert into Parkiraliste.Grad (Naziv_grada, Okrug, ID_parking_sluzbe, Naziv_parking_sluzbe, Kontakt_parking_sluzbe, Email_parking_sluzbe)
values ('Priboj', 'Zlatiborski', 4, 'Parking servis Priboj', '926592794', 'info@parking.pb');

insert into Parkiraliste.Grad (Naziv_grada, Okrug, ID_parking_sluzbe, Naziv_parking_sluzbe, Kontakt_parking_sluzbe, Email_parking_sluzbe)
values ('Arandjelovac', 'Sumadijski', 5, 'Parking servis Arandjelovac', '024728492', 'info@parking.ar');

insert into Parkiraliste.Grad (Naziv_grada, Okrug, ID_parking_sluzbe, Naziv_parking_sluzbe, Kontakt_parking_sluzbe, Email_parking_sluzbe)
values ('Pirot', 'Pirotski', 6, 'Parking servis Pirot', '741620498', 'info@parking.pr');

insert into Parkiraliste.Grad (Naziv_grada, Okrug, ID_parking_sluzbe, Naziv_parking_sluzbe, Kontakt_parking_sluzbe, Email_parking_sluzbe)
values ('Cacak', 'Moravicki', 7, 'Parking servis Cacak', '827641096', 'info@parking.ca');

insert into Parkiraliste.Grad (Naziv_grada, Okrug, ID_parking_sluzbe, Naziv_parking_sluzbe, Kontakt_parking_sluzbe, Email_parking_sluzbe)
values ('Kraljevo', 'Raski', 8, 'Parking servis Kraljevo', '028417529', 'info@parking.kr');

insert into Parkiraliste.Grad (Naziv_grada, Okrug, ID_parking_sluzbe, Naziv_parking_sluzbe, Kontakt_parking_sluzbe, Email_parking_sluzbe)
values ('Nis', 'Nisavski', 9, 'Parking servis Nis', '392058276', 'info@parking.ni');

insert into Parkiraliste.Grad (Naziv_grada, Okrug, ID_parking_sluzbe, Naziv_parking_sluzbe, Kontakt_parking_sluzbe, Email_parking_sluzbe)
values ('Zajecar', 'Zajecarski', 10, 'Parking servis Zajecar', '927461940', 'info@parking.za');

--INSERT ZA TABELU pripada
insert into Parkiraliste.pripada (ID_zone, ID_grada)
values (1, 1), (2, 1), (3, 1), (4, 1), (5, 1), (6, 1), (7, 1), (8, 1), (1, 2), (2, 2), (3, 2), (4, 2),
		(6, 2), (9, 2), (10, 2), (1, 3), (2, 3), (3, 3), (4, 3), (5, 3), (10, 3), (9, 4), (8, 4), (10, 4),
		(1, 4), (2, 4), (3, 4), (4, 4), (1, 5), (2, 5), (3, 5), (4, 5), (5, 5), (9, 5), (7, 5), (6, 5),
		(1, 6), (2, 6), (3, 6), (4, 6), (6, 6), (7, 6), (9, 6), (10, 6), (1, 7), (2, 7), (3, 7), (4, 7),
		(10, 7), (6, 7), (7, 7), (9, 7), (1, 8), (2, 8), (3, 8), (4, 8), (7, 8), (8, 8), (9, 8), (10, 8),
		(1, 9), (2, 9), (3, 9), (4, 9), (10, 9), (8, 9), (7, 9), (6, 9), (1, 10), (2, 10), (3, 10), (4, 10),
		(8, 10), (7, 10), (6, 10), (10, 10);

--INSERT ZA TABELU Propis
insert into Parkiraliste.Propis (ID_propisa, Naziv, Opis)
values (1, 'Propis 1', 'Maksimalno dopušteno vrijeme parkiranja na parkiralištu je 2 sata. Nakon isteka tog vremena, parkiralište se naplaćuje po satu prema cjeniku.
			Parkiranje je dopušteno samo na označenim parkirnim mjestima. Parkirališna mjesta su označena bijelim linijama. Parkiranje izvan tih mjesta smatra se kršenjem propisa i podliježe novčanoj kazni.'),
		(2, 'Propis 2', 'Osobe s invaliditetom imaju pravo na besplatno parkiranje na svim parkiralištima pod nadležnošću grada. Za korištenje tog prava, vozač mora imati važeću iskaznicu osobe s invaliditetom izdanu od strane nadležnih institucija.
			Sva parkirališta s kapacitetom većim od 50 parkirnih mjesta moraju osigurati minimalno 5% parkirnih mjesta namijenjenih biciklima. Ta mjesta moraju biti označena i opremljena stalčićima za bicikle radi sigurnog parkiranja'),
		(3, 'Propis 3', ' Sva javna parkirališta moraju osigurati barem 2% parkirnih mjesta opremljenih punjačima za električna vozila. Ta parkirna mjesta moraju biti jasno označena i omogućavati pristup električnoj energiji za punjenje vozila.
			Maksimalno dopušteno vrijeme parkiranja na parkiralištu je 2 sata. Nakon isteka tog vremena, parkiralište se naplaćuje po satu prema cjeniku.'),
		(4, 'Propis 4', 'Parkiranje je dopušteno samo na označenim parkirnim mjestima. Parkirališna mjesta su označena bijelim linijama. Parkiranje izvan tih mjesta smatra se kršenjem propisa i podliježe novčanoj kazni.
			Osobe s invaliditetom imaju pravo na besplatno parkiranje na svim parkiralištima pod nadležnošću grada. Za korištenje tog prava, vozač mora imati važeću iskaznicu osobe s invaliditetom izdanu od strane nadležnih institucija.'),
		(5, 'Propis 5', 'Sva parkirališta s kapacitetom većim od 50 parkirnih mjesta moraju osigurati minimalno 5% parkirnih mjesta namijenjenih biciklima. Ta mjesta moraju biti označena i opremljena stalčićima za bicikle radi sigurnog parkiranja.
			Sva javna parkirališta moraju osigurati barem 2% parkirnih mjesta opremljenih punjačima za električna vozila. Ta parkirna mjesta moraju biti jasno označena i omogućavati pristup električnoj energiji za punjenje vozila.'),
		(6, 'Propis 6', 'Određena područja u gradu označena su kao zone ograničenog parkiranja. Vlasnici vozila moraju imati posebne dozvole ili platiti dnevnu naknadu kako bi parkirali unutar tih zona. Vrijeme parkiranja unutar zona ograničenog parkiranja je ograničeno na 2 sata.
			Stanovnici određenih područja grada imaju pravo na besplatno parkiranje na parkiralištima unutar svoje zone prebivališta. Za korištenje tog prava, vozač mora posjedovati posebnu dozvolu izdanu od strane gradske uprave.'),
		(7, 'Propis 7', 'Na određenim parkiralištima, parkiranje je dopušteno samo tijekom dnevnih sati, dok je noću zabranjeno. Ovo ograničenje primjenjuje se radi sigurnosti i održavanja reda na parkiralištima.
			Posjetitelji gradskih muzeja imaju pravo na besplatno parkiranje na parkiralištima unutar gradskog središta. Za ostvarivanje tog prava, posjetitelji moraju predočiti ulaznicu ili potvrdu o posjetu muzeju prilikom napuštanja parkirališta.'),
		(8, 'Propis 8', 'Vozila s prtljažnikom koja se koriste u komercijalne svrhe, kao što su dostavna vozila ili taksi vozila, imaju pravo na posebna parkirna mjesta koja su prilagođena za utovar i istovar robe ili putnika. Ova parkirna mjesta moraju biti označena i smještena u blizini trgovačkih centara ili poslovnih zona.
			Određena područja u gradu označena su kao zone ograničenog parkiranja. Vlasnici vozila moraju imati posebne dozvole ili platiti dnevnu naknadu kako bi parkirali unutar tih zona. Vrijeme parkiranja unutar zona ograničenog parkiranja je ograničeno na 2 sata.'),
		(9, 'Propis 9', 'Stanovnici određenih područja grada imaju pravo na besplatno parkiranje na parkiralištima unutar svoje zone prebivališta. Za korištenje tog prava, vozač mora posjedovati posebnu dozvolu izdanu od strane gradske uprave.
			Sva parkirališta s kapacitetom većim od 50 parkirnih mjesta moraju osigurati minimalno 5% parkirnih mjesta namijenjenih biciklima. Ta mjesta moraju biti označena i opremljena stalčićima za bicikle radi sigurnog parkiranja.'),
		(10, 'Propis 10', 'Parkiranje je dopušteno samo na označenim parkirnim mjestima. Parkirališna mjesta su označena bijelim linijama. Parkiranje izvan tih mjesta smatra se kršenjem propisa i podliježe novčanoj kazni.
			Na određenim parkiralištima, parkiranje je dopušteno samo tijekom dnevnih sati, dok je noću zabranjeno. Ovo ograničenje primjenjuje se radi sigurnosti i održavanja reda na parkiralištima.');

--INSERT ZA TABELU Tip_parking_mesta
insert into Parkiraliste.Tip_parking_mesta (ID_tipa_parking_mesta, Naziv_tipa_parking_mesta)
values (1, 'Standardno parking mjesto'),
       (2, 'Invalidsko parking mjesto'),
       (3, 'Policijsko parking mjesto'),
	   (4, 'Taxi parking mjesto'),
       (5, 'Bolnicko parking mjesto'),
       (6, 'Vatrogasno parking mjesto'),
	   (7, 'Privatno parking mjesto'),
       (8, 'Rezervisano parking mjesto'),
       (9, 'Poslovno parking mjesto'),
	   (10, 'Vladino parking mesto');

--INSERT ZA TABELU Tip_naplate
insert into Parkiraliste.Tip_naplate (ID_tipa_naplate, Naziv_tipa_naplate)
values (1, 'SMS'),
       (2, 'Parkomat'),
       (3, 'Naplatna rampa'),
	   (4, 'Kiosk'),
	   (5, 'Agencija'),
	   (6, 'Mobilna aplikacija'),
	   (7, 'Online'),
	   (8, 'Banka'),
	   (9, 'Posta'),
	   (10, 'Menjacnica');

--INSERT ZA TABELU Parkiraliste
insert into Parkiraliste.Parkiraliste (ID_parkiralista, Kapacitet, Dnevna_karta_dozvoljena, Datum_propisivanja, ID_propisa)
values (1, '50', 1, '2024-05-15', 1), (2, '60', 1, '2022-05-15', 2), (3, '70', 1, '2010-03-11', 1), (4, '60', 1, '2012-01-15', 3),
	   (5, '30', 1, '2020-05-14', 6), (6, '90', 0, '2003-12-11', 9), (7, '70', 0, '2011-02-11', 10), (8, '50', 1, '2009-03-11', 6),
	   (9, '100', 0, '2018-04-15', 9), (10, '89', 1, '2019-05-15', 5), (11, '20', 0, '2015-03-15', 7), (12, '25', 1, '2011-05-15', 9),
	   (13, '50', 1, '2024-05-15', 1), (14, '60', 1, '2022-05-15', 2), (15, '70', 1, '2010-03-11', 1), (16, '60', 1, '2012-01-15', 3),
	   (17, '50', 1, '2024-05-15', 1), (18, '60', 0, '2022-05-15', 2), (19, '70', 0, '2010-03-11', 1), (20, '60', 1, '2012-01-15', 3),
	   (21, '50', 1, '2024-05-15', 1), (22, '60', 1, '2022-05-15', 2), (23, '70', 1, '2010-03-11', 1), (24, '60', 1, '2012-01-15', 3),
	   (25, '30', 1, '2020-05-14', 6), (26, '90', 0, '2003-12-11', 9), (27, '70', 0, '2011-02-11', 10), (28, '50', 1, '2009-03-11', 6),
	   (29, '100', 0, '2018-04-15', 9), (30, '89', 1, '2019-05-15', 5), (31, '20', 0, '2015-03-15', 7), (32, '25', 1, '2011-05-15', 9),
	   (33, '50', 1, '2024-05-15', 1), (34, '60', 1, '2022-05-15', 2), (35, '70', 1, '2010-03-11', 1), (36, '60', 1, '2012-01-15', 3),
	   (37, '50', 1, '2024-05-15', 1), (38, '60', 0, '2022-05-15', 2), (39, '70', 0, '2010-03-11', 1), (40, '60', 1, '2012-01-15', 3);
	   --(41, '50', 1, '2024-05-15', 1), (42, '60', 1, '2022-05-15', 2), (43, '70', 1, '2010-03-11', 1), (44, '60', 1, '2012-01-15', 3),
	   --(45, '30', 1, '2020-05-14', 6), (46, '90', 0, '2003-12-11', 9), (47, '70', 0, '2011-02-11', 10), (48, '50', 1, '2009-03-11', 6),
	   --(49, '100', 0, '2018-04-15', 9), (50, '89', 1, '2019-05-15', 5), (51, '20', 0, '2015-03-15', 7), (52, '25', 1, '2011-05-15', 9),
	   --(53, '50', 1, '2024-05-15', 1), (54, '60', 1, '2022-05-15', 2), (55, '70', 1, '2010-03-11', 1), (56, '60', 1, '2012-01-15', 3),
	   --(57, '50', 1, '2024-05-15', 1), (58, '60', 0, '2022-05-15', 2), (59, '70', 0, '2010-03-11', 1), (60, '60', 1, '2012-01-15', 3),
	   --(61, '50', 1, '2024-05-15', 1), (62, '60', 1, '2022-05-15', 2), (63, '70', 1, '2010-03-11', 1), (64, '60', 1, '2012-01-15', 3),
	   --(65, '30', 1, '2020-05-14', 6), (66, '90', 0, '2003-12-11', 9), (67, '70', 0, '2011-02-11', 10), (68, '50', 1, '2009-03-11', 6),
	   --(69, '100', 0, '2018-04-15', 9), (70, '89', 1, '2019-05-15', 5), (71, '20', 0, '2015-03-15', 7), (72, '25', 1, '2011-05-15', 9),
	   --(73, '50', 1, '2024-05-15', 1), (74, '60', 1, '2022-05-15', 2), (75, '70', 1, '2010-03-11', 1), (76, '60', 1, '2012-01-15', 3),
	   --(77, '50', 1, '2024-05-15', 1), (78, '60', 0, '2022-05-15', 2), (79, '70', 0, '2010-03-11', 1), (80, '60', 1, '2012-01-15', 3),
	   --(81, '89', 0, GETDATE(), 4), (82, '90', 0, GETDATE(), 6), (83, '140', 0, GETDATE(), 7), (84, '90', 1, GETDATE(), 8), (85, '190', 1, GETDATE(), 9),
	   --(86, '90', 0, GETDATE(), 9), (87, '90', 0, GETDATE(), 6), (88, '190', 0, GETDATE(), 9), (89, '90', 1, GETDATE(), 5), (90, '190', 1, GETDATE(), 6),
	   --(91, '192', 0, GETDATE(), 6), (92, '130', 1, GETDATE(), 5), (93, '140', 0, GETDATE(), 4), (94, '120', 0, GETDATE(), 3), (95, '250', 1, GETDATE(), 8),
	   --(96, '40', 0, GETDATE(), 1), (97, '145', 1, GETDATE(), 2), (98, '220', 0, GETDATE(), 10), (99, '92', 1, GETDATE(), 5), (100, '190', 1, GETDATE(), 4);

--INSERT ZA TABELU Parking_mesto
insert into Parkiraliste.Parking_mesto (ID_parking_mesta, ID_tipa_parking_mesta, ID_parkiralista)
values (1, 1, 1), (2, 1, 2), (3, 1, 3), (4, 1, 4), (5, 1, 5), (6, 2, 6), (7, 5, 7), (8, 8, 8), (9, 10, 9), (10, 1, 10), (11, 4, 11),
	   (12, 3, 1), (13, 4, 2), (14, 5, 3), (15, 6, 4), (16, 7, 5), (17, 8, 6), (18, 9, 7), (19, 10, 8), (20, 1, 9), (21, 2, 10), (22, 3, 11),
	   (23, 4, 6), (24, 5, 2), (25, 6, 3), (26, 7, 4), (27, 8, 5), (28, 9, 6), (29, 10, 7), (30, 1, 8), (31, 2, 9), (32, 3, 10), (33, 4, 11),
	   (34, 5, 1), (35, 6, 2), (36, 5, 3), (37, 4, 4), (38, 3, 5), (39, 2, 6), (40, 1, 7), (41, 10, 8), (42, 9, 9), (43, 8, 10), (44, 7, 11),
	   (45, 6, 1), (46, 7, 2), (47, 6, 3), (48, 5, 4), (49, 4, 5), (50, 3, 6), (51, 2, 7), (52, 1, 8), (53, 10, 9), (54, 9, 10), (55, 8, 11),
	   (56, 7, 6), (57, 8, 2), (58, 7, 3), (59, 6, 4), (60, 5, 5), (61, 4, 6), (62, 3, 7), (63, 2, 8), (64, 1, 9), (65, 10, 10), (66, 9, 11),
	   (67, 8, 1), (68, 9, 2), (69, 8, 3), (70, 7, 2), (71, 6, 5), (72, 5, 6), (73, 4, 7), (74, 3, 8), (75, 2, 9), (76, 1, 10), (77, 10, 11),
	   (78, 9, 1), (79, 10, 2), (80, 9, 3), (81, 8, 13), (82, 7, 5), (83, 6, 6), (84, 5, 7), (85, 4, 8), (86, 3, 9), (87, 2, 10), (88, 1, 11),
	   (89, 10, 6), (90, 1, 2), (91, 10, 3), (92, 9, 4), (93, 8, 5), (94, 7, 6), (95, 6, 7), (96, 5, 8), (97, 4, 9), (98, 3, 10), (99, 2, 11),
	   (100, 1, 1), (101, 2, 2), (102, 1, 3), (103, 10, 4), (104, 9, 5), (105, 8, 6), (106, 7, 7), (107, 6, 8), (108, 5, 9), (109, 4, 10), (110, 3, 11),
	   (111, 2, 1), (112, 3, 2), (113, 2, 3), (114, 1, 4), (115, 10, 5), (116, 9, 6), (117, 8, 7), (118, 7, 8), (119, 6, 9), (120, 5, 10), (121, 4, 11),
	   (123, 3, 6), (124, 4, 2), (125, 3, 3), (126, 2, 4), (127, 1, 5), (128, 10, 6), (129, 9, 7), (130, 8, 8), (131, 7, 9), (132, 6, 10), (133, 5, 11); 

--INSERT ZA TABELU putem
insert into Parkiraliste.putem (ID_tipa_naplate, ID_parkiralista)
values (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10), (2, 1), (2, 3), (2, 4), (2, 5), (2, 6), (2, 7),
	   (1, 8), (2, 9), (3, 10), (4, 11), (5, 12), (6, 13), (7, 14), (8, 15), (9, 16), (10, 17), (2, 33), (2, 19), (2, 20), (2, 21), (2, 22), (2, 23),
	   (1, 40), (3, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 1), (9, 5), (10, 14), (2, 15), (2, 16), (2, 17), (2, 18), (8, 38), (5, 1),
	   (5, 8), (6, 9), (7, 10), (8, 11), (10, 12), (1, 13), (7, 20), (8, 31), (9, 23), (10, 22), (7, 25), (9, 19), (6, 20), (7, 21), (9, 22), (10, 23);

--INSERT ZA TABELU Ulica
insert into Parkiraliste.Ulica (ID_ulice, Naziv_ulice, ID_grada, ID_zone, ID_parkiralista)
values (1, 'Bulevar Oslobođenja 1', 1, 1, 1), (2, 'Ulica Kralja Petra 2', 1, 2, 2), (3, 'Trg Republike 3', 1, 3, 3), (4, 'Kneza Miloša 4', 2, 1, 4),
       (5, 'Nemanjina ulica 5', 2, 2, 5), (6, 'Karađorđeva ulica 6', 2, 3, 6), (7, 'Ulica Kralja Milana 7', 3, 1, 7), (8, 'Terazije 8', 3, 2, 8),
       (9, 'Ulica Knez Mihailova 9', 3, 3, 9), (10, 'Makedonska ulica 10', 4, 1, 10), (11, 'Ulica Marka Kraljevića 11', 4, 2, 11),(12, 'Bulevar Despota Stefana 12', 4, 3, 12),
       (13, 'Nikole Tesle 13', 5, 1, 13), (14, 'Ulica vojvode Stepe 14', 5, 2, 14), (15, 'Marsala Tita 15', 5, 3, 15), (16, 'Ulica Cara Dušana 16', 6, 1, 16),
       (17, 'Jevrejska ulica 17', 6, 2, 17), (18, 'Ulica Branka Radičevića 18', 6, 3, 18), (19, 'Ulica Dositeja Obradovića 19', 7, 1, 19), (20, 'Narodnih heroja 20', 7, 2, 20),
	   (21, 'Ulica Kneginje Ljubice 21', 7, 3, 21), (22, 'Kneza Miloša 22', 8, 1, 22), (23, 'Ulica Kralja Petra 23', 8, 2, 23), (24, 'Cara Lazara 24', 8, 3, 24),
       (25, 'Ulica Vuka Karadžića 25', 9, 1, 25), (26, 'Njegoševa ulica 26', 9, 2, 26), (27, 'Maksima Gorkog 27', 9, 3, 27), (28, 'Ulica Sterije Popovića 28', 10, 1, 28),
       (29, 'Kralja Milutina 29', 10, 2, 29), (30, 'Ulica Jovana Cvijića 30', 10, 3, 30), (31, 'Ulica Kralja Petra I 31', 10, 1, 31),(32, 'Ulica Kneza Mihaila 32', 2, 2, 32),
       (33, 'Karađorđeva ulica 33', 1, 3, 33), (34, 'Ulica Dositeja Obradovića 34', 4, 1, 34), (35, 'Ulica Kralja Aleksandra 35', 9, 2, 35),(36, 'Ulica Jovana Sterije Popovića 36', 4, 3, 36),
       (37, 'Bulevar Nikole Tesle 37', 3, 1, 37), (38, 'Ulica Cara Dušana 38', 5, 2, 38), (39, 'Ulica Kralja Milutina 39', 7, 3, 39), (40, 'Ulica Kralja Vukašina 40', 3, 1, 40);

--INSERT ZA TABELU Privremeno_parkiraliste
insert into Parkiraliste.Privremeno_parkiraliste (ID_privremenog_parkiralista, Datum_od, Datum_do)
values (1, '2024-05-12', '2024-05-15'), (2, '2024-06-01', '2024-06-03'), (3, '2024-06-10', '2024-06-15'), (4, '2024-07-05', '2024-07-07'),
       (5, '2024-07-20', '2024-07-25'), (6, '2024-08-01', '2024-08-05'), (7, '2024-08-15', '2024-08-20'), (8, '2024-09-01', '2024-09-03'),
       (9, '2024-09-10', '2024-09-15'), (10, '2024-09-20', '2024-09-25'), (11, '2024-10-01', '2024-10-05'), (12, '2024-10-10', '2024-10-15'),
       (13, '2024-10-20', '2024-10-25'), (14, '2024-11-01', '2024-11-05'), (15, '2024-11-10', '2024-11-15'), (16, '2024-11-20', '2024-11-25'),
       (17, '2024-12-01', '2024-12-05'), (18, '2024-12-10', '2024-12-15'), (19, '2024-12-20', '2024-12-25'), (20, '2025-01-01', '2025-01-05'),
       (21, '2025-01-10', '2025-01-15'), (22, '2025-01-20', '2025-01-25'), (23, '2025-02-01', '2025-02-05'), (24, '2025-02-10', '2025-02-15'),
       (25, '2025-02-20', '2025-02-25');

--INSERT ZA TABELU Garaza
insert into Parkiraliste.Garaza (ID_garaze, Cena_po_satu, Broj_spratova, Naziv_garaze)
values (26, 50, 3, 'Garaza 1'), (27, 60, 4, 'Garaza 2'), (28, 70, 2, 'Garaza 3'), (29, 80, 2, 'Garaza 4'), (30, 90, 3, 'Garaza 5'),
       (31, 100, 2, 'Garaza 6'), (32, 110, 3, 'Garaza 7'), (33, 120, 3, 'Garaza 8'), (34, 130, 3, 'Garaza 9'), (35, 140, 3, 'Garaza 10'),
       (36, 150, 3, 'Garaza 11'), (37, 160, 4, 'Garaza 12'), (38, 170, 2, 'Garaza 13'), (39, 180, 2, 'Garaza 14'), (40, 190, 3, 'Garaza 15')