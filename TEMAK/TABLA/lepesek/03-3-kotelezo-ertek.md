# 3. Kötelező érték

[Vissza a START döntési pontjához](../../../START/02-tabla.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/kulcs.md)

```sql
<oszlop> <tipus> CONSTRAINT <nev> NOT NULL
```

Táblalétrehozáskor ez egy oszlop teljes definíciója. Utólag az ALTER TABLE ... MODIFY (...) alakba tedd az oszlop nevét és a kötelezőségi megszorítást. Próbálj üres értéket és egy ismétlődő értéket külön.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Kötelező és legalább ennyi karakter.”

1. Külön írd fel, elfogadható-e a hiány és mi a legrövidebb elfogadható megadott szöveg.
2. A kötelezőség és a LENGTH alapú ellenőrzés két eltérő hibát véd. A csupa szóköz további üzleti kérdés.
3. Minimum három esetén próbáld a NULL, AB és ABC értékeket. Az első a kötelezőséget, a második a hosszt próbálja.

---

[← 2. Kulcs vagy ellenőrzés](02-2-kulcs-vagy-ellenorzes.md) · [Következő → Táblatervezés · feladatmondatok példákkal](../ertelmezes/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kulcs.md)
