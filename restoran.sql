--tablice

DROP TABLE IF EXISTS Placanje;
DROP TABLE IF EXISTS Narudzba_stavke;
DROP TABLE IF EXISTS Narudzba;
DROP TABLE IF EXISTS Rezervacija;
DROP TABLE IF EXISTS Kuhar_Smjena;
DROP TABLE IF EXISTS Konobar_Smjena;
DROP TABLE IF EXISTS Gost;
DROP TABLE IF EXISTS Konobar;
DROP TABLE IF EXISTS Kuhar;
DROP TABLE IF EXISTS Smjena;
DROP TABLE IF EXISTS Stol;
DROP TABLE IF EXISTS Jelovnik;

CREATE TABLE Gost (
    Gost_id SERIAL PRIMARY KEY,
    Ime VARCHAR(50) NOT NULL,
    Prezime VARCHAR(50) NOT NULL,
    Kontakt VARCHAR(50) NOT NULL
);

CREATE TABLE Konobar (
    Konobar_id SERIAL PRIMARY KEY,
    Ime VARCHAR(50) NOT NULL,
    Prezime VARCHAR(50) NOT NULL,
    Datum_rodenja DATE NOT NULL,
    Istek_sanitarne DATE NOT NULL,
    Kontakt VARCHAR(50) NOT NULL
);

CREATE TABLE Kuhar (
    Kuhar_id SERIAL PRIMARY KEY,
    Ime VARCHAR(50) NOT NULL,
    Prezime VARCHAR(50) NOT NULL,
    Datum_rodenja DATE NOT NULL,
    Istek_sanitarne DATE NOT NULL,
    Kontakt VARCHAR(100) NOT NULL
);

CREATE TABLE Smjena (
    Smjena_id SERIAL PRIMARY KEY,
    Datum DATE NOT NULL,
    Vrijeme_od TIME NOT NULL,
    Vrijeme_do TIME NOT NULL
);

CREATE TABLE Konobar_Smjena (
    Konobar_smjena_id SERIAL PRIMARY KEY,
    Smjena_id INTEGER NOT NULL CONSTRAINT Konobar_Smjena_FK_Smjena REFERENCES Smjena(Smjena_id),
    Konobar_id INTEGER NOT NULL CONSTRAINT Konobar_Smjena_FK_Konobar REFERENCES Konobar(Konobar_id)
);

CREATE TABLE Kuhar_Smjena (
    Kuhar_smjena_id SERIAL PRIMARY KEY,
    Smjena_id INTEGER NOT NULL CONSTRAINT Kuhar_Smjena_FK_Smjena REFERENCES Smjena(Smjena_id),
    Kuhar_id INTEGER NOT NULL CONSTRAINT Kuhar_Smjena_FK_Kuhar REFERENCES Kuhar(Kuhar_id)
);

CREATE TABLE Stol (
    Stol_id SERIAL PRIMARY KEY,
    Broj_sjedala INTEGER NOT NULL
);

CREATE TABLE Rezervacija (
    Rezervacija_id SERIAL PRIMARY KEY,
    Datum DATE NOT NULL,
    Broj_osoba INTEGER NOT NULL,
    Napomena TEXT,
    Ocjena_hrane NUMERIC(2,1),
    Ocjena_usluge NUMERIC(2,1),
    Gost_id INTEGER NOT NULL CONSTRAINT Rezervacija_FK_Gost REFERENCES Gost(Gost_id),
    Stol_id INTEGER NOT NULL CONSTRAINT Rezervacija_FK_Stol REFERENCES Stol(Stol_id),
    Konobar_id INTEGER NOT NULL CONSTRAINT Rezervacija_FK_Konobar REFERENCES Konobar(Konobar_id)
);

CREATE TABLE Jelovnik (
    Jelo_id SERIAL PRIMARY KEY,
    Naziv VARCHAR(100) NOT NULL,
    Opis TEXT NOT NULL,
    Cijena NUMERIC(10,2) NOT NULL,
    Kategorija VARCHAR(50) NOT NULL
);

