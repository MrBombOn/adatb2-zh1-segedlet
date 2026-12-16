# 08 – Package, globális változó, naplózás

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/08.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.

[Vissza](README.md)

## „Hozz létre egy csomagot (fejléc és törzs)”, „privát/publikus változó”, „inicializációs blokk”
```sql
CREATE OR REPLACE PACKAGE CSOMAG_NEV AS
    gv_publikus NUMBER;
    FUNCTION FUGGVENY_NEV(p_id NUMBER) RETURN NUMBER;
    PROCEDURE ELJARAS_NEV(p_id NUMBER,p_uzenet OUT VARCHAR2);
END CSOMAG_NEV;
/
CREATE OR REPLACE PACKAGE BODY CSOMAG_NEV AS
    gv_privat NUMBER;
    FUNCTION FUGGVENY_NEV(p_id NUMBER) RETURN NUMBER IS
    BEGIN
        RETURN gv_privat;
    END FUGGVENY_NEV;
    PROCEDURE ELJARAS_NEV(p_id NUMBER,p_uzenet OUT VARCHAR2) IS
    BEGIN
        p_uzenet:='Elkeszult';
    END ELJARAS_NEV;
BEGIN
    gv_publikus:=100;
    gv_privat:=50;
END CSOMAG_NEV;
/
```
Spec: a kívülről elérhető aláírások. Body: tényleges kód, privát változók, inicializáció. A body legvégén levő BEGIN...END az első hivatkozáskor sessionenként fut. Az aláírásnak egyeznie kell: név, paramétermód, típus, sorrend és visszatérési típus. Ha privát változót kérnek, ne deklaráld a spec-ben.

## Teljes új példa – műszerértékelő csomag
Feladat: privát küszöb 50, mérési tartomány getter hibakódokkal; küszöb alatti tartományt emeld 5%-kal; összesítsd a méréseket plusz egy állandó korrekcióval; kategorizáld egy műszer méréseit darab, átlag és listák alapján; külön OUT üzenettel emeld meg az adott műszerhez tartozó összes mérés értékét.

