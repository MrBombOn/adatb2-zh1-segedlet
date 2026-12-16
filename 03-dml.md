# 03 – Adatmódosítás, dátum, azonosító, CTAS, MERGE

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/03.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.

[Vissza](README.md)

Minden példát a saját gyakorló sémában futtass; a sorszámok a [gyakorló init](gyakorlas/init.sql) adataira hivatkoznak. Egymást kizáró variációk. A DDL commitol, a DML tesztelhető rollbackkel.

## 1. Automatikus azonosító

**Kulcsszó:** adott kezdőérték, automatikusan kitöltött azonosító, INSERT módosítása nélkül. Oracle 11g: sequence + sortrigger.

```sql
CREATE SEQUENCE SZEKVENCIA_NEV START WITH 100 INCREMENT BY 1 NOCACHE;
CREATE OR REPLACE TRIGGER TRIGGER_NEV
BEFORE INSERT ON CEL_TABLA FOR EACH ROW
BEGIN
    IF :NEW.AZONOSITO IS NULL THEN
        SELECT SZEKVENCIA_NEV.NEXTVAL INTO :NEW.AZONOSITO FROM dual;
    END IF;
END;
/
```

A :NEW az új sor, NEXTVAL kioszt egy számot. START WITH értéke az első kiosztott szám. Ha minden beszúrásnál kötelező felülírni az ID-t, az IF elhagyható. NOCACHE nem garantál hézagmentességet; rollback után a szám elfogy. CURRVAL csak NEXTVAL után használható ugyanabban a sessionben. Ne teszteld NEXTVAL-lal a kezdőértéket adatok feltöltése előtt.

### Új példa

```sql
CREATE TABLE kalibracio(id NUMBER PRIMARY KEY, megjegyzes VARCHAR2(100));
CREATE SEQUENCE seq_kalibracio START WITH 700 INCREMENT BY 1 NOCACHE;
CREATE OR REPLACE TRIGGER trg_kalibracio_id
BEFORE INSERT ON kalibracio FOR EACH ROW
BEGIN
    IF :NEW.id IS NULL THEN
        :NEW.id := seq_kalibracio.NEXTVAL;
    END IF;
END;
/
INSERT INTO kalibracio(megjegyzes) VALUES('Ellenorzes');
SELECT * FROM kalibracio;
```
Elvárt első ID 700. Oracle 11g R2-ben közvetlen értékadás is működik; a SELECT INTO forma szintén használható.

## 2. INSERT, INSERT ALL, dátumok

```sql
INSERT INTO CEL_TABLA(OSZLOP1,OSZLOP2) VALUES(ertek1,ertek2);
INSERT ALL
    INTO CEL_TABLA(OSZLOP1,OSZLOP2) VALUES(ertek1,ertek2)
    INTO MASIK_TABLA(OSZLOP1,OSZLOP2) VALUES(ertek3,ertek4)
SELECT 1 FROM dual;
```

Az INSERT ALL egy utasítás, nem kell ; minden INTO után. Az FK függőségeket tartsd szem előtt; különösen ha két tábla egyszerre töltendő, használj ismert kulcsokat, és ellenőrizd az FK-k teljesülését. Sequence-t ne próbálj több INTO-ágban független sorszámként használni (forrássoronként értékelődik).

| Dátumfeladat | Kifejezés |
|---|---|
| most | SYSDATE |
| ma éjfél | TRUNC(SYSDATE) |
| 7 nap múlva | TRUNC(SYSDATE)+7 |
| fél évvel korábban | ADD_MONTHS(TRUNC(SYSDATE),-6) |
| rögzített dátum | DATE '2026-01-15' |
| szövegből dátum | TO_DATE('2026.01.15','YYYY.MM.DD') |
| dátum szöveggé | TO_CHAR(datum,'YYYY-MM-DD HH24:MI:SS') |

### Új példa

```sql
SAVEPOINT insert_teszt;
INSERT ALL
    INTO meres(id,muszer_id,ertek,meres_datum) VALUES(90,101,12.5,TRUNC(SYSDATE))
    INTO meres(id,muszer_id,ertek,meres_datum) VALUES(91,101,13.2,TRUNC(SYSDATE)+1)
SELECT 1 FROM dual;
SELECT * FROM meres WHERE id IN (90,91);
ROLLBACK TO insert_teszt;
```
Két rekord, az első a mai nap éjfél, a második holnap éjfél. A közös initben nincs meres-trigger; az automatikus ID fenti külön példája más táblán fut.

## 3. UPDATE, DELETE, EXISTS, IN, korrelált subquery

