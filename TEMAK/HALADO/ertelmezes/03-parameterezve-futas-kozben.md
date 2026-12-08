# „Paraméterezve, futás közben”

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

A feladat bemenete érték vagy adatbázis-azonosító lehet. Szűrésnél a státusz és egy összeghatár érték. A SQL szövegbe a bind helyét írod, a tényleges adatot a USING listába teszed.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/modositas.md)

```sql
OPEN <kurzor> FOR <sql_szoveg> USING <elso_ertek>, <masodik_ertek>;
```

**A kódrészlet olvasása.** Az első bindhez az első megadott érték tartozik. A FETCH célváltozói ezzel szemben a kimeneti oszlopok sorrendjét követik. Írj két külön listát a kétféle sorrendhez.

**Próbáld ki.** Próbálj olyan bemenetet, ahol az első szűrő több sort talál, de a második egyet sem. Ekkor nulla kimeneti sort vársz, sikeresen lezárt kurzorral.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az értéket futáskor add át.”

1. Készíts két rövid listát. Az elsőben a bindhelyekhez tartozó bemenetek, a másodikban a SELECT oszlopaihoz tartozó célváltozók legyenek.
2. Paraméterként add át az értékeket. Oszlop- vagy táblanevet az ellenőrzött szerkezetből válassz, mivel értékbind erre nem alkalmas.
3. Próbálj üres eredményt és aposztrófot tartalmazó keresett szöveget. A sikeres és hibás futások után vizsgáld a kurzor lezárását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 4. Dinamikus lekérdezés két bemenettel](../../../GYAKORLAS/ZH/proba3/04-4-dinamikus-lekerdezes-ket-bemenettel.md).

---

[← „Más tranzakció ne módosíthassa” és „dobd tovább”](02-mas-tranzakcio-ne-modosithassa-es-dobd-tovabb.md) · [Következő → „Ütemezve” és „kézzel is indítható”](04-utemezve-es-kezzel-is-indithato.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/modositas.md)