CREATE TABLE Narudzba (
    Narudzba_id SERIAL PRIMARY KEY,
    Status VARCHAR(20) NOT NULL,
    Datum_vrijeme TIMESTAMP NOT NULL,
    Rezervacija_id INTEGER NOT NULL CONSTRAINT Narudzba_FK_Rezervacija REFERENCES Rezervacija(Rezervacija_id)
);

CREATE TABLE Narudzba_stavke (
    Stavka_id SERIAL PRIMARY KEY,
    Kolicina INTEGER NOT NULL,
    Jelo_id INTEGER NOT NULL CONSTRAINT Narudzba_stavke_FK_Jelovnik REFERENCES Jelovnik(Jelo_id),
    Kuhar_id INTEGER NOT NULL CONSTRAINT Narudzba_stavke_FK_Kuhar REFERENCES Kuhar(Kuhar_id),
    Narudzba_id INTEGER NOT NULL CONSTRAINT Narudzba_stavke_FK_Narudzba REFERENCES Narudzba(Narudzba_id)
);

CREATE TABLE Placanje (
    Placanje_id SERIAL PRIMARY KEY,
    Iznos NUMERIC(10,2) NOT NULL,
    Nacin_placanja VARCHAR(10) NOT NULL,
    Rezervacija_id INTEGER NOT NULL CONSTRAINT Placanje_FK_Rezervacija REFERENCES Rezervacija(Rezervacija_id)
);



-- inserti

INSERT INTO Gost (Ime, Prezime, Kontakt) VALUES
('Luka', 'Marković', '+385951234567'),
('Roko', 'Majer', '+385991122333'),
('Ivana', 'Ivanićević', '+38765123456'),
('Petra', 'Balić', '+38640123456'),
('Josipa', 'Kulić', '+385985556677'),
('Marina', 'Perić', '+385976543210'),
('Zoran', 'Vidović', '+385912345678'),
('Lucija', 'Tomić', '+385998765432'),
('Stefan', 'Jovanović', '+381641234567'),
('Katarina', 'Novak', '+436601234567'),
('Hans', 'Müller', '+491511234567');

INSERT INTO Konobar (Ime, Prezime, Datum_rodenja, Istek_sanitarne, Kontakt) VALUES
('Tomislav', 'Rastija', '1990-05-15', '2025-12-31', '+385921112233'),
('Marija', 'Matić', '1985-08-22', '2026-01-30', '+385988776655'),
('Ante', 'Garić', '1992-03-10', '2025-03-15', '+385955443322'),
('Marko', 'Kovač', '1987-12-03', '2025-08-15', '+385991234567'),
('Ana', 'Horvat', '1993-06-25', '2026-02-28', '+385988765432'),
('Ivan', 'Babić', '1990-09-14', '2025-11-30', '+385955678901');

INSERT INTO Kuhar (Ime, Prezime, Datum_rodenja, Istek_sanitarne, Kontakt) VALUES
('Ivano', 'Lukić', '1988-07-18', '2025-09-30', '+385923334455'),
('Sandra', 'Baretić', '1991-11-05', '2026-05-26', '+385996667788'),
('Petar', 'Jurić', '1985-04-18', '2025-10-22', '+385924567890'),
('Maja', 'Novak', '1992-01-08', '2026-03-15', '+385997654321'),
('Dario', 'Knežević', '1989-07-30', '2025-12-10', '+385916789012');

