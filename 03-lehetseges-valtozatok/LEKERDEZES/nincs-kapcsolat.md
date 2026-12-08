# Csak azok, akikhez egyetlen megfelelő esemény sem tartozik

[Kezdőlap](../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

A „nincs mérés” és a „nincs hibás mérés” két külön halmaz. Az utóbbihoz a gyermek eseménytípusát is a létezésvizsgálat belsejében ellenőrizd.

## Melyik szintaxist keresd?

```sql
NOT EXISTS (<kapcsolt_lekerdezes>)
```

A belső keresés az aktuális szülő kulcsára hivatkozzon. Kapcsolat nélkül az egész tábla eseményeiről döntene. A NOT IN változatnál a belső eredmény NULL értéke ismeretlenné teheti a feltételt.

## Milyen eredményt vársz?

A-nak csak jó eseménye van, B-nek hibás is, C-nek semmilyen. A „nincs hibás” feltételhez A és C tartozik.

[Alapfogalmak és helyőrzők](../../LEKERDEZES/README.md)
