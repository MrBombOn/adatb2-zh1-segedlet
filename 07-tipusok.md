# 07 – Objektumtípus, konstruktor, típuslista

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/07.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.

[Vissza](README.md)

## „Saját objektumtípust”, „N attribútum”, „paraméter nélküli / kétparaméteres konstruktor”
```sql
CREATE OR REPLACE TYPE OBJEKTUM_TIPUS AS OBJECT(
    SZOVEG_ATTRIBUTUM VARCHAR2(100),
    KOD_ATTRIBUTUM VARCHAR2(30),
    SZAM_ATTRIBUTUM NUMBER,
    CONSTRUCTOR FUNCTION OBJEKTUM_TIPUS
        RETURN SELF AS RESULT,
    CONSTRUCTOR FUNCTION OBJEKTUM_TIPUS(p_szoveg VARCHAR2,p_kod VARCHAR2)
        RETURN SELF AS RESULT
);
/
CREATE OR REPLACE TYPE BODY OBJEKTUM_TIPUS AS
    CONSTRUCTOR FUNCTION OBJEKTUM_TIPUS RETURN SELF AS RESULT IS
    BEGIN
        SELF.SZOVEG_ATTRIBUTUM:=NULL;
        SELF.KOD_ATTRIBUTUM:=NULL;
        SELF.SZAM_ATTRIBUTUM:=0;
        RETURN;
    END;
    CONSTRUCTOR FUNCTION OBJEKTUM_TIPUS(p_szoveg VARCHAR2,p_kod VARCHAR2)
        RETURN SELF AS RESULT IS
    BEGIN
        SELF.SZOVEG_ATTRIBUTUM:=p_szoveg;
        SELF.KOD_ATTRIBUTUM:=p_kod;
        SELF.SZAM_ATTRIBUTUM:=0;
        RETURN;
    END;
END;
/
CREATE OR REPLACE TYPE OBJEKTUM_LISTA AS TABLE OF OBJEKTUM_TIPUS;
/
```
CREATE TYPE a mezőket és a konstruktor aláírását definiálja. TYPE BODY megvalósítja. SELF az aktuális objektum; a konstruktor RETURN; utasítással adja vissza. Paraméter nélküli deklarációban nincs üres zárójel, meghíváskor TIPUS(). A kétparaméteres konstruktor harmadik értéke a feladat szerint 0, NULL vagy fix szám. A beépített teljes attribútumértékes konstruktor megmarad, ha nem azonos aláírásúval fedjük el. Ha nem kérnek saját konstruktort, a TYPE BODY nem kell.

## Teljes új példa – műszerlelet
```sql
CREATE OR REPLACE TYPE ty_muszer_lelet AS OBJECT(
    allomas_nev VARCHAR2(100),
    sorozatszam VARCHAR2(30),
    tartomany NUMBER,
    CONSTRUCTOR FUNCTION ty_muszer_lelet RETURN SELF AS RESULT,
    CONSTRUCTOR FUNCTION ty_muszer_lelet(p_nev VARCHAR2,p_sorozat VARCHAR2)
        RETURN SELF AS RESULT
);
/
CREATE OR REPLACE TYPE BODY ty_muszer_lelet AS
    CONSTRUCTOR FUNCTION ty_muszer_lelet RETURN SELF AS RESULT IS
    BEGIN
        SELF.allomas_nev:=NULL;
        SELF.sorozatszam:=NULL;
        SELF.tartomany:=0;
        RETURN;
    END;
    CONSTRUCTOR FUNCTION ty_muszer_lelet(p_nev VARCHAR2,p_sorozat VARCHAR2)
        RETURN SELF AS RESULT IS
    BEGIN
        SELF.allomas_nev:=p_nev;
        SELF.sorozatszam:=p_sorozat;
        SELF.tartomany:=0;
        RETURN;
    END;
END;
/
CREATE OR REPLACE TYPE ty_muszer_lista AS TABLE OF ty_muszer_lelet;
/
DECLARE
    v_obj ty_muszer_lelet:=ty_muszer_lelet('Nincs','Nincs');
BEGIN
    DBMS_OUTPUT.PUT_LINE(v_obj.tartomany);
END;
/
```
Elvárt tartomány 0. Konstruktornak tetszőleges, előírt alapértéket adhatsz. A SQL-objektumtípus neve és attribútumai ne ütközzenek más objektumokkal.

