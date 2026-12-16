# 06 – Kurzorok, ciklusok, asszociatív tömbök

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/06.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.

[Vissza](README.md)

## „Járd be a sorokat”, „a kurzor kezelését az Oracle végezze”
Általános explicit kurzor, automatikus megnyitással és lezárással:
```sql
CURSOR c_kurzor IS
    SELECT KULCS_OSZLOP,SZOVEG_OSZLOP FROM FORRAS_TABLA WHERE FK_OSZLOP=p_id;
-- a BEGIN után:
FOR r IN c_kurzor LOOP
    DBMS_OUTPUT.PUT_LINE(r.SZOVEG_OSZLOP);
END LOOP;
```
Implicit (inline) kurzor: FOR r IN (SELECT …) LOOP … END LOOP;. Explicit paraméterezett kurzor: CURSOR c_kurzor(cp_id NUMBER) IS SELECT … WHERE FK_OSZLOP=cp_id; majd FOR r IN c_kurzor(p_id) LOOP. A r automatikusan deklarált rekord; a SELECT aliasaira hivatkozhatsz.

Új teljes példa: először írd ki egy állomás nevét, aztán a műszereit.
```sql
CREATE OR REPLACE PROCEDURE prc_allomas_muszerei(p_id NUMBER)
IS
    v_nev allomas.nev%TYPE;
    CURSOR c_muszerek IS SELECT sorozatszam FROM muszer WHERE allomas_id=p_id;
BEGIN
    SELECT nev INTO v_nev FROM allomas WHERE id=p_id;
    DBMS_OUTPUT.PUT_LINE(v_nev);
    FOR r IN c_muszerek LOOP DBMS_OUTPUT.PUT_LINE(r.sorozatszam); END LOOP;
EXCEPTION
    WHEN NO_DATA_FOUND THEN DBMS_OUTPUT.PUT_LINE('Nincs allomas');
    WHEN TOO_MANY_ROWS THEN DBMS_OUTPUT.PUT_LINE('Tobb allomas');
END;
/
SET SERVEROUTPUT ON
BEGIN prc_allomas_muszerei(1); END;
/
```
Variáció: kurzorral összegzés: v_osszeg NUMBER:=0; ciklusban v_osszeg:=v_osszeg+NVL(r.ertek,0); RETURN v_osszeg; vagy OUT paraméterhez rendeld. A nem inicializált NULL változó + szám NULL.

## „Kézi megnyitás, beolvasás és lezárás”
```sql
OPEN c_kurzor;
LOOP
    FETCH c_kurzor INTO v_valtozo;
    EXIT WHEN c_kurzor%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE(v_valtozo);
END LOOP;
CLOSE c_kurzor;
```
%FOUND, %NOTFOUND, %ROWCOUNT, %ISOPEN. A FETCH után rögtön ellenőrizd a %NOTFOUND-ot. Hiba esetén ha c_kurzor%ISOPEN, CLOSE. ORA-01001 invalid cursor, ORA-06511 már nyitott kurzor. A FOR ciklus automatikusan kezel.

Teljes független példa:
```sql
DECLARE
    CURSOR c IS SELECT sorozatszam FROM muszer ORDER BY id;
    v_nev muszer.sorozatszam%TYPE;
BEGIN
    OPEN c;
    LOOP
        FETCH c INTO v_nev;
        EXIT WHEN c%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_nev);
    END LOOP;
    CLOSE c;
EXCEPTION WHEN OTHERS THEN
    IF c%ISOPEN THEN CLOSE c; END IF;
    RAISE;
END;
/
```

## „Lokális asszociatív tömb”, „szöveges index”, „fűzd össze elválasztóval”
```sql
TYPE t_tomb IS TABLE OF VARCHAR2(100) INDEX BY VARCHAR2(50);
v_tomb t_tomb;
v_index VARCHAR2(50);
-- BEGIN után:
v_tomb(TO_CHAR(r.KULCS_OSZLOP)):=r.SZOVEG_OSZLOP;
v_index:=v_tomb.FIRST;
WHILE v_index IS NOT NULL LOOP
    -- v_tomb(v_index) az érték
    v_index:=v_tomb.NEXT(v_index);
END LOOP;
```
INDEX BY PLS_INTEGER egész kulcs; VARCHAR2 szöveges kulcs. .COUNT darab, .FIRST/.LAST első/utolsó, .NEXT/.PRIOR következő/előző, .EXISTS(kulcs) létezik, .DELETE(kulcs) töröl. Szöveges indexnél ne 1..COUNT ciklust használj; kulcsok rendezési sorrendje nem feltétlenül numerikus.

Új teljes példa: állomásonként eszközlista pipe elválasztóval és minősítés, két OUT paraméterrel.
```sql
CREATE OR REPLACE PROCEDURE prc_allomas_ertekel(
    p_id NUMBER,p_lista OUT VARCHAR2,p_minosites OUT VARCHAR2)
IS
    TYPE t_tomb IS TABLE OF VARCHAR2(30 CHAR) INDEX BY VARCHAR2(50);
    v_tomb t_tomb;
    v_index VARCHAR2(50);
    CURSOR c IS SELECT id,sorozatszam FROM muszer WHERE allomas_id=p_id;
BEGIN
    FOR r IN c LOOP
        v_tomb(TO_CHAR(r.id)):=r.sorozatszam;
    END LOOP;
    p_lista:=NULL;
    v_index:=v_tomb.FIRST;
    WHILE v_index IS NOT NULL LOOP
        IF p_lista IS NOT NULL THEN p_lista:=p_lista||' | '; END IF;
        p_lista:=p_lista||v_tomb(v_index);
        v_index:=v_tomb.NEXT(v_index);
    END LOOP;
    p_lista:=NVL(p_lista,'-');
    CASE
        WHEN v_tomb.COUNT=0 THEN p_minosites:='Ures';
        WHEN v_tomb.COUNT=1 THEN p_minosites:='Egyedi';
        ELSE p_minosites:='Tobbes';
    END CASE;
END;
/
DECLARE
    v_lista VARCHAR2(4000);
    v_minosites VARCHAR2(100);
BEGIN
    FOR i IN 1..3 LOOP
        prc_allomas_ertekel(i,v_lista,v_minosites);
        DBMS_OUTPUT.PUT_LINE(v_lista||' : '||v_minosites);
    END LOOP;
END;
/
```
Variáció: ha nincs IN paraméter, csak egy OUT, töröld a p_id paramétert és a WHERE-t, valamint a minősítés ágát; ilyenkor az összes sort járja be. Ha nem pipe, más szöveges elválasztót használj. A feladat által előírt ciklust és tömböt alkalmazd, ne válts LISTAGG-ra, ha a tömb használata kötelező.

## Ciklusváltozatok
FOR i IN 1..5 LOOP … END LOOP; REVERSE csökkenő; WHILE feltétel LOOP … END LOOP; LOOP … EXIT WHEN feltétel; END LOOP;. Inicializáld a számlálókat. Tömb indexét ne léptesd automatikusan számmal, ha a kulcs szöveg.

## Újrafuttatás
CREATE OR REPLACE PROCEDURE ismételhető; a lokális tömb és kurzor új hívásonként jön létre. [Részletes útmutató](UJRAFUTTATAS.md).
