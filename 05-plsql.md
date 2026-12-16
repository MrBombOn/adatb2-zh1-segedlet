# 05 – PL/SQL, eljárás, függvény, feltétel és kivétel

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/05.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.
[Vissza](README.md)

## „Írj PL/SQL blokkot”, „írja ki konzolra”
DECLARE: változók és kurzorok; BEGIN: műveletek; EXCEPTION: opcionális hibakezelés; END; és Command Window-ban külön sorban /. := értékadás, = összehasonlítás. A v_, p_, gv_ előtag csak szokás.

```sql
SET SERVEROUTPUT ON
DECLARE
    v_szam NUMBER := 0;
    v_szoveg VARCHAR2(100);
BEGIN
    v_szam := v_szam+1;
    v_szoveg := 'Eredmeny: '||TO_CHAR(v_szam);
    DBMS_OUTPUT.PUT_LINE(v_szoveg);
END;
/
```

NUMBER, VARCHAR2, DATE, TIMESTAMP, BOOLEAN (csak PL/SQL 11g-ben), PLS_INTEGER gyors egész index/számláló. %TYPE egy meglévő oszlop típusát veszi át, %ROWTYPE teljes rekord. A PL/SQL VARCHAR2 maximum 32767 bájt, SQL VARCHAR2 11g-ben max. 4000 bájt.

## „Azonosító alapján kérdezd le”, „nincs adat / túl sok találat”
```sql
SELECT ADAT_OSZLOP INTO v_ertek FROM FORRAS_TABLA WHERE ELSODLEGES_KULCS=p_azonosito;
```
0 sor → NO_DATA_FOUND; több sor → TOO_MANY_ROWS. COUNT(*) GROUP BY nélkül mindig egy eredményt ad. SUM/AVG üres halmazon NULL. INTO változók és SELECT oszlopok száma, sorrendje, típusa egyezzen.

## „Készíts függvényt”, „térjen vissza…”
```sql
CREATE OR REPLACE FUNCTION FUGGVENY_NEV(p_kulcs IN NUMBER)
RETURN NUMBER IS
    v_ertek FORRAS_TABLA.ERTEK_OSZLOP%TYPE;
BEGIN
    SELECT ERTEK_OSZLOP INTO v_ertek FROM FORRAS_TABLA WHERE ID=p_kulcs;
    RETURN v_ertek;
EXCEPTION
    WHEN NO_DATA_FOUND THEN RETURN -1;
    WHEN TOO_MANY_ROWS THEN RETURN -2;
END;
/
```
A visszatérési típust és a hibás eset értékeit a feladat adja; lehet NUMBER, VARCHAR2, DATE vagy saját SQL-típus. Minden normál út értéket adjon vissza. Ha két szám szorzata kell: SELECT A,B INTO v_a,v_b, RETURN v_a*v_b.

Új példa: műszer tartománya azonosító alapján.
```sql
CREATE OR REPLACE FUNCTION fnc_tartomany(p_id IN NUMBER)
RETURN NUMBER IS
    v_tartomany muszer.tartomany%TYPE;
BEGIN
    SELECT tartomany INTO v_tartomany FROM muszer WHERE id=p_id;
    RETURN v_tartomany;
EXCEPTION
    WHEN NO_DATA_FOUND THEN RETURN -1;
    WHEN TOO_MANY_ROWS THEN RETURN -2;
END;
/
SELECT fnc_tartomany(101) FROM dual;
SELECT fnc_tartomany(-999) FROM dual;
```
Elvárt 60 és -1 az initben; PK mellett TOO_MANY_ROWS nem fordul elő, de meg kell írni, ha a feladat külön kéri.

## „Készíts eljárást”, „bemenő és kimenő paraméter”
IN bemenet, OUT eredményváltozó, IN OUT beolvasott és módosított érték. Paramétertípus VARCHAR2, nem VARCHAR2(100); a változó hosszát a hívó adja. Az eljárás RETURN; utasítása csak kilép, nem ad vissza értéket.

```sql
CREATE OR REPLACE PROCEDURE ELJARAS_NEV(
    p_azonosito IN NUMBER,p_szoveg OUT VARCHAR2,p_szam OUT NUMBER)
IS
BEGIN
    SELECT MEGNEVEZES,NUMERIKUS_OSZLOP INTO p_szoveg,p_szam
    FROM FORRAS_TABLA WHERE ID=p_azonosito;
EXCEPTION
    WHEN NO_DATA_FOUND THEN p_szoveg:='Nincs adat'; p_szam:=NULL;
    WHEN TOO_MANY_ROWS THEN p_szoveg:='Tobb talalat'; p_szam:=NULL;
END;
/
```