```sql
CREATE OR REPLACE PACKAGE pkg_muszer_kezelo AS
    FUNCTION get_tartomany(p_id NUMBER) RETURN NUMBER;
    PROCEDURE tartomany_korrekcio(p_id NUMBER);
    FUNCTION calc_meres(p_id NUMBER) RETURN NUMBER;
    PROCEDURE meres_kategoria(p_id NUMBER,p_kategoria OUT VARCHAR2,p_lista OUT VARCHAR2);
    PROCEDURE meres_emelese(p_id NUMBER,p_uzenet OUT VARCHAR2);
END pkg_muszer_kezelo;
/
CREATE OR REPLACE PACKAGE BODY pkg_muszer_kezelo AS
    gv_kuszob NUMBER;
    gv_korrekcio NUMBER;
    FUNCTION get_tartomany(p_id NUMBER) RETURN NUMBER IS
        v_ertek muszer.tartomany%TYPE;
    BEGIN
        SELECT tartomany INTO v_ertek FROM muszer WHERE id=p_id;
        RETURN v_ertek;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN RETURN -1;
        WHEN TOO_MANY_ROWS THEN RETURN -2;
    END;
    PROCEDURE tartomany_korrekcio(p_id NUMBER) IS
        v_ertek muszer.tartomany%TYPE;
    BEGIN
        SELECT tartomany INTO v_ertek FROM muszer WHERE id=p_id;
        IF v_ertek<gv_kuszob THEN
            UPDATE muszer SET tartomany=tartomany*1.05 WHERE id=p_id;
        END IF;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN DBMS_OUTPUT.PUT_LINE('Nincs muszer');
        WHEN TOO_MANY_ROWS THEN DBMS_OUTPUT.PUT_LINE('Tobb muszer');
    END;
    FUNCTION calc_meres(p_id NUMBER) RETURN NUMBER IS
        v_osszeg NUMBER:=0;
    BEGIN
        FOR r IN (SELECT ertek FROM meres WHERE muszer_id=p_id) LOOP
            v_osszeg:=v_osszeg+r.ertek+gv_korrekcio;
        END LOOP;
        RETURN v_osszeg;
    END;
    PROCEDURE meres_kategoria(p_id NUMBER,p_kategoria OUT VARCHAR2,p_lista OUT VARCHAR2)
    IS
        v_db NUMBER;
        v_atlag NUMBER;
    BEGIN
        SELECT COUNT(*),AVG(ertek),
          LISTAGG(TO_CHAR(ertek),'; ') WITHIN GROUP(ORDER BY ertek,id)
        INTO v_db,v_atlag,p_lista FROM meres WHERE muszer_id=p_id;
        IF v_db=0 THEN
            p_kategoria:='Nincs meres';
            p_lista:='-';
        ELSE
            CASE
                WHEN v_db>2 AND v_atlag>15 THEN p_kategoria:='Intenziv';
                WHEN v_db=1 OR v_atlag<10 THEN p_kategoria:='Ritka';
                ELSE p_kategoria:='Normal';
            END CASE;
        END IF;
    END;
    PROCEDURE meres_emelese(p_id NUMBER,p_uzenet OUT VARCHAR2) IS
        v_db NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_db FROM meres WHERE muszer_id=p_id;
        IF v_db=0 THEN
            p_uzenet:='Nincs meres';
        ELSE
            UPDATE meres SET ertek=ertek+1 WHERE muszer_id=p_id;
            p_uzenet:='Sikeres emeles';
        END IF;
    END;
BEGIN
    gv_kuszob:=50;
    gv_korrekcio:=2;
END pkg_muszer_kezelo;
/
SELECT pkg_muszer_kezelo.get_tartomany(101) FROM dual;
SELECT pkg_muszer_kezelo.calc_meres(101) FROM dual;
SET SERVEROUTPUT ON
SAVEPOINT csomag_teszt;
DECLARE
    v_kat VARCHAR2(100);
    v_lista VARCHAR2(4000);
    v_uzenet VARCHAR2(100);
BEGIN
    pkg_muszer_kezelo.tartomany_korrekcio(102);
    pkg_muszer_kezelo.meres_kategoria(101,v_kat,v_lista);
    DBMS_OUTPUT.PUT_LINE(v_kat||' | '||v_lista);
    pkg_muszer_kezelo.meres_emelese(101,v_uzenet);
    DBMS_OUTPUT.PUT_LINE(v_uzenet);
END;
/
ROLLBACK TO csomag_teszt;
```
Az egyes követelmények külön alprogramok. Ha a feladat nulla/egy/több rekord szerint külön SELECT/LISTAGG ágat kér, az [05. fejezet](05-plsql.md) szerkezetét tedd a csomagba. Hiba: PLS-00323 a spec-ben deklarált alprogram nincs megvalósítva a body-ban; ORA-04063 hibás body; ORA-04068 sessionben újrafordított package állapota elveszhet.

## „Hívásnapló”, „alapértelmezett aktuális időpont”
```sql
CREATE TABLE HIVASNAPLO_TABLA (
    HIVAS_IDEJE DATE DEFAULT SYSDATE,
    ELJARAS_NEV VARCHAR2(200) NOT NULL,
    PARAMETEREK VARCHAR2(4000) NOT NULL,
    STATUSZ VARCHAR2(30) NOT NULL
);
INSERT INTO HIVASNAPLO_TABLA(ELJARAS_NEV,PARAMETEREK,STATUSZ)
VALUES('CSOMAG.ELJARAS','azonosito='||TO_CHAR(p_id),'OK');
```
A dátumoszlopot kihagyva a default lép életbe. Az UPDATE és a naplózás ugyanabban a tranzakcióban visszavonható. A teljes naplózásos, zárolásos package a [09. fejezetben](09-tranzakcio.md) szerepel.

## Újrafuttatás
CREATE OR REPLACE PACKAGE és BODY ismételhető; mindkettőt fordítsd, új sessionben inicializálódik. A naplótábla nem OR REPLACE. [Részletes útmutató](UJRAFUTTATAS.md).
