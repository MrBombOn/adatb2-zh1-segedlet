# Autonóm hibanapló visszagörgetett módosításnál

[Kezdőlap](../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

Külön írd fel az üzleti sort és a hibáról készült bejegyzést. Az ügylet sikertelenségekor a napló megőrzése külön tranzakciós döntés.

## Melyik szintaxist keresd?

```sql
PRAGMA AUTONOMOUS_TRANSACTION;
```

Önálló naplózó rutin deklarációs részébe kerülhet. A rutin a saját tranzakcióját zárja le. A hívó által már zárolt sor módosítása itt várakozást vagy deadlockot okozhat. Naplózás után az eredeti hibát a hívó elvárása szerint add tovább.

## Milyen eredményt vársz?

A fő tranzakció módosít egy sort, a napló saját rekordját commitolja, majd a fő tranzakció rollbackel. A naplóbejegyzés megmaradhat, az üzleti módosítás visszavonódik.

[Alapfogalmak és helyőrzők](../../HALADO/README.md)
