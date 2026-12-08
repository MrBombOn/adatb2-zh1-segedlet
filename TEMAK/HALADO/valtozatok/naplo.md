# Autonóm hibanapló visszagörgetett módosításnál

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza a változatokhoz](README.md)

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

[Alapfogalmak és helyőrzők](../README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Maradjon meg a hiba nyoma a fő tranzakció visszavonása után.”

1. Külön írd fel az üzleti változást és a naplóbejegyzést.
2. Az autonóm napló saját tranzakciójában kezeld a naplóírás lezárását.
3. A fő tranzakció visszavonása után új kapcsolatból kérdezd le külön az üzleti sort és a naplót.

---

[← HALADO · további változatok](README.md) · [Következő → Futásig ismeretlen oszlopszerkezet](dinamikus-alak.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/naplo.md)
