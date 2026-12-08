# 2. Hogyan lesz a feladatmondatból hibacsomag?

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Tervezés.** Minden hiba mellé írj három dolgot: milyen esemény váltja ki, milyen nevet használ a PL/SQL hívó, milyen kódot kap a kliens. A név, a szám és a kiírt magyarázat három külön érték.

- **Hiányzó adat.** A célzott egyrekordos keresés egyetlen sort sem ad. Döntsd el, hol alakítod át az Oracle beépített kivételét a feladatban kért alkalmazáshibává.
- **Érvénytelen adat.** Az objektum létezhet, de a kért új érték sért egy szabályt. A feltételt a módosítás előtt ellenőrizd.
- **Váratlan hiba.** Ez a fennmaradó hibák ága. A már felismert üzleti hiba saját kódjának meg kell érkeznie a hívóhoz.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/HALADO/peldak/naplo.md)

```sql
PRAGMA EXCEPTION_INIT(<kivetelnev>, <hibakod>);
```

A kivételnévhez előzőleg EXCEPTION deklaráció tartozik. A PRAGMA hozzárendeli a számot, de önmagában nem vált ki hibát. Ha másik programnak is hivatkoznia kell a névre, a csomag nyilvános részében legyen elérhető.

**Önellenőrzés.** Írd fel előre az egyes tesztek várt SQLCODE értékét. Ha két eltérő hibánál mindig ugyanaz az általános kód érkezik, vizsgáld át a kivételágak sorrendjét. [Hibakódok behelyettesítése](../../../TEMAK/FOGALMAK/behelyettesites.md#halado)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Külön kódot kapjon a hibás adat és a hiányzó rekord.”

1. Írj két próbát: egy hiányzó azonosítót és egy létező azonosítót érvénytelen bemenettel. Mindkét esethez rendeld hozzá az elvárt kódot.
2. A deklarált kivételhez kapcsolt számot egyeztesd a ténylegesen kiváltott hibával. A kezelők között a neve szerint felismert eset előzze meg az általános ágat.
3. A hívó oldalán ellenőrizd a kódot is. A konzolos szöveg helyessége mellett a hívás sikeres vagy hibás befejezése külön megfigyelés.

**Hasonló művelet korábbi lapon:** [PROBA3 / 2. Közös hibacsomag](../proba3/02-2-kozos-hibacsomag.md).

---

[← 1. Hogyan függ össze a kezdőérték, a trigger és a betöltés?](01-1-hogyan-fugg-ossze-a-kezdoertek-a-trigger-es-a-betoltes.md) · [Következő → 3. Zárolt módosítás · a négy futási út](03-3-zarolt-modositas-a-negy-futasi-ut.md) · a négy futási út](03-3-zarolt-modositas-a-negy-futasi-ut.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/naplo.md)
