# PL/SQL programok

[Vissza](README.md) · [Futtatás](KORNYEZET.md) · [Haladó témák](HALADO.md)

Az SQL azt írja le, milyen adat kell. A PL/SQL-ben változó, elágazás, ciklus és adatbázisba mentett program is lehet. Névtelen blokkban a `DECLARE` a változók helye, `BEGIN` a végrehajtás, `EXCEPTION` a futási hibák kezelése, `END;` zár. `:=` értékadás, `=` összehasonlítás. `%TYPE` oszlop adattípusát követi, `%ROWTYPE` teljes sor mezőit adja. Elágazás `IF ... THEN ... ELSIF ... THEN ... ELSE ... END IF;`. `FOR i IN 1 .. n LOOP ... END LOOP;` ismert határokhoz, `WHILE ... LOOP` feltételes ismétléshez.

## Függvény eljárás kivétel

1. Írd le bemenetként az `IN` értékeket, kimenetként a függvény `RETURN` értékét vagy az eljárás `OUT` változóit. `IN OUT` esetén érkezik és változhat ugyanaz a változó. A `DBMS_OUTPUT` szöveg a kliensnek.
2. A `SELECT ... INTO ...` pontosan egy sort vár. Üresnél `NO_DATA_FOUND`, több sornál `TOO_MANY_ROWS`. Egy egyszerű `COUNT(*)` eredménye egy sor akkor is, ha a szűrés üres. NULL eredményű `SUM` esetén vizsgáld meg, hogy kell-e 0-ra cserélni.
3. A függvény minden normál és kezelt útján legyen visszatérési érték. Eljárásnál minden normál ág állítsa be a kért OUT értékeket. A feladat szerinti kódot, szöveget vagy kivételt add. Határtesztként legyen nulla, egy, több és küszöbértékkel egyenlő eset.

A függvény fejléce `FUNCTION <név>(p_id IN <típus>) RETURN NUMBER`. Egy érték kiolvasása `SELECT <oszlop> INTO <változó> FROM <tábla> WHERE <feltétel>`. A hibakezelő ág alakja `WHEN <kivétel> THEN RETURN <eredmény>;`.

Eljárásfej váz: `CREATE OR REPLACE PROCEDURE <pnev>(p_id IN NUMBER, p_uzenet OUT VARCHAR2) IS`. A tesztblokkban deklarálj elég hosszú `VARCHAR2` változót, add át az OUT helyén, és külön írd ki. Hívható pozíció szerint vagy névvel, például `p_id => v_id`. A `NOCOPY` csak fordítói kérés, kivételnél a paraméter módosulhat.

## Kurzor és csomag

A kurzor eredménysorokat ad egymás után. A `CURSOR c(p_id NUMBER) IS SELECT ...` explicit deklaráció után a `FOR r IN c(v_id) LOOP` megnyit, olvas és lezár automatikusan. A `FOR r IN (SELECT ...) LOOP` ugyanezt teszi névtelen lekérdezéssel. Kézi lépések `OPEN`, `FETCH ... INTO`, `EXIT WHEN c%NOTFOUND`, feldolgozás, `CLOSE`. Üres eredményre a kurzoros FOR nulla iterációt végez. Számold ki vagy fűzd össze az adatot a kimeneti elvárás szerint, és adj aliasokat a számított mezőknek.

**Csomag sorrendje.** Előbb `CREATE OR REPLACE PACKAGE` fejléc, utána `PACKAGE BODY` törzs. A fejlécben szereplő programelemek a hívók számára elérhetők. A törzsben deklarált változó privát. A törzs utolsó, opcionális `BEGIN` blokkja a csomag első használatakor munkamenetenként inicializál. A fejléc és törzs aláírása egyezzen.

A nyilvános fejléc kezdete `CREATE OR REPLACE PACKAGE <név> AS`. A törzs kezdete `CREATE OR REPLACE PACKAGE BODY <név> AS`. A privát állapot deklarációja a törzsben, az induló értékadás a törzs záró inicializáló részében legyen.

Gyakorláskor külön fordítsd a két egységet. Ellenőrizd a `USER_ERRORS` nézetet. Kívülről a hívás `<csomag>.<fnev>(...)`. Adatmódosító eljárást teszthez névtelen blokkban hívj, és a tranzakciót tudatosan zárd.

## Objektumok és kollekciók

**Sorrend.** Objektumfejléc → type body a saját konstruktorhoz → séma szintű lista → függvény → teszt. Attribútumhoz SQL-típus kell. Az Oracle alapértelmezett konstruktora minden attribútumot vár. Saját konstruktorral kevesebb paraméterből állíthatsz elő egy példányt. A `RETURN SELF AS RESULT` záradék a deklarációba és a body-ba is kell. A törzsben `RETURN;` adja vissza a létrehozott objektumot.

Attribútum deklarációja `<név> VARCHAR2(<hossz>)`. Saját konstruktor fejléce `CONSTRUCTOR FUNCTION <típus>(p_adat VARCHAR2) RETURN SELF AS RESULT`. Attribútum beállítása `SELF.<attribútum> := <érték>;`. A lista elemének típusa az `AS TABLE OF <elemtípus>` részbe kerül.

Nullaparaméteres konstruktor esetén a fejléc és a törzs ne tartalmazzon formális paraméterlistát. A példány hívása `<tipus>()`. Üres, bejárható nested table `v_lista <lista> := <lista>();`. Elemenként `v_lista.EXTEND;` után `v_lista(v_lista.LAST) := <tipus>(...);`. Tömegesen `SELECT <tipus>(...) BULK COLLECT INTO v_lista FROM ...`. A nulla forrássor üres kollekciót ad. Ha a feladat hiányzó szülőnél egy jelzőobjektumot kér, a szülő létét külön ellenőrizd, mert a létező, de gyerek nélküli szülő és a hiányzó szülő két külön eset.

**Asszociatív tömb.** PL/SQL deklaráció `TYPE t_map IS TABLE OF VARCHAR2(100) INDEX BY VARCHAR2(40);` és `v_map t_map;`. Töltés `v_map(TO_CHAR(<id>)) := <szoveg>;`. Bejárás `k := v_map.FIRST;`, `WHILE k IS NOT NULL LOOP`, `v_map(k)`, `k := v_map.NEXT(k);`. Szöveges kulcsok sorrendje az NLS beállítástól is függ. Elválasztót az elemek közé tegyél. A VARRAY felső elemszámhatáros. A nested table-ben törlés után lehetnek lyukak, ezért ilyen esetben `FIRST/NEXT` vagy `EXISTS` kell.

**További fogalmak.** Lokális `RECORD` és `%ROWTYPE` PL/SQL sorstruktúra. SQL-ben típus tárolásához sémaobjektum kell. SQL objektumtípus öröklése `NOT FINAL` szülővel és `UNDER` altípussal. CLOB nagy szöveghez való. `DBMS_LOB.GETLENGTH` méret, `DBMS_LOB.SUBSTR` rövid olvasás, ideiglenes LOB-ot a használat után szabadíts fel.

[Oracle 11gR2 PL/SQL Language Reference](https://docs.oracle.com/cd/E11882_01/appdev.112/e25519/toc.htm) · [Oracle Object-Relational Developer’s Guide](https://docs.oracle.com/cd/E11882_01/appdev.112/e11822/toc.htm)
