# Baza podataka za restoran

Seminarski rad iz kolegija Moderni sustavi baza podataka, Fakultet primijenjene matematike i informatike, Osijek, 2025.

Autorica: Mia Macan

---

## Sadržaj

- [O projektu](#o-projektu)
- [Struktura repozitorija](#struktura-repozitorija)
- [Model](#model)
- [Pokretanje](#pokretanje)

---

## O projektu

Baza podataka u PostgreSQL-u koja prati poslovanje restorana: goste i rezervacije, stolove, zaposlenike i njihove smjene, jelovnik, narudžbe i plaćanja. Gosti mogu ocijeniti hranu i uslugu, a procedure i okidači provjeravaju unose (npr. broj osoba ne smije biti veći od broja sjedala za stolom).

## Struktura repozitorija

| Datoteka | Opis |
| --- | --- |
| `restoran.sql` | SQL skripta: tablice, podaci, upiti, ograničenja, komentari, indeksi, procedure i okidači |
| `seminarski_rad.pdf` | Seminarski rad s MEV i relacijskim modelom |

## Model

12 tablica: `Gost`, `Konobar`, `Kuhar`, `Smjena`, `Konobar_Smjena`, `Kuhar_Smjena`, `Stol`, `Rezervacija`, `Jelovnik`, `Narudzba`, `Narudzba_stavke`, `Placanje`.

## Pokretanje

Potreban je PostgreSQL 14 ili noviji.

```bash
createdb restoran
psql -d restoran -f restoran.sql
```

Skripta na početku briše postojeće tablice istih naziva.
