# 3. Bind és több eredménysor

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/kereso.md)

```sql
OPEN <kurzor> FOR <sql_szoveg> USING <ertekek>;
FETCH <kurzor> INTO <valtozok>;
```

A szövegben :1, :2 jelölheti az értékek helyét. A USING sorrendje egyezzen a helyekével. A FETCH célváltozóinak típusa és sorrendje a SELECT oszlopaihoz igazodik. Az utolsó olvasás után ellenőrizd a %NOTFOUND értékét, továbbá zárd le a kurzort siker- és hibaágon.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az értéket futáskor add át.”

1. Készíts két rövid listát. Az elsőben a bindhelyekhez tartozó bemenetek, a másodikban a SELECT oszlopaihoz tartozó célváltozók legyenek.
2. Paraméterként add át az értékeket. Oszlop- vagy táblanevet az ellenőrzött szerkezetből válassz, mivel értékbind erre nem alkalmas.
3. Próbálj üres eredményt és aposztrófot tartalmazó keresett szöveget. A sikeres és hibás futások után vizsgáld a kurzor lezárását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 4. Dinamikus lekérdezés két bemenettel](../../../GYAKORLAS/ZH/proba3/04-4-dinamikus-lekerdezes-ket-bemenettel.md).

---

[← 2. Zárolás és hiba](02-2-zarolas-es-hiba.md) · [Következő → 4. Ütemező](04-4-utemezo.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kereso.md)
