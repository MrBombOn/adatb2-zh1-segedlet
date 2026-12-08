# Függvény eljárás kivétel

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../../FOGALMAK/PLSQL/README.md)

1. Írd le bemenetként az `IN` értékeket, kimenetként a függvény `RETURN` értékét vagy az eljárás `OUT` változóit. `IN OUT` esetén érkezik és változhat ugyanaz a változó. A `DBMS_OUTPUT` szöveg a kliensnek.
2. A `SELECT ... INTO ...` pontosan egy sort vár. Üresnél `NO_DATA_FOUND`, több sornál `TOO_MANY_ROWS`. Egy egyszerű `COUNT(*)` eredménye egy sor akkor is, ha a szűrés üres. NULL eredményű `SUM` esetén vizsgáld meg, hogy kell-e 0-ra cserélni.
3. A függvény minden normál és kezelt útján legyen visszatérési érték. Eljárásnál minden normál ág állítsa be a kért OUT értékeket. A feladat szerinti kódot, szöveget vagy kivételt add. Határtesztként legyen nulla, egy, több és küszöbértékkel egyenlő eset.

A függvény fejléce `FUNCTION <név>(p_id IN <típus>) RETURN NUMBER`. Egy érték kiolvasása `SELECT <oszlop> INTO <változó> FROM <tábla> WHERE <feltétel>`. A hibakezelő ág alakja `WHEN <kivétel> THEN RETURN <eredmény>;`.

Eljárásfej váz: `CREATE OR REPLACE PROCEDURE <pnev>(p_id IN NUMBER, p_uzenet OUT VARCHAR2) IS`. A tesztblokkban deklarálj elég hosszú `VARCHAR2` változót, add át az OUT helyén, és külön írd ki. Hívható pozíció szerint vagy névvel, például `p_id => v_id`. A `NOCOPY` csak fordítói kérés, kivételnél a paraméter módosulhat.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Külön kódot kapjon a hibás adat és a hiányzó rekord.”

1. Írj két próbát: egy hiányzó azonosítót és egy létező azonosítót érvénytelen bemenettel. Mindkét esethez rendeld hozzá az elvárt kódot.
2. A deklarált kivételhez kapcsolt számot egyeztesd a ténylegesen kiváltott hibával. A kezelők között a neve szerint felismert eset előzze meg az általános ágat.
3. A hívó oldalán ellenőrizd a kódot is. A konzolos szöveg helyessége mellett a hívás sikeres vagy hibás befejezése külön megfigyelés.

**Hasonló művelet korábbi lapon:** [PROBA3 / 2. Közös hibacsomag](../../../GYAKORLAS/ZH/proba3/02-2-kozos-hibacsomag.md).

---

[← PL/SQL programok](../../FOGALMAK/PLSQL/README.md) · [Következő → Kurzor és csomag](02-kurzor-es-csomag.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
