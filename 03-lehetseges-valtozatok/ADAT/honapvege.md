# Teljes hónap, időponttal tárolt dátumok

[Kezdőlap](../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

Az utolsó napon délután is lehet esemény. A zárónap éjféli időpontjánál végződő BETWEEN ezeket elhagyja.

## Melyik szintaxist keresd?

```sql
<nap> >= <kezdet> AND <nap> < ADD_MONTHS(<kezdet>, 1)
```

A kezdet legyen a hónap első napja éjfélkor. A következő hónap első pillanata kizáró felső határ. Ha konkrét intervallumot adnak, az eredeti szöveg inkluzív vagy exkluzív határa alapján válassz operátort.

## Milyen eredményt vársz?

Április 30. 23:59:59 még bekerül, május 1. 00:00:00 már a következő hónapé. A NULL időpontot külön kezeld, ha a feladat azt is kéri.

[Alapfogalmak és helyőrzők](../../ADAT/README.md)