INSERT INTO Smjena (Datum, Vrijeme_od, Vrijeme_do) VALUES
('2025-09-01', '08:00:00', '16:00:00'),
('2025-09-01', '16:00:00', '24:00:00'),
('2025-09-02', '08:00:00', '16:00:00'),
('2025-09-02', '16:00:00', '24:00:00'),
('2025-09-03', '08:00:00', '16:00:00'),
('2025-09-03', '16:00:00', '24:00:00'),
('2025-09-04', '08:00:00', '16:00:00'),
('2025-09-04', '16:00:00', '24:00:00'),
('2025-09-05', '08:00:00', '16:00:00'),
('2025-09-05', '16:00:00', '24:00:00'),
('2025-09-06', '08:00:00', '16:00:00'),
('2025-09-06', '16:00:00', '24:00:00'),
('2025-09-07', '08:00:00', '16:00:00'),
('2025-09-07', '16:00:00', '24:00:00');

INSERT INTO Konobar_Smjena (Smjena_id, Konobar_id) VALUES
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 5),
(3, 6),
(4, 1),
(4, 2),
(5, 3),
(5, 4),
(6, 5),
(6, 6),
(7, 1),
(7, 2),
(8, 3),
(8, 4),
(9, 5),
(9, 6),
(10, 1),
(10, 2),
(11, 3),
(11, 4),
(12, 5),
(12, 6),
(13, 1),
(13, 2),
(14, 3),
(14, 4);

INSERT INTO Kuhar_Smjena (Smjena_id, Kuhar_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 1),
(7, 2),
(8, 3),
(9, 4),
(10, 5),
(11, 1),
(12, 2),
(13, 3),
(14, 4);

INSERT INTO Stol (Broj_sjedala) VALUES
(4),
(4),
(6),
(2),
(8),
(4),
(6);

INSERT INTO Rezervacija (Datum, Broj_osoba, Napomena, Ocjena_hrane, Ocjena_usluge, Gost_id, Stol_id, Konobar_id) VALUES
('2025-09-01', 4, 'Rođendanska proslava', 4.5, 5.0, 1, 1, 1),
('2025-09-01', 2, NULL, 4.0, 4.5, 2, 4, 2),
('2025-09-02', 6, 'Poslovni ručak', NULL, NULL, 3, 3, 3),
('2025-09-02', 3, NULL, 3.0, 4.0, 4, 2, 4),
('2025-09-02', 5, 'Rođendanska proslava', NULL, NULL, 5, 5, 5),
('2025-09-03', 4, 'Večera s prijateljima', 4.8, 4.9, 6, 6, 6),
('2025-09-03', 2, 'Romantična večera', 5.0, 5.0, 7, 4, 1),
('2025-09-04', 8, 'Obiteljski ručak', NULL, NULL, 8, 5, 2),
('2025-09-05', 3, NULL, NULL, NULL, 9, 3, 3),
('2025-09-06', 6, 'Obiteljska večera', NULL, NULL, 10, 7, 4),
('2025-09-07', 2, 'Poslovni sastanak', NULL, NULL, 11, 2, 5);

INSERT INTO Jelovnik (Naziv, Opis, Cijena, Kategorija) VALUES
('Pohani sir', 'Pohani sir s tartar umakom', 5.50, 'Predjelo'),
('Plata sireva', 'Mješavina sireva s orašastim plodovima i medom', 8.00, 'Predjelo'),
('Juha od rajčice', 'Kremasta juha od rajčice s bosiljkom', 3.50, 'Predjelo'),
('Pileći odrezak', 'Pileći odrezak s pomfritom', 9.50, 'Glavno jelo'),
('Pljeskavica', 'Pljeskavica u lepinji s pomfritom', 9.00, 'Glavno jelo'),
('Pizza Margherita', 'Pizza s rajčicom, sirom i bosiljkom', 8.00, 'Glavno jelo'),
('Pomfrit', 'Prženi krumpirići', 3.00, 'Prilog'),
('Riža', 'Kuhana riža', 2.50, 'Prilog'),
('Salata', 'Svježa zelena salata', 2.00, 'Prilog'),
('Cheesecake', 'Cheesecake s bobičastim voćem', 4.50, 'Desert'),
('Palačinke', 'Palačinke s džemom', 3.50, 'Desert'),
('Čokoladna torta', 'Čokoladna torta s voćem', 4.50, 'Desert'),
('Coca-Cola', 'Gazirano piće 0.5L', 3.00, 'Piće'),
('Sok od naranče', 'Svježe cijeđeni sok 0.3L', 3.50, 'Piće'),
('Voda', 'Prirodna voda 0.5L', 2.00, 'Piće');