```sql
UPDATE CEL_TABLA t SET ERTEK_OSZLOP = ERTEK_OSZLOP * 1.15
WHERE EXISTS (SELECT 1 FROM KAPCSOLO_TABLA k WHERE k.SZULO_ID=t.ID);
UPDATE CEL_TABLA t SET ERTEK_OSZLOP =
    (SELECT SUM(k.NUMERIKUS_OSZLOP) FROM KAPCSOLO_TABLA k WHERE k.SZULO_ID=t.ID)
WHERE t.ID IN (SELECT SZULO_ID FROM KAPCSOLO_TABLA
               GROUP BY SZULO_ID HAVING SUM(NUMERIKUS_OSZLOP)>=10);
DELETE FROM CEL_TABLA WHERE ID=azonosito;
```

WHERE hiányában az egész tábla módosul. Emelés n%-kal: * (1+n/100); csökkentés: * (1-n/100). EXISTS a létezést, NOT EXISTS a hiányt vizsgálja. NOT IN és NULL kombinációja meglepő lehet, hiány keresésére inkább NOT EXISTS.

### Új példa

Feladat: azoknak a műszereknek emeld 5%-kal a tartományát, amelyekhez már van mérés; második, külön variációban a mérések összege alapján állítsd a tartományt.

```sql
SAVEPOINT update_teszt;
UPDATE muszer m SET tartomany=tartomany*1.05
WHERE EXISTS (SELECT 1 FROM meres r WHERE r.muszer_id=m.id);
SELECT id,tartomany FROM muszer ORDER BY id;
ROLLBACK TO update_teszt;

SAVEPOINT osszeg_teszt;
UPDATE muszer m SET tartomany=
    (SELECT SUM(r.ertek) FROM meres r WHERE r.muszer_id=m.id)
WHERE m.id IN (SELECT muszer_id FROM meres
               GROUP BY muszer_id HAVING SUM(ertek)>=10);
ROLLBACK TO osszeg_teszt;
```

## 4. CTAS és feltételes többszörös INSERT

```sql
CREATE TABLE URES_MASOLAT AS SELECT * FROM FORRAS_TABLA WHERE 1=0;
CREATE TABLE ADATOS_MASOLAT AS SELECT * FROM FORRAS_TABLA;
INSERT FIRST
    WHEN DATUM_OSZLOP < ADD_MONTHS(TRUNC(SYSDATE),-6)
    THEN INTO REGI_TABLA(ID,DATUM_OSZLOP) VALUES(ID,DATUM_OSZLOP)
    ELSE INTO UJ_TABLA(ID,DATUM_OSZLOP) VALUES(ID,DATUM_OSZLOP)
SELECT ID,DATUM_OSZLOP FROM FORRAS_TABLA;
```

CTAS szerkezetet hoz létre, nem minden megszorítást és indexet visz át. WHERE 1=0 üres eredményt ad. INSERT FIRST első igaz ág; INSERT ALL WHEN esetén minden igaz ág végrehajtódhat. NULL dátum esetén döntsd el az ELSE jelentését a követelmény szerint.

### Új példa

```sql
CREATE TABLE muszer_regi AS SELECT * FROM muszer WHERE 1=0;
CREATE TABLE muszer_friss AS SELECT * FROM muszer WHERE 1=0;
INSERT FIRST
    WHEN uzembe_datum < ADD_MONTHS(TRUNC(SYSDATE),-6)
    THEN INTO muszer_regi(id,allomas_id,sorozatszam,tipus,tartomany,allapot,uzembe_datum)
         VALUES(id,allomas_id,sorozatszam,tipus,tartomany,allapot,uzembe_datum)
    ELSE INTO muszer_friss(id,allomas_id,sorozatszam,tipus,tartomany,allapot,uzembe_datum)
         VALUES(id,allomas_id,sorozatszam,tipus,tartomany,allapot,uzembe_datum)
SELECT id,allomas_id,sorozatszam,tipus,tartomany,allapot,uzembe_datum FROM muszer;
SELECT COUNT(*) FROM muszer_regi;
SELECT COUNT(*) FROM muszer_friss;
```
A két darabszám összege a forrás darabszáma. Újrafuttatást nem kérő INSERT FIRST-nél a második futtatás duplikálhat.

## 5. MERGE: csak hiányzó vagy frissítendő sorok

```sql
MERGE INTO CEL_TABLA c USING FORRAS_TABLA f
ON (c.AZONOSITO=f.AZONOSITO)
WHEN NOT MATCHED THEN
    INSERT(AZONOSITO,ERTEK_OSZLOP) VALUES(f.AZONOSITO,f.ERTEK_OSZLOP);
```

