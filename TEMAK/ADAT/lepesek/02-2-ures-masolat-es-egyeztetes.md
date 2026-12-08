# 2. Üres másolat és egyeztetés

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../peldak/hozzaadas.md)

```sql
CREATE TABLE <cel> AS SELECT * FROM <forras> WHERE 1 = 0;
```

A csillag minden oszlopot kiválaszt. A mindig hamis feltétel miatt a cél üres lesz. PK és FK külön figyelmet igényel. A másolat létrehozása egyszeri DDL.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az oszlopokat kérem, az adatokat még nem.”

1. Ellenőrizd a forrás SELECT-listáját. A cél oszlopai ebből a listából származnak.
2. A mindig hamis szűrés nulla sorral hozza létre a táblát. Számított oszlopnak adj megfelelő nevet.
3. A célban nézd meg a nulla darabszámot és az oszloptípusokat. Az indexek és kulcsok meglétét külön kell vizsgálni.

---

[← 1. Egyszerre több sor](01-1-egyszerre-tobb-sor.md) · [Következő → 3. Csak hiányzó kulcs](03-3-csak-hianyzo-kulcs.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/hozzaadas.md)