INSERT INTO Narudzba (Status, Datum_vrijeme, Rezervacija_id) VALUES
('poslužena', '2025-09-01 19:30:00', 1),
('poslužena', '2025-09-01 20:15:00', 2),
('u_pripremi', '2025-09-02 13:00:00', 3),
('zaprimljena', '2025-09-02 13:15:00', 4),
('zaprimljena', '2025-09-02 13:20:00', 5),
('poslužena', '2025-09-03 20:00:00', 6),
('poslužena', '2025-09-03 21:00:00', 7),
('u_pripremi', '2025-09-04 14:00:00', 8),
('zaprimljena', '2025-09-05 18:00:00', 9),
('poslužena', '2025-09-06 19:00:00', 10),
('u_pripremi', '2025-09-07 20:00:00', 11);

INSERT INTO Narudzba_stavke (Kolicina, Jelo_id, Kuhar_id, Narudzba_id) VALUES
(2, 1, 1, 1),
(2, 2, 1, 1),
(1, 4, 1, 1),
(2, 5, 1, 1),
(2, 3, 2, 2),
(1, 4, 2, 2),
(3, 1, 3, 3),
(3, 4, 3, 3),
(2, 3, 4, 4),
(1, 4, 4, 4),
(4, 2, 5, 5),
(1, 5, 5, 5),
(2, 1, 1, 6),
(1, 4, 1, 6),
(2, 13, 1, 6),
(1, 2, 2, 7),
(1, 5, 2, 7),
(2, 14, 2, 7),
(3, 3, 3, 8),
(4, 6, 3, 8),
(8, 15, 3, 8),
(2, 10, 4, 9),
(2, 11, 5, 10),
(1, 14, 5, 10),
(1, 12, 2, 11),
(1, 6, 2, 11);

INSERT INTO Placanje (Iznos, Nacin_placanja, Rezervacija_id) VALUES
(200.00, 'kartica', 1),
(120.00, 'gotovina', 2),
(390.50, 'kartica', 3),
(140.00, 'gotovina', 4),
(503.50, 'kartica', 5),
(85.50, 'kartica', 6),
(45.00, 'gotovina', 7),
(120.00, 'kartica', 8),
(60.00, 'gotovina', 9),
(210.00, 'kartica', 10),
(75.00, 'gotovina', 11);



-- 5. 5 jednostavnih upita

-- ispis svih gostiju s hrvatskim brojem
SELECT *
FROM Gost
WHERE Kontakt LIKE '+385%';

-- ispis imena, prezimena i datuma rodenja svih konobara rodenih nakon 1989. godine
SELECT Ime, Prezime, Datum_rodenja
FROM Konobar
WHERE EXTRACT(YEAR FROM Datum_rodenja) > 1989;

-- ispis cijelog jelovnika (osim ID-a) sortiranog po cijeni (silazno)
SELECT Naziv, Opis, Cijena, Kategorija
FROM Jelovnik
ORDER BY Cijena DESC;

-- ispis svih narudzbi koje nisu posluzene
SELECT Narudzba_id 
FROM Narudzba 
WHERE Status != 'poslužena';

-- ispis imena i prezimena (u jednom stupcu) svih konobara cija sanitarna istice 2025. godine
SELECT Ime || ' ' || Prezime as "Ime i prezime"
FROM Konobar 
WHERE EXTRACT(YEAR FROM Istek_sanitarne) = 2025;



-- 6. 5 upita nad vise tablica