Ha a feladat a már létező sor frissítését is kéri, az ON után add hozzá: WHEN MATCHED THEN UPDATE SET c.ERTEK_OSZLOP=f.ERTEK_OSZLOP. Ha csak hiányzó rekordot kér, ezt hagyd el. ON az illesztési kulcs, a forrás legyen kulcsonként egyértelmű. Nem kell törölni a céltáblát.

### Új példa teljes tárolt eljárással

```sql
CREATE TABLE meres_archiv AS SELECT id,muszer_id,ertek FROM meres WHERE 1=0;
ALTER TABLE meres_archiv ADD CONSTRAINT meres_archiv_pk PRIMARY KEY(id);
CREATE OR REPLACE PROCEDURE prc_meres_archiv
IS
BEGIN
    MERGE INTO meres_archiv a USING meres r
    ON (a.id=r.id)
    WHEN NOT MATCHED THEN
      INSERT(id,muszer_id,ertek) VALUES(r.id,r.muszer_id,r.ertek);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('prc_meres_archiv: '||SQLERRM);
END;
/
BEGIN prc_meres_archiv; END;
/
BEGIN prc_meres_archiv; END;
/
SELECT COUNT(*) FROM meres_archiv;
```

A darabszám az eredeti forráséval egyezik, második hívás nem duplikál. Hibák: ORA-30926 nem stabil illesztés, ORA-38104 ON oszlop nem frissíthető, ORA-02291 hiányzó FK szülő. Az archívum létesítése egyszeri DDL.

## Újrafuttatás
INSERT ismétlése duplikálhat; MERGE ismételhető, ha a kulcs stabil. Sequence ne legyen újrakezdve meglévő rekordok mellett; teljes resetnél előbb trigger, tábla, sequence függőségeit vizsgáld. [Részletes útmutató](UJRAFUTTATAS.md).

<a name="id-ellenorzes"></a>

## Automatikus ID: ellenőrzés fogyasztás nélkül, INSERT fájl és hibák

Ha a mellékelt INSERT fájl konkrét szülőazonosítókra hivatkozik, az előírt kezdőérték megőrzése kritikus. A táblák létezzenek, a PK/FK legyen kész. Mielőtt létrehozod a sequence-eket, ellenőrizd a táblák darabszámát és a már létező objektumokat. Ne ismételd meg a sikeres CREATE SEQUENCE-t.

Fiktív példa a kalibrációs táblához, START WITH 700, INCREMENT BY 1, NOCACHE:

```sql
SELECT sequence_name,increment_by,cache_size,last_number
FROM user_sequences WHERE sequence_name='SEQ_KALIBRACIO'
```

Új, még nem használt NOCACHE sequence esetén LAST_NUMBER=700, CACHE_SIZE=0. CACHE esetén a LAST_NUMBER nem feltétlenül a következő kiosztott szám. Ne hívd meg a NEXTVAL-t ellenőrzésképpen: fogyasztja az értéket, a ROLLBACK sem adja vissza. A CURRVAL csak ugyanabban a munkamenetben az első NEXTVAL után használható. A saját tesztadat beszúrása is fogyaszt értéket.

```sql
SELECT object_name,status FROM user_objects
WHERE object_type='TRIGGER' AND object_name='TRG_KALIBRACIO_ID'
```

```sql
SELECT trigger_name,table_name,status FROM user_triggers
WHERE trigger_name='TRG_KALIBRACIO_ID'
```

Elvárt VALID és ENABLED; ezek nem azonos állapotok. INVALID esetén USER_ERRORS. A CREATE OR REPLACE trigger blokkot teljes egészében, külön / lezárással futtasd Command Window Editor-ban. A szekvencia DDL-jét ne futtasd újra emiatt.

### Az eredeti INSERT betöltése
A már elkészült sequence/trigger után a mellékelt scriptet módosítás nélkül, egyszer futtasd saját sémában, Command Window Editor → F8. Szülők a gyermekek előtt. Minden beszúrás kimenetét ellenőrizd; hiba esetén ne COMMIT-olj és ne ismételd vakon a teljes scriptet. Ha a teljes adatfeltöltés sikeres, ugyanabban a sessionben COMMIT; (Dialogban Enter). A külön SQL Window-k nem feltétlenül ugyanazon sessionben futnak. A beszúrás utáni ellenőrzés SELECT * FROM tábla ORDER BY id, illetve COUNT(*) és az azonosítók összevetése az előírással.

