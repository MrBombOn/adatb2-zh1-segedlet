# 10 – Dinamikus SQL, bind paraméterek, REF CURSOR

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/10.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.
[Vissza](README.md)

## „Dinamikus SQL segítségével”, „ne közvetlen szövegösszefűzéssel”
Statikus SQL-ben ismert az utasítás szövege. Dinamikusban futáskor állítjuk össze; a lekérdezés szerkezete változhat, a bemeneti értéket viszont bind helyőrzőbe adjuk. A :b_nev a SQL szövegben van, a USING a PL/SQL változókat adja át. Natív dinamikus SQL utasításoknál a bindok sorrendje számít. Objektumnevet nem lehet bindolni; csak ellenőrzött engedélylistás névvel dinamikusan. Adatértékeket ne égesd a szövegbe.

```sql
v_sql:='SELECT ADAT_OSZLOP FROM FORRAS_TABLA WHERE ID=:b_id';
EXECUTE IMMEDIATE v_sql INTO v_ertek USING p_id;
-- DML:
EXECUTE IMMEDIATE 'UPDATE CEL_TABLA SET ADAT_OSZLOP=:b_adat WHERE ID=:b_id'
USING p_adat,p_id;
-- DDL:
EXECUTE IMMEDIATE 'CREATE TABLE TEMP_PELDA(ID NUMBER)';
```
SQL szövegben a végén általában nincs ; vagy /. Dinamikus anonim PL/SQL blokknál END; viszont kell. SELECT INTO egy sort vár; BULK COLLECT több sort, üres esetben üres lista.

Új példa egyetlen értékre:
```sql
DECLARE
    v_sql VARCHAR2(1000):='SELECT tartomany FROM muszer WHERE id=:b_id';
    v_ertek NUMBER;
BEGIN
    EXECUTE IMMEDIATE v_sql INTO v_ertek USING 101;
    DBMS_OUTPUT.PUT_LINE(v_ertek);
END;
/
```
Elvárt 60.

## „Kérdezd le és írasd ki a sorokat”, „zárd le a nyitva maradt erőforrást”
```sql
v_kurzor SYS_REFCURSOR;
v_sql VARCHAR2(32767);
-- BEGIN:
OPEN v_kurzor FOR v_sql USING p_parameter;
LOOP
    FETCH v_kurzor INTO v_ertek;
    EXIT WHEN v_kurzor%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE(v_ertek);
END LOOP;
CLOSE v_kurzor;
-- EXCEPTION:
-- IF v_kurzor%ISOPEN THEN CLOSE v_kurzor; END IF;
```
A FETCH változószámának és sorrendjének egyeznie kell a SELECT-tel. Hiba esetén is zárd a megnyitott kurzort.

Új teljes példa: műszerek státusz és minimális tartomány szerinti listája.
```sql
CREATE OR REPLACE PROCEDURE prc_labor_kereso(p_allapot VARCHAR2,p_min NUMBER)
IS
    v_kurzor SYS_REFCURSOR;
    v_sql VARCHAR2(32767);
    v_id muszer.id%TYPE;
    v_sorozat muszer.sorozatszam%TYPE;
    v_ertek muszer.tartomany%TYPE;
BEGIN
    v_sql:='SELECT id,sorozatszam,tartomany FROM muszer
             WHERE allapot=:b_allapot AND tartomany>:b_min ORDER BY id';
    OPEN v_kurzor FOR v_sql USING p_allapot,p_min;
    LOOP
        FETCH v_kurzor INTO v_id,v_sorozat,v_ertek;
        EXIT WHEN v_kurzor%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_id||' | '||v_sorozat||' | '||v_ertek);
    END LOOP;
    CLOSE v_kurzor;
EXCEPTION
    WHEN OTHERS THEN
        IF v_kurzor%ISOPEN THEN CLOSE v_kurzor; END IF;
        DBMS_OUTPUT.PUT_LINE('prc_labor_kereso | allapot='||NVL(p_allapot,'NULL')||
          ', min='||NVL(TO_CHAR(p_min),'NULL')||' | '||SQLERRM);
        RAISE;
END;
/
SET SERVEROUTPUT ON
BEGIN prc_labor_kereso('UZEMEL',30); END;
/
```

## „Csak a nem NULL paraméterekre szűrjön”, „saját típuslistában adja vissza”
Ha a feladat dinamikusan hozzáadott feltételeket kér, ne helyettesítsd azzal, hogy a WHERE-be előre beírod a két OR NULL feltételt. N darab feltételhez annyi bind érték tartozzon, amennyi ténylegesen bekerült.

Általános szerkezet:
```sql
v_sql:='SELECT OBJEKTUM_TIPUS(ATTRIBUTUMOK) FROM FORRAS_TABLA WHERE 1=1';
IF p_szoveg IS NOT NULL THEN v_sql:=v_sql||' AND SZOVEG_OSZLOP=:b_szoveg'; END IF;
IF p_szam IS NOT NULL THEN v_sql:=v_sql||' AND SZAM_OSZLOP>:b_szam'; END IF;
IF p_szoveg IS NOT NULL AND p_szam IS NOT NULL THEN
    EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_lista USING p_szoveg,p_szam;
ELSIF p_szoveg IS NOT NULL THEN
    EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_lista USING p_szoveg;
ELSIF p_szam IS NOT NULL THEN
    EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_lista USING p_szam;
ELSE
    EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_lista;
END IF;
RETURN v_lista;
```
WHERE 1=1 alapra az AND feltételek szabadon hozzáadhatók. A > vagy >= a feladat pontos megfogalmazásától függ. A SELECT-nek objektumot kell előállítania, ha objektumlista a cél.