-- ispis svih rezervacija te njihovi konobari
SELECT r.Rezervacija_id, k.Ime, k.Prezime
FROM Rezervacija r
INNER JOIN Konobar k ON r.Konobar_id = k.Konobar_id;

-- ispis svih konobara i smjene koje rade
SELECT k.Ime, k.Prezime, s.Datum, s.Vrijeme_od, s.Vrijeme_do
FROM Konobar k
LEFT JOIN Konobar_Smjena ks ON k.Konobar_id = ks.Konobar_id
LEFT JOIN Smjena s ON ks.Smjena_id = s.Smjena_id;

-- ispis svih gostiju, njihovih rezervacija, konobara koji ih posluzuju te stolova 
SELECT g.Ime AS gost_ime, g.Prezime AS gost_prezime,
       r.Rezervacija_id, r.Datum,
       k.Ime AS konobar_ime, k.Prezime AS konobar_prezime,
       s.Stol_id, s.Broj_sjedala
FROM Gost g
INNER JOIN Rezervacija r ON g.Gost_id = r.Gost_id
INNER JOIN Konobar k ON r.Konobar_id = k.Konobar_id
INNER JOIN Stol s ON r.Stol_id = s.Stol_id
ORDER BY r.Datum;

-- ispis imena i prezimena konobara koji rade 2. smjenu te datum smjene
SELECT k.Ime, k.Prezime, s.Datum
FROM Konobar k
INNER JOIN Konobar_Smjena ks ON k.Konobar_id = ks.Konobar_id
INNER JOIN Smjena s ON ks.Smjena_id = s.Smjena_id
WHERE s.Vrijeme_od >= '16:00:00';

-- ispis svih rezervacija s karticnim placanjem, ime i prezime gosta te iznos placanja 
SELECT r.Rezervacija_id, g.Ime, g.Prezime, p.Iznos
FROM Rezervacija r
INNER JOIN Gost g ON r.Gost_id = g.Gost_id
INNER JOIN Placanje p ON r.Rezervacija_id = p.Rezervacija_id
WHERE p.Nacin_placanja = 'kartica';


-- 7. 5 upita koristeci agregirajuce funkcije

-- ispis maksimalnog broja po rezervaciji
SELECT MAX(Broj_osoba) AS max_osoba
FROM Rezervacija;

-- ispis broja narudzbi po statusu
SELECT Status, COUNT(Narudzba_id) AS broj_narudzbi
FROM Narudzba
GROUP BY Status;

-- ispis ukupne zarade po datumima
SELECT r.Datum, SUM(p.Iznos) AS ukupna_zarada
FROM Rezervacija r
INNER JOIN Placanje p ON r.Rezervacija_id = p.Rezervacija_id
GROUP BY r.Datum
ORDER BY r.Datum;

-- ispis prosjecne cijene jela po kategoriji (zaokruzena na 2 decimale)
SELECT Kategorija, ROUND(AVG(Cijena), 2) AS prosjek_cijena
FROM Jelovnik
GROUP BY Kategorija;

-- ispis ukupne kolicine jela pripremljena po kuharu
SELECT ku.Ime, ku.Prezime, SUM(ns.Kolicina) AS ukupno_jela
FROM Kuhar ku
INNER JOIN Narudzba_stavke ns ON ku.Kuhar_id = ns.Kuhar_id
GROUP BY ku.Ime, ku.Prezime;



-- 8. 5 upita koji koriste: podupite, ugniježdene upite ili skupovne operacije

-- ispis svih stavki na jelovniku koje su skuplje od prosjecne cijene svih stavki
SELECT Naziv, Cijena 
FROM Jelovnik 
WHERE Cijena > (SELECT AVG(Cijena) FROM Jelovnik);

-- ispis datuma smjena u kojima je radio kuhar s imenom Ivano
SELECT Datum 
FROM Smjena 
WHERE Smjena_id IN (SELECT Smjena_id FROM Kuhar_Smjena 
WHERE Kuhar_id IN (SELECT Kuhar_id FROM Kuhar WHERE Ime = 'Ivano'));