### Ha rossz ID-val indult vagy részben futott le
ORA-02291: ellenőrizd a hivatkozott szülő ID létezését. ORA-01400: ellenőrizd a trigger VALID és ENABLED állapotát és hogy az ID kitöltődik-e. ORA-04098: a trigger érvénytelen; USER_ERRORS alapján javítsd. ORA-00001: ütköző PK/UNIQUE; nézd meg a már betöltött sorokat. A ROLLBACK a még nem commitolt adatokat visszavonhatja, a sequence értékét nem. Ha pontos kezdőérték szükséges és az összes érintett tábla igazoltan üres, saját eldobható gyakorlóadatbázisban a konkrét sequence törlése és eredeti kezdőértékkel létrehozása lehet a helyreállítás; a függő trigger érvényességét újra ellenőrizd. Meglévő adatok mellett ne állítsd vissza vakon a számozást. Oracle 11g-ben ne használj újabb verziók RESTART szintaxisát. [Újrafuttatás](UJRAFUTTATAS.md) · [Táblák törlése, csak ha szükséges](lepesek/TABLATORLES.md).

<a name="ismetelt-insert"></a>

## ORA-00001 és közben sikeres beszúrások – ismételt INSERT fájl

Ha ugyanazt a több utasításos INSERT scriptet ismét futtatod, az egyedi üzleti kulcsokkal védett sorok ORA-00001 hibát adhatnak, miközben más táblákban a sequence és a trigger új azonosítóval ismét beszúrhatják ugyanazokat az adatokat. Egyetlen hibás SQL utasítás nem jelenti automatikusan a teljes script visszavonását. A későbbi utasításokat a kliens folytathatja. A COMMIT, ha ténylegesen végrehajtódott, a korábbi sikeres műveleteket véglegesítheti.

1. Állj meg; ne ismételd meg a betöltést, ne töröld a táblákat, és ne COMMIT-olj ellenőrzés nélkül. A jelenlegi munkamenetben (Command Window Dialog: pontosvessző + Enter, nem F8) nézd meg az adatokat. F8 a régi Editor teljes scriptjét ismét futtathatja. Egy külön SQL Window másik session lehet, ezért a még nem commitolt sorok nem feltétlenül láthatók ott.
2. ORA-00001 üzenetben a zárójelben szereplő megszorítás neve azonosítja az ütközést. USER_CONSTRAINTS és USER_CONS_COLUMNS segítségével nézd meg az érintett oszlopokat. Ez lehet üzleti UNIQUE, nem csak PK.
3. Ellenőrizd a gyermekrekordok darabszámát és teljes tartalmát az előírt adatokkal. Fiktív kutatólabos példa: a MERES táblában az eredeti sorok 1–5, és az ismételt betöltés pontosan 6–10 azonosítóval ugyanazokat a műszer-, mérési érték- és dátumadatokat hozta létre. A következő kód csak akkor helyes, ha ezt ténylegesen igazoltad, és nincs megőrzendő további adat vagy függőség:

```sql
SELECT id,muszer_id,ertek,meres_datum FROM meres ORDER BY id;
```

```sql
DELETE FROM meres WHERE id IN (6,7,8,9,10);
```

```sql
SELECT COUNT(*) FROM meres;
```

Elvárt öt eredeti sor. Ellenőrizd a teljes eredeti adatokat és az FK-kat is. Csak sikeres ellenőrzés után COMMIT; a törléssel azonos sessionben, Dialogban Enterrel, ne F8-cal. Ha az első betöltés már commitolt, és kizárólag a második, ismételt betöltés van még függőben, ROLLBACK is szóba jöhet; bizonytalan tranzakcióállapotban ne rollbackelj vakon, mert az első, még nem commitolt betöltést is elveszítheted.
4. A sequence NEXTVAL fogyasztása nem vonható vissza, akár az INSERT hibás, akár törlöd a sikeres rekordot. Az eredeti rekordok helyes ID-jai ettől nem változnak. NOCACHE esetén USER_SEQUENCES.LAST_NUMBER alapján ellenőrizhető a következő érték; ne hívd meg a NEXTVAL-t puszta ellenőrzésre. Ha a követelmény csak a kezdeti adatok pontos ID-jait írja elő, az azok utáni hézag önmagában nem probléma. Ha kifejezetten hézagmentes további kezdés szükséges, külön, ellenőrzött sequence-helyreállítást igényel; ne állítsd vissza vakon meglévő adatok mellett.

**Piros behelyettesítési minta (nem futtatandó):**
```diff
- meres → A DUPLIKÁLT SOROKAT TARTALMAZÓ TÁBLA
- 6,7,8,9,10 → A TÉNYLEGESEN AZONOSÍTOTT FELESLEGES REKORDOK ID-JAI
```

A példabeli azonosítók nem általános törlési szabályok. Minden adatbázis állapota külön ellenőrzendő. [Táblák és rekordok törlése](lepesek/TABLATORLES.md) · [Sequence ellenőrzése](#id-ellenorzes).
