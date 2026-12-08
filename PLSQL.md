# PL/SQL programok

[Vissza](README.md) · [Futtatás](KORNYEZET.md) · [Haladó témák](HALADO.md)

Az SQL azt írja le, milyen adat kell. A PL/SQL-ben változó, elágazás, ciklus és adatbázisba mentett program is lehet. Névtelen blokkban a `DECLARE` a változók helye, `BEGIN` a végrehajtás, `EXCEPTION` a futási hibák kezelése, `END;` zár. `:=` értékadás, `=` összehasonlítás. `%TYPE` oszlop adattípusát követi, `%ROWTYPE` teljes sor mezőit adja. Elágazás `IF ... THEN ... ELSIF ... THEN ... ELSE ... END IF;`. `FOR i IN 1 .. n LOOP ... END LOOP;` ismert határokhoz, `WHILE ... LOOP` feltételes ismétléshez.

## Függvény eljárás kivétel

1. Írd le bemenetként az `IN` értékeket, kimenetként a függvény `RETURN` értékét vagy az eljárás `OUT` változóit. `IN OUT` esetén érkezik és változhat ugyanaz a változó. A `DBMS_OUTPUT` szöveg a kliensnek.
2. A `SELECT ... INTO ...` pontosan egy sort vár. Üresnél `NO_DATA_FOUND`, több sornál `TOO_MANY_ROWS`. Egy egyszerű `COUNT(*)` eredménye egy sor akkor is, ha a szűrés üres. NULL eredményű `SUM` esetén vizsgáld meg, hogy kell-e 0-ra cserélni.
3. A függvény minden normál és kezelt útján legyen visszatérési érték. Eljárásnál minden normál ág állítsa be a kért OUT értékeket. A feladat szerinti kódot, szöveget vagy kivételt add. Határtesztként legyen nulla, egy, több és küszöbértékkel egyenlő eset.

~~~sql
CREATE OR REPLACE FUNCTION <fnev>(p_id IN <tabla>.<kulcs>%TYPE)
  RETURN NUMBER IS
  v_ertek NUMBER;
BEGIN
  SELECT t.<ertek> INTO v_ertek FROM <tabla> t WHERE t.<kulcs> = p_id;
  RETURN v_ertek;
EXCEPTION
  WHEN NO_DATA_FOUND THEN RETURN <hiany_kod>;
  WHEN TOO_MANY_ROWS THEN RETURN <tobb_kod>;
END;
/
~~~

Eljárásfej váz: `CREATE OR REPLACE PROCEDURE <pnev>(p_id IN NUMBER, p_uzenet OUT VARCHAR2) IS`. A tesztblokkban deklarálj elég hosszú `VARCHAR2` változót, add át az OUT helyén, és külön írd ki. Hívható pozíció szerint vagy névvel, például `p_id => v_id`. A `NOCOPY` csak fordítói kérés, kivételnél a paraméter módosulhat.

## Kurzor és csomag

A kurzor eredménysorokat ad egymás után. A `CURSOR c(p_id NUMBER) IS SELECT ...` explicit deklaráció után a `FOR r IN c(v_id) LOOP` megnyit, olvas és lezár automatikusan. A `FOR r IN (SELECT ...) LOOP` ugyanezt teszi névtelen lekérdezéssel. Kézi lépések `OPEN`, `FETCH ... INTO`, `EXIT WHEN c%NOTFOUND`, feldolgozás, `CLOSE`. Üres eredményre a kurzoros FOR nulla iterációt végez. Számold ki vagy fűzd össze az adatot a kimeneti elvárás szerint, és adj aliasokat a számított mezőknek.

**Csomag sorrendje.** Előbb `CREATE OR REPLACE PACKAGE` fejléc, utána `PACKAGE BODY` törzs. A fejlécben szereplő programelemek a hívók számára elérhetők. A törzsben deklarált változó privát. A törzs utolsó, opcionális `BEGIN` blokkja a csomag első használatakor munkamenetenként inicializál. A fejléc és törzs aláírása egyezzen.

~~~sql
CREATE OR REPLACE PACKAGE <csomag> AS
  FUNCTION <fnev>(p_ertek IN NUMBER) RETURN NUMBER;
