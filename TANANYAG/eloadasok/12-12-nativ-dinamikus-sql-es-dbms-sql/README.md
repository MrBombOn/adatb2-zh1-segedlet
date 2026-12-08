# 12. Natív dinamikus SQL és DBMS_SQL

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A fix eredményalak és változó érték gyakran kezelhető natív SQL-lel és binddal. Futás közben azonosítandó oszlopoknál a DBMS_SQL oszlopleírása és típushoz kötött kiolvasása kerül előtérbe. [Kapcsolódó magyarázat](../../../TEMAK/HALADO/attekintes.md#dinamikus-sql)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az értéket futáskor add át.”

1. Készíts két rövid listát. Az elsőben a bindhelyekhez tartozó bemenetek, a másodikban a SELECT oszlopaihoz tartozó célváltozók legyenek.
2. Paraméterként add át az értékeket. Oszlop- vagy táblanevet az ellenőrzött szerkezetből válassz, mivel értékbind erre nem alkalmas.
3. Próbálj üres eredményt és aposztrófot tartalmazó keresett szöveget. A sikeres és hibás futások után vizsgáld a kurzor lezárását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 4. Dinamikus lekérdezés két bemenettel](../../../GYAKORLAS/ZH/proba3/04-4-dinamikus-lekerdezes-ket-bemenettel.md).

## Ha az érték csak futáskor ismert, hová kerül?

~~~sql
DECLARE
  v NUMBER;
BEGIN
  EXECUTE IMMEDIATE 'SELECT :ertek * 2 FROM dual' INTO v USING 7;
  DBMS_OUTPUT.PUT_LINE(v);
END;
/
~~~

14-et várj. A USING értéket ad át. Tábla- vagy oszlopnév helyére nem írható bind. Ismeretlen számú vagy típusú visszaadott oszlopnál a DBMS_SQL leíró és oszlopdefiniáló műveleteire lehet szükség.

## Ugyanaz a lekérdezés DBMS_SQL-lel

A műveletek sorrendje megnyitás, értelmezés, bind, kimeneti oszlop definiálása, végrehajtás, beolvasás és lezárás.

~~~sql
DECLARE
  c INTEGER;
  fut INTEGER;
  n NUMBER;
BEGIN
  c := DBMS_SQL.OPEN_CURSOR;
  DBMS_SQL.PARSE(c,'SELECT :v + 1 FROM dual',DBMS_SQL.NATIVE);
  DBMS_SQL.BIND_VARIABLE(c,':v',8);
  DBMS_SQL.DEFINE_COLUMN(c,1,n);
  fut := DBMS_SQL.EXECUTE(c);
  IF DBMS_SQL.FETCH_ROWS(c) > 0 THEN
    DBMS_SQL.COLUMN_VALUE(c,1,n);
    DBMS_OUTPUT.PUT_LINE(n);
  END IF;
  DBMS_SQL.CLOSE_CURSOR(c);
EXCEPTION
  WHEN OTHERS THEN
    IF c IS NOT NULL AND DBMS_SQL.IS_OPEN(c) THEN DBMS_SQL.CLOSE_CURSOR(c); END IF;
    RAISE;
END;
/
~~~

9 a kimenet. A bind neve itt számít. Az 1-es a SELECT-lista első oszlopának helye. Ismeretlen oszlopleíráshoz a PARSE után a DESCRIBE_COLUMNS2 adhat metaadatot.

---

[← 11. Speciális nézetek és táblák](../11-11-specialis-nezetek-es-tablak/README.md) · [Következő → 13. Nem relációs tárolás, MUMPS, MongoDB, XML](../13-13-nem-relacios-tarolas-mumps-mongodb-xml/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/kereso.md)