Új teljes példa:
```sql
CREATE OR REPLACE PROCEDURE prc_muszer_info(
    p_id IN NUMBER,p_sorozat OUT VARCHAR2,p_tartomany OUT NUMBER)
IS
BEGIN
    SELECT sorozatszam,tartomany INTO p_sorozat,p_tartomany FROM muszer WHERE id=p_id;
EXCEPTION
    WHEN NO_DATA_FOUND THEN p_sorozat:='Nincs muszer'; p_tartomany:=NULL;
    WHEN TOO_MANY_ROWS THEN p_sorozat:='Tobb talalat'; p_tartomany:=NULL;
END;
/
SET SERVEROUTPUT ON
DECLARE
    v_sorozat VARCHAR2(100);
    v_tartomany NUMBER;
BEGIN
    prc_muszer_info(101,v_sorozat,v_tartomany);
    DBMS_OUTPUT.PUT_LINE(v_sorozat||' : '||v_tartomany);
END;
/
```
OUT paraméterhez változó kell, nem literál. Név szerinti hívás: p_id=>101.

## „Ha 0, ha pontosan 1, ha több”, „ne IF szerkezettel”
```sql
IF v_darab=0 THEN
    v_szoveg:='Nincs';
ELSIF v_darab=1 THEN
    v_szoveg:='Egy';
ELSE
    v_szoveg:='Tobb';
END IF;
CASE
    WHEN v_darab>5 AND v_atlag>20 THEN v_szoveg:='Magas';
    WHEN v_darab=1 OR v_atlag<10 THEN v_szoveg:='Alacsony';
    ELSE v_szoveg:='Normal';
END CASE;
```
PL/SQL CASE lehet egyszerű (CASE változó WHEN érték...) vagy keresett CASE (WHEN feltétel). CASE utasítás ELSE nélkül CASE_NOT_FOUND hibát adhat. NULL feltétel nem igaz. Az AND/OR sorrendet zárójellel teheted egyértelművé.

Új példa: nulla, egy, több mérés; szöveges összefűzés.
```sql
CREATE OR REPLACE FUNCTION fnc_meres_lista(p_muszer_id NUMBER)
RETURN VARCHAR2 IS
    v_db NUMBER;
    v_lista VARCHAR2(4000);
BEGIN
    SELECT COUNT(*) INTO v_db FROM meres WHERE muszer_id=p_muszer_id;
    IF v_db=0 THEN
        RETURN 'Nincs meres';
    ELSIF v_db=1 THEN
        SELECT TO_CHAR(ertek) INTO v_lista FROM meres WHERE muszer_id=p_muszer_id;
    ELSE
        SELECT LISTAGG(TO_CHAR(ertek),', ') WITHIN GROUP(ORDER BY ertek,id)
        INTO v_lista FROM meres WHERE muszer_id=p_muszer_id;
    END IF;
    RETURN v_lista;
END;
/
SELECT fnc_meres_lista(101) FROM dual;
SELECT fnc_meres_lista(102) FROM dual;
SELECT fnc_meres_lista(104) FROM dual;
```
A külön COUNT/SELECT ágak gyakorlási célból szerepelnek. Párhuzamos módosítás esetén egyetlen aggregált SELECT előnyösebb lehet. A feladat szerinti szerkezetet kövesd.

## „Váratlan hiba esetén írja ki”, „dobja tovább”
```sql
EXCEPTION
    WHEN NO_DATA_FOUND THEN DBMS_OUTPUT.PUT_LINE('Nincs adat');
    WHEN TOO_MANY_ROWS THEN DBMS_OUTPUT.PUT_LINE('Tobb talalat');
    WHEN OTHERS THEN
       DBMS_OUTPUT.PUT_LINE(SQLCODE||': '||SQLERRM);
       RAISE;
```
OTHERS mindig utolsó. RAISE; az eredeti hibát továbbadja; ha a feladat csak kiírást kér, a továbbdobás nem feltétlenül kell. A konzolos log nem automatikusan rollback. PLS-00306: hibás paraméterlista; ORA-06503: függvény érték nélkül ért véget; ORA-06502: érték/konverzió, túl rövid változó.

## Újrafuttatás
CREATE OR REPLACE FUNCTION/PROCEDURE ismételhető; USER_ERRORS ellenőrzés minden fordítás után. [Részletes útmutató](UJRAFUTTATAS.md).
