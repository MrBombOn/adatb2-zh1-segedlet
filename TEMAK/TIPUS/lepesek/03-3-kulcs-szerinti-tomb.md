# 3. Kulcs szerinti tömb

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../TABLA/peldak/kulcs.md)

```sql
TYPE <nev> IS TABLE OF VARCHAR2(100) INDEX BY VARCHAR2(40);
```

A bal oldali típus a tárolt értéké, a jobb oldali a kulcsé. A tömböt tömb(kulcs) := érték alakban töltheted. FIRST adja az első kulcsot, NEXT(aktuális_kulcs) a következőt. A szöveges kulcsok közt ne számlálj egyesével.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Kulcsként szöveget használj.”

1. Írd fel külön a tömb kulcsának és értékének típusát. Számkulcs szöveggé alakításához gondoskodj következetes formáról.
2. Töltsd fel két nem szomszédos kulccsal és járd be FIRST, majd NEXT segítségével.
3. Az utolsó kulcs után a NEXT eredménye NULL. A kimenetben két elem között egy elválasztónak kell állnia.

**Hasonló művelet korábbi lapon:** [ZH2-POT / 3. Asszociatív tömb és OUT szöveg](../../../GYAKORLAS/ZH/zh2-pot/03-3-asszociativ-tomb-es-out-szoveg.md).

---

[← 2. Objektumok listája](02-2-objektumok-listaja.md) · [Következő → Objektumok és listák · feladatmondatok példákkal](../ertelmezes/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../TABLA/peldak/kulcs.md)