Új teljes példa (a típusok ehhez önállóak):
```sql
CREATE OR REPLACE TYPE ty_labor_talalat AS OBJECT(
    muszer_id NUMBER,allomas_nev VARCHAR2(100),allapot VARCHAR2(20),tartomany NUMBER
);
/
CREATE OR REPLACE TYPE ty_labor_talalat_lista AS TABLE OF ty_labor_talalat;
/
CREATE OR REPLACE FUNCTION fnc_labor_kereso(p_allapot VARCHAR2,p_min NUMBER)
RETURN ty_labor_talalat_lista IS
    v_sql VARCHAR2(32767);
    v_lista ty_labor_talalat_lista:=ty_labor_talalat_lista();
BEGIN
    v_sql:='SELECT ty_labor_talalat(m.id,a.nev,m.allapot,m.tartomany)
            FROM muszer m JOIN allomas a ON a.id=m.allomas_id WHERE 1=1';
    IF p_allapot IS NOT NULL THEN v_sql:=v_sql||' AND m.allapot=:b_allapot'; END IF;
    IF p_min IS NOT NULL THEN v_sql:=v_sql||' AND m.tartomany>:b_min'; END IF;
    v_sql:=v_sql||' ORDER BY m.id';
    IF p_allapot IS NOT NULL AND p_min IS NOT NULL THEN
        EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_lista USING p_allapot,p_min;
    ELSIF p_allapot IS NOT NULL THEN
        EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_lista USING p_allapot;
    ELSIF p_min IS NOT NULL THEN
        EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_lista USING p_min;
    ELSE
        EXECUTE IMMEDIATE v_sql BULK COLLECT INTO v_lista;
    END IF;
    RETURN v_lista;
EXCEPTION WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('fnc_labor_kereso | allapot='||NVL(p_allapot,'NULL')||
      ', min='||NVL(TO_CHAR(p_min),'NULL')||' | '||SQLERRM);
    RAISE;
END;
/
SELECT * FROM TABLE(fnc_labor_kereso('UZEMEL',30));
SELECT * FROM TABLE(fnc_labor_kereso('UZEMEL',NULL));
SELECT * FROM TABLE(fnc_labor_kereso(NULL,30));
SELECT * FROM TABLE(fnc_labor_kereso(NULL,NULL));
SELECT * FROM TABLE(fnc_labor_kereso(NULL,9999));
```
Négy kombináció + nulla találat. Eredeti adatoknál rendre 1, 3, 2, 4, 0 rekord. A SELECT külső sorrendjéhez külön ORDER BY használható.

## Variáció: DBMS_SQL, ismeretlen oszlopszám
DBMS_SQL csomag: OPEN_CURSOR → PARSE → BIND_VARIABLE → DEFINE_COLUMN → EXECUTE → FETCH_ROWS → COLUMN_VALUE → CLOSE_CURSOR. A natív EXECUTE IMMEDIATE egyszerűbb, ha a bemenetek és kimenetek típusai ismertek.
```sql
DECLARE
    v_c INTEGER;
    v_exec INTEGER;
    v_ertek NUMBER;
BEGIN
    v_c:=DBMS_SQL.OPEN_CURSOR;
    DBMS_SQL.PARSE(v_c,'SELECT tartomany FROM muszer WHERE id=:b_id',DBMS_SQL.NATIVE);
    DBMS_SQL.BIND_VARIABLE(v_c,':b_id',101);
    DBMS_SQL.DEFINE_COLUMN(v_c,1,v_ertek);
    v_exec:=DBMS_SQL.EXECUTE(v_c);
    WHILE DBMS_SQL.FETCH_ROWS(v_c)>0 LOOP
        DBMS_SQL.COLUMN_VALUE(v_c,1,v_ertek);
        DBMS_OUTPUT.PUT_LINE(v_ertek);
    END LOOP;
    DBMS_SQL.CLOSE_CURSOR(v_c);
EXCEPTION WHEN OTHERS THEN
    IF v_c IS NOT NULL AND DBMS_SQL.IS_OPEN(v_c) THEN DBMS_SQL.CLOSE_CURSOR(v_c); END IF;
    RAISE;
END;
/
```
Hiba: ORA-01008 kevesebb bind érték; ORA-01006 nem létező bind; ORA-00933 hibás SQL-szöveg; ORA-01001 lezárt vagy nem megnyitott kurzor. A dinamikus SQL szövegének ellenőrzésére írd ki v_sql-t, az érzékeny értékeket ne naplózd.

## Újrafuttatás
A függvény újrafordítható, a függő SQL objektumtípus csere előtt ellenőrizd a dependenciákat. [Részletes útmutató](UJRAFUTTATAS.md).