-- konobari cija je ocjena usluge iznadprosjecna
SELECT Ime, Prezime
FROM Konobar
WHERE Konobar_id IN (SELECT Konobar_id FROM Rezervacija 
GROUP BY Konobar_id HAVING AVG(Ocjena_usluge) > (SELECT AVG(Ocjena_usluge) FROM Rezervacija));

-- ispis najjeftinijeg jela iz svake kategorije
SELECT Kategorija, Naziv, Cijena 
FROM Jelovnik j1 
WHERE Cijena = (SELECT MIN(Cijena) FROM Jelovnik j2 WHERE j1.Kategorija = j2.Kategorija);

-- ispis popisa svih zaposlenika i njihove informacije
SELECT Ime, Prezime, Datum_rodenja, Istek_sanitarne, Kontakt, 'Kuhar' AS Pozicija 
FROM Kuhar
UNION
SELECT Ime, Prezime, Datum_rodenja, Istek_sanitarne, Kontakt, 'Konobar' AS Pozicija
FROM Konobar
ORDER BY Pozicija, Prezime, Ime;


--  9. zadana vrijednost na nekoliko atributa

-- ako ne upisemo status narudzbe, narudzba se smatra zaprimljenom
ALTER TABLE Narudzba 
ALTER COLUMN Status SET DEFAULT 'zaprimljena';

-- ako ne upisemo kolicinu neke stavke, smatra se da je narucena samo 1 
ALTER TABLE Narudzba_stavke 
ALTER COLUMN Kolicina SET DEFAULT 1;

-- ako ne upisemo nacin placanja, smatra se da je placeno gotovinom
ALTER TABLE Placanje 
ALTER COLUMN Nacin_placanja SET DEFAULT 'gotovina';



-- 10. nekoliko uvjeta

-- ako je unesen, status mora biti jedan od navedenih
ALTER TABLE Narudzba
ADD CONSTRAINT chk_status 
CHECK (Status IN ('zaprimljena', 'u_pripremi', 'poslužena', 'otkazana'));

-- ako je unesen, nacin placanja mora biti jedan od navedenih
ALTER TABLE Placanje
ADD CONSTRAINT chk_nacin_placanja 
CHECK (Nacin_placanja IN ('gotovina', 'kartica'));

-- kategorija jelovnika mora biti jedna od navedenih
ALTER TABLE Jelovnik
ADD CONSTRAINT chk_kategorija 
CHECK (Kategorija IN ('Predjelo', 'Glavno jelo', 'Prilog', 'Desert', 'Piće'));



-- 11. komentari na tablice unutar modela

COMMENT ON TABLE Gost IS 'Tablica za pohranu podataka o gostima restorana koja sadrži njihove osobne podatke.';
COMMENT ON TABLE Rezervacija IS 'Tablica za evidenciju rezervacija stolova koja povezuje goste, stolove i konobare.';
COMMENT ON TABLE Narudzba IS 'Tablica za evidenciju narudžbi koja sadrži status i vrijeme narudžbe.';

COMMENT ON COLUMN Narudzba.Status IS 'Praćenje tijeka narudžbe od zaprimanja do posluživanja.';
COMMENT ON COLUMN Rezervacija.Ocjena_hrane IS 'Služi za bilježenje povratnih informacija gostiju o kvaliteti hrane.';
COMMENT ON COLUMN Rezervacija.Ocjena_usluge IS 'Služi za bilježenje povratnih informacija gostiju o kvaliteti usluge.';



-- 12. neki od indexa

CREATE INDEX idx_gost_prezime ON Gost(Prezime);

CREATE INDEX idx_jelovnik_naziv ON Jelovnik(Naziv);

CREATE INDEX idx_rezervacija_datum ON Rezervacija(Datum);

CREATE INDEX idx_narudzba_rezervacija ON Narudzba(Rezervacija_id);