## „Térjen vissza az objektumtípussal”, „ha nincs, üres konstruktor; ha túl sok, NULL”
```sql
CREATE OR REPLACE FUNCTION fnc_muszer_lelet(p_id NUMBER)
RETURN ty_muszer_lelet IS
    v_nev allomas.nev%TYPE;
    v_sorozat muszer.sorozatszam%TYPE;
    v_tartomany muszer.tartomany%TYPE;
BEGIN
    SELECT a.nev,m.sorozatszam,m.tartomany
    INTO v_nev,v_sorozat,v_tartomany
    FROM muszer m JOIN allomas a ON a.id=m.allomas_id WHERE m.id=p_id;
    RETURN ty_muszer_lelet(v_nev,v_sorozat,v_tartomany);
EXCEPTION
    WHEN NO_DATA_FOUND THEN RETURN ty_muszer_lelet();
    WHEN TOO_MANY_ROWS THEN RETURN NULL;
END;
/
DECLARE
    v_lelet ty_muszer_lelet;
BEGIN
    v_lelet:=fnc_muszer_lelet(101);
    DBMS_OUTPUT.PUT_LINE(v_lelet.sorozatszam);
END;
/
```
NULL objektum nem azonos a létező objektummal, amelynek az attribútumai NULL-ok. NULL objektum attribútumának dereferálásakor hiba lehet.

## „Típuslistában adja vissza a találatokat”, „a hiányzó szülőnél egy darab alapértelmezett objektum”
```sql
v_lista OBJEKTUM_LISTA:=OBJEKTUM_LISTA();
-- minden találatra:
v_lista.EXTEND;
v_lista(v_lista.LAST):=OBJEKTUM_TIPUS(r.ATTRIBUTUM1,r.ATTRIBUTUM2,r.ATTRIBUTUM3);
-- végül:
RETURN v_lista;
```
Az üres konstruktor inicializálja a kollekciót. EXTEND új helyet ad, LAST az utolsó index, COUNT elemszám. Alternatíva: SELECT OBJEKTUM_TIPUS(oszlopok) BULK COLLECT INTO v_lista FROM …; SQL objektumkonstruktort kell SELECT-elni, nem három külön oszlopot egy objektumlistába. A NULL lista és az üres inicializált lista különbözik.

Új teljes példa:
```sql
CREATE OR REPLACE FUNCTION fnc_allomas_leletek(p_id NUMBER)
RETURN ty_muszer_lista IS
    v_lista ty_muszer_lista:=ty_muszer_lista();
    v_id NUMBER;
BEGIN
    SELECT id INTO v_id FROM allomas WHERE id=p_id;
    FOR r IN (SELECT a.nev,m.sorozatszam,m.tartomany
              FROM muszer m JOIN allomas a ON a.id=m.allomas_id
              WHERE a.id=p_id ORDER BY m.id) LOOP
        v_lista.EXTEND;
        v_lista(v_lista.LAST):=ty_muszer_lelet(r.nev,r.sorozatszam,r.tartomany);
    END LOOP;
    RETURN v_lista;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        v_lista.EXTEND;
        v_lista(v_lista.LAST):=ty_muszer_lelet('Nincs adat','Nincs adat');
        RETURN v_lista;
END;
/
SELECT * FROM TABLE(fnc_allomas_leletek(1));
SELECT * FROM TABLE(fnc_allomas_leletek(3));
SELECT * FROM TABLE(fnc_allomas_leletek(999));
```
Létező állomás műszer nélkül: üres lista. Nem létező állomás: egy alapértelmezett elem. Ha a feladat nem kér szülőellenőrzést vagy külön hibaelemet, akkor az első SELECT és kivételág nem szükséges.

Hibák: ORA-06531 uninitialized collection (lista konstruktor hiányzik), ORA-06533 index a határon túl (EXTEND hiányzik), PLS-00306 rossz konstruktorargumentum, ORA-02303 függő objektumok miatt nem módosítható típus (először a függő programok/listák kezelése szükséges).

## Újrafuttatás
SQL TYPE csere függő listák vagy táblák mellett ORA-02303 lehet; a típusokat ne töröld adatok ellenőrzése nélkül. TYPE BODY önmagában újrafordítható. [Részletes útmutató](UJRAFUTTATAS.md).
