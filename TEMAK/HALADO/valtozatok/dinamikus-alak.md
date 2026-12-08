# Futásig ismeretlen oszlopszerkezet

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

A feladat változtatható értéket vagy változtatható kimeneti szerkezetet kérhet. A név szerint és típus szerint is ismeretlen kimenethez oszlopleírásra és a típusok szerinti kiolvasásra lehet szükség.

## Melyik szintaxist keresd?

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../GYAKORLAS/kozos-pelda.md)

```sql
DBMS_SQL.DESCRIBE_COLUMNS(<kurzor>, <darab>, <leiras>)
```

Előbb nyisd és parse-old a kurzort. Az oszlopleírás alapján készítsd elő a DEFINE_COLUMN hívásokat. Az EXECUTE után soronként FETCH_ROWS, majd COLUMN_VALUE olvas. Hiba esetén csak a még nyitott kurzort zárd.

## Milyen eredményt vársz?

Egy számot és egy dátumot tartalmazó vetületet cserélj fel. A kiolvasás helyét és típusát az új leírás igazítsa. A megjelenítés szöveges formázása a típushelyes olvasás után következik.

[Alapfogalmak és helyőrzők](../README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Előre nem ismert az eredmény oszlopainak típusa.”

1. A parse után olvasd ki az oszlopok darabszámát és leírását.
2. A leírt típus alapján készítsd elő a fogadó értéket és a DEFINE_COLUMN hívást.
3. Felcserélt oszlopsorrenddel is ellenőrizd a típusokat és a kiolvasást, majd a kurzor lezárását.

---

[← Autonóm hibanapló visszagörgetett módosításnál](naplo.md) · [Következő → TABLA · további változatok](../../TABLA/valtozatok/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