-- 13. Procedure 

-- unos novih gostiju u bazu
CREATE OR REPLACE PROCEDURE Unos_novog_gosta(
    u_ime IN VARCHAR,
    u_prezime IN VARCHAR,
    u_kontakt IN VARCHAR
)
LANGUAGE plpgsql
AS $$
DECLARE
    broj_postojecih INTEGER;
BEGIN
    SELECT COUNT(*) INTO broj_postojecih
    FROM Gost
    WHERE Kontakt = u_kontakt;

    IF broj_postojecih = 0 THEN
        INSERT INTO Gost (Ime, Prezime, Kontakt)
        VALUES (u_ime, u_prezime, u_kontakt);
    ELSE
        RAISE EXCEPTION 'Gost s ovim kontaktom već postoji u bazi.';
    END IF;
END;
$$;

CALL Unos_novog_gosta('Perica', 'Marić', '+385915554443');
SELECT * FROM Gost WHERE Ime = 'Perica' AND Prezime = 'Marić';

--CALL Unos_novog_gosta('Luka', 'Marković', '+385951234567');

-- promjena statusa narudzbe
CREATE OR REPLACE PROCEDURE Promjena_statusa_narudzbe(
    u_narudzba_id IN INTEGER,
    u_novi_status IN VARCHAR
)
LANGUAGE plpgsql
AS $$
DECLARE
    trenutni_status VARCHAR;
BEGIN
    SELECT Status INTO trenutni_status
    FROM Narudzba
    WHERE Narudzba_id = u_narudzba_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Narudžba s ID-jem % ne postoji.', u_narudzba_id;
    END IF;

    IF trenutni_status = 'poslužena' AND u_novi_status IN ('zaprimljena', 'u_pripremi') THEN
        RAISE EXCEPTION 'Status narudžbe ne može se vratiti u prethodno stanje.';
    END IF;

    UPDATE Narudzba
    SET Status = u_novi_status
    WHERE Narudzba_id = u_narudzba_id;
END;
$$;

CALL Promjena_statusa_narudzbe(3, 'poslužena');


--CALL Promjena_statusa_narudzbe(1, 'u_pripremi');


-- 14. Okidači

-- sprjecava unos rezervacije za vise osoba nego sto stol ima sjedala
CREATE OR REPLACE FUNCTION provjera_broja_osoba_func()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.Broj_osoba > (SELECT Broj_sjedala FROM Stol WHERE Stol_id = NEW.Stol_id) THEN
        RAISE EXCEPTION 'Broj osoba u rezervaciji ne može biti veći od broja sjedala na stolu.';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER provjera_broja_osoba
BEFORE INSERT OR UPDATE ON Rezervacija
FOR EACH ROW
EXECUTE FUNCTION provjera_broja_osoba_func();

INSERT INTO Rezervacija (Datum, Broj_osoba, Gost_id, Stol_id, Konobar_id) VALUES ('2025-11-11', 3, 1, 1, 1);

--INSERT INTO Rezervacija (Datum, Broj_osoba, Gost_id, Stol_id, Konobar_id) VALUES ('2025-11-12', 5, 1, 1, 1);


-- osigurava da se pri unosu ili azuriranju placanja ne unosi iznos manji od nule
CREATE OR REPLACE FUNCTION provjera_iznosa_placanja_func()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.Iznos <= 0 THEN
        RAISE EXCEPTION 'Iznos plaćanja ne može biti nula ili manji od nje.';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER provjera_iznosa_placanja
BEFORE INSERT OR UPDATE ON Placanje
FOR EACH ROW
EXECUTE FUNCTION provjera_iznosa_placanja_func();

INSERT INTO Placanje (Iznos, Nacin_placanja, Rezervacija_id) VALUES (150.00, 'kartica', 1);

--INSERT INTO Placanje (Iznos, Nacin_placanja, Rezervacija_id) VALUES (0.00, 'kartica', 2);