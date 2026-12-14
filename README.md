# Baza podataka za restoran

Seminarski rad iz kolegija Moderni sustavi baza podataka, Fakultet primijenjene matematike i informatike, Osijek, 2025.

Autorica: Mia Macan

## Sadržaj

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
