# Objektum, konstruktor és objektumlista egyben

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

**Mikor nyisd meg?** A feladat egyszerre több összetartozó mezőt ad vissza, saját típust kér, esetleg rövidebb konstruktorral. Egy objektum egy elemet jelöl. A TABLE OF ilyen elemekből tetszőleges darabszámot tarthat. Az alábbi önálló példa üres gyakorlósémában futtatható CREATE TYPE jogosultsággal.

~~~sql
CREATE TYPE eg_pont AS OBJECT (
  x NUMBER, y NUMBER,
  CONSTRUCTOR FUNCTION eg_pont(p_x NUMBER) RETURN SELF AS RESULT,
  MEMBER FUNCTION osszeg RETURN NUMBER
);
/
CREATE TYPE BODY eg_pont AS
  CONSTRUCTOR FUNCTION eg_pont(p_x NUMBER) RETURN SELF AS RESULT IS
  BEGIN
    SELF.x := p_x;
    SELF.y := 0;
    RETURN;
  END;
  MEMBER FUNCTION osszeg RETURN NUMBER IS
  BEGIN
    RETURN SELF.x + SELF.y;
  END;
END;
/
CREATE TYPE eg_pontok AS TABLE OF eg_pont;
/
DECLARE
  t eg_pontok := eg_pontok();
BEGIN
  t.EXTEND(2);
  t(1) := eg_pont(4);
  t(2) := eg_pont(7,3);
  FOR i IN 1..t.COUNT LOOP
    DBMS_OUTPUT.PUT_LINE(t(i).osszeg());
  END LOOP;
END;
/
~~~

1. A típusspecifikációban az első két sor adatmezőt ír le. A konstruktor nevét a típus nevével egyezően írd. A törzsben a SELF az éppen létrehozott objektum.
2. Egy argumentummal a saját konstruktor fut, ezért az első eredmény 4. Két argumentummal a két attribútumot fogadó konstruktor fut, ezért a második eredmény 10.
3. Az üres listát a típusnév és üres zárójel inicializálja. Az EXTEND helyet foglal, az értékadás feltölti. ORA-06531 esetén előbb inicializáld a kollekciót. ORA-06533 esetén ellenőrizd az indexet és az EXTEND-et.
4. A fenti tömb folytonos, így a számláló működik. Törölt indexekhez a [FIRST/NEXT példát](../../PROGRAM/peldak/kurzor.md) kövesd. SQL-ből olvasható listát a [dinamikus keresés](../../HALADO/peldak/kereso.md) ad vissza.

---

**Ellenőrzés a továbblépés előtt.** Az egy- és kétargumentumos konstruktor próbája 4-et és 10-et ír ki.

[← 5 · Explicit kurzorból szövegindexű tömb, majd két kimenet](../../PROGRAM/peldak/kurzor.md) · [Következő → 6 · Saját hiba és a visszagörgetést túlélő napló](../../HALADO/peldak/naplo.md) · [Elakadtam](../../HIBAKERESO/README.md)