END <csomag>;
/
CREATE OR REPLACE PACKAGE BODY <csomag> AS
  g_alap NUMBER;
  FUNCTION <fnev>(p_ertek IN NUMBER) RETURN NUMBER IS
  BEGIN
    RETURN NVL(p_ertek, g_alap);
  END <fnev>;
BEGIN
  g_alap := <kezdoertek>;
END <csomag>;
/
~~~

Gyakorláskor külön fordítsd a két egységet. Ellenőrizd a `USER_ERRORS` nézetet. Kívülről a hívás `<csomag>.<fnev>(...)`. Adatmódosító eljárást teszthez névtelen blokkban hívj, és a tranzakciót tudatosan zárd.

## Objektumok és kollekciók

**Sorrend.** Objektumfejléc → type body a saját konstruktorhoz → séma szintű lista → függvény → teszt. Attribútumhoz SQL-típus kell. Az Oracle alapértelmezett konstruktora minden attribútumot vár. Saját konstruktorral kevesebb paraméterből állíthatsz elő egy példányt. A `RETURN SELF AS RESULT` záradék a deklarációba és a body-ba is kell. A törzsben `RETURN;` adja vissza a létrehozott objektumot.

~~~sql
CREATE OR REPLACE TYPE <tipus> AS OBJECT (
  cimke VARCHAR2(80),
  ertek NUMBER,
  CONSTRUCTOR FUNCTION <tipus>(p_cimke VARCHAR2) RETURN SELF AS RESULT
);
/
CREATE OR REPLACE TYPE BODY <tipus> AS
  CONSTRUCTOR FUNCTION <tipus>(p_cimke VARCHAR2) RETURN SELF AS RESULT IS
  BEGIN
    SELF.cimke := p_cimke;
    SELF.ertek := <alapertek>;
    RETURN;
  END;
END;
/
CREATE OR REPLACE TYPE <lista> AS TABLE OF <tipus>;
/
~~~

Nullaparaméteres konstruktor esetén a fejléc és a törzs ne tartalmazzon formális paraméterlistát. A példány hívása `<tipus>()`. Üres, bejárható nested table `v_lista <lista> := <lista>();`. Elemenként `v_lista.EXTEND;` után `v_lista(v_lista.LAST) := <tipus>(...);`. Tömegesen `SELECT <tipus>(...) BULK COLLECT INTO v_lista FROM ...`. A nulla forrássor üres kollekciót ad. Ha a feladat hiányzó szülőnél egy jelzőobjektumot kér, a szülő létét külön ellenőrizd, mert a létező, de gyerek nélküli szülő és a hiányzó szülő két külön eset.

**Asszociatív tömb.** PL/SQL deklaráció `TYPE t_map IS TABLE OF VARCHAR2(100) INDEX BY VARCHAR2(40);` és `v_map t_map;`. Töltés `v_map(TO_CHAR(<id>)) := <szoveg>;`. Bejárás `k := v_map.FIRST;`, `WHILE k IS NOT NULL LOOP`, `v_map(k)`, `k := v_map.NEXT(k);`. Szöveges kulcsok sorrendje az NLS beállítástól is függ. Elválasztót az elemek közé tegyél. A VARRAY felső elemszámhatáros. A nested table-ben törlés után lehetnek lyukak, ezért ilyen esetben `FIRST/NEXT` vagy `EXISTS` kell.

**További fogalmak.** Lokális `RECORD` és `%ROWTYPE` PL/SQL sorstruktúra. SQL-ben típus tárolásához sémaobjektum kell. SQL objektumtípus öröklése `NOT FINAL` szülővel és `UNDER` altípussal. CLOB nagy szöveghez való. `DBMS_LOB.GETLENGTH` méret, `DBMS_LOB.SUBSTR` rövid olvasás, ideiglenes LOB-ot a használat után szabadíts fel.

[Oracle 11gR2 PL/SQL Language Reference](https://docs.oracle.com/cd/E11882_01/appdev.112/e25519/toc.htm) · [Oracle Object-Relational Developer’s Guide](https://docs.oracle.com/cd/E11882_01/appdev.112/e11822/toc.htm)
