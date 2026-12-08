# Objektumok és kollekciók

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../../FOGALMAK/PLSQL/README.md)

**Sorrend.** Objektumfejléc → type body a saját konstruktorhoz → séma szintű lista → függvény → teszt. Attribútumhoz SQL-típus kell. Az Oracle alapértelmezett konstruktora minden attribútumot vár. Saját konstruktorral kevesebb paraméterből állíthatsz elő egy példányt. A `RETURN SELF AS RESULT` záradék a deklarációba és a body-ba is kell. A törzsben `RETURN;` adja vissza a létrehozott objektumot.

Attribútum deklarációja `<név> VARCHAR2(<hossz>)`. Saját konstruktor fejléce `CONSTRUCTOR FUNCTION <típus>(p_adat VARCHAR2) RETURN SELF AS RESULT`. Attribútum beállítása `SELF.<attribútum> := <érték>;`. A lista elemének típusa az `AS TABLE OF <elemtípus>` részbe kerül.

Nullaparaméteres konstruktor esetén a fejléc és a törzs ne tartalmazzon formális paraméterlistát. A példány hívása `<tipus>()`. Üres, bejárható nested table `v_lista <lista> := <lista>();`. Elemenként `v_lista.EXTEND;` után `v_lista(v_lista.LAST) := <tipus>(...);`. Tömegesen `SELECT <tipus>(...) BULK COLLECT INTO v_lista FROM ...`. A nulla forrássor üres kollekciót ad. Ha a feladat hiányzó szülőnél egy jelzőobjektumot kér, a szülő létét külön ellenőrizd, mert a létező, de gyerek nélküli szülő és a hiányzó szülő két külön eset.

**Asszociatív tömb.** PL/SQL deklaráció `TYPE t_map IS TABLE OF VARCHAR2(100) INDEX BY VARCHAR2(40);` és `v_map t_map;`. Töltés `v_map(TO_CHAR(<id>)) := <szoveg>;`. Bejárás `k := v_map.FIRST;`, `WHILE k IS NOT NULL LOOP`, `v_map(k)`, `k := v_map.NEXT(k);`. Szöveges kulcsok sorrendje az NLS beállítástól is függ. Elválasztót az elemek közé tegyél. A VARRAY felső elemszámhatáros. A nested table-ben törlés után lehetnek lyukak, ezért ilyen esetben `FIRST/NEXT` vagy `EXISTS` kell.

**További fogalmak.** Lokális `RECORD` és `%ROWTYPE` PL/SQL sorstruktúra. SQL-ben típus tárolásához sémaobjektum kell. SQL objektumtípus öröklése `NOT FINAL` szülővel és `UNDER` altípussal. CLOB nagy szöveghez való. `DBMS_LOB.GETLENGTH` méret, `DBMS_LOB.SUBSTR` rövid olvasás, ideiglenes LOB-ot a használat után szabadíts fel.

[Oracle 11gR2 PL/SQL Language Reference](https://docs.oracle.com/cd/E11882_01/appdev.112/e25519/toc.htm) · [Oracle Object-Relational Developer’s Guide](https://docs.oracle.com/cd/E11882_01/appdev.112/e11822/toc.htm)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy vagy több rekordot objektumlistában adj vissza.”

1. Határozd meg egyetlen elem típusát. Egy forrássor kerüljön egy megfelelő típusú listaelembe.
2. Üres eredményre külön írd fel, inicializált üres listát, NULL-t vagy jelzőelemet kérnek-e. A lista darabszáma ezt megkülönbözteti.
3. Próbálj két különböző mezőértékű rekordot. Ellenőrizd a lista hosszát, majd mindkét elem mezőit is.

**Hasonló művelet korábbi lapon:** [ZH2 / 2. Dolgozóhoz tartozó objektumlista](../../../GYAKORLAS/ZH/zh2/02-2-dolgozohoz-tartozo-objektumlista.md) · [ZH2-POT / 2. Hiányzó szülő és üres lista](../../../GYAKORLAS/ZH/zh2-pot/02-2-hianyzo-szulo-es-ures-lista.md).

---

[← Kurzor és csomag](../../PROGRAM/fogalmak/02-kurzor-es-csomag.md) · [Következő → Haladó Oracle 11g](../../FOGALMAK/HALADO/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/objektum.md)
