# 4. Dinamikus lekérdezés két bemenettel

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Írd fel külön a szűrő szöveges és számszerű paraméterét, valamint a kimeneti mezők sorrendjét. A szövegben kötési helyeket használj. A beolvasott sor után csak sikeres FETCH esetén írj kimenetet.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/HALADO/peldak/kereso.md)

```sql
OPEN <kurzor> FOR <sql_szoveg> USING <ertekek>;
FETCH <kurzor> INTO <valtozok>;
```

A szövegben :1, :2 jelölheti az értékek helyét. A USING sorrendje egyezzen a helyekével. A FETCH célváltozóinak típusa és sorrendje a SELECT oszlopaihoz igazodik. Az utolsó olvasás után ellenőrizd a %NOTFOUND értékét, továbbá zárd le a kurzort siker- és hibaágon.

**Önellenőrzés.** Próbálj aposztrófot tartalmazó értéket és nulla találatot. Ha a megnyitás után hiba keletkezik, a kurzort akkor is zárd.

[Részletesen: Bind és több eredménysor](../../../TEMAK/HALADO/README.md#lepes-3) · [Értelmezési példa: „Paraméterezve, futás közben”](../../../TEMAK/HALADO/PELDAK.md#pelda-3)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az értéket futáskor add át.”

1. Készíts két rövid listát. Az elsőben a bindhelyekhez tartozó bemenetek, a másodikban a SELECT oszlopaihoz tartozó célváltozók legyenek.
2. Paraméterként add át az értékeket. Oszlop- vagy táblanevet az ellenőrzött szerkezetből válassz, mivel értékbind erre nem alkalmas.
3. Próbálj üres eredményt és aposztrófot tartalmazó keresett szöveget. A sikeres és hibás futások után vizsgáld a kurzor lezárását.

---

[← 3. Zárolt módosítás és továbbadott hiba](03-3-zarolt-modositas-es-tovabbadott-hiba.md) · [Következő → 5. Ütemezett állapotváltás és kézi próba](05-5-utemezett-allapotvaltas-es-kezi-proba.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/kereso.md)
