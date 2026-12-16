# 09 – Tranzakciók, zárolás, saját hibák, naplózás

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/09.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.

[Vissza](README.md)

## „Véglegesítse”, „vonja vissza”, „hiba esetén ne történjen módosítás”
```sql
SAVEPOINT MENTESI_PONT;
UPDATE CEL_TABLA SET ADAT_OSZLOP=uj_ertek WHERE ID=p_id;
-- siker esetén a hívó dönt:
COMMIT;
-- külön alternatíva hiba esetén:
ROLLBACK TO MENTESI_PONT;
-- teljes tranzakció visszavonása:
ROLLBACK;
```
COMMIT véglegesíti a tranzakciót és feloldja a zárolásokat. ROLLBACK visszavonja a még nem véglegesített változásokat. SAVEPOINT részleges visszaállításra való; a ROLLBACK TO a mentési pont óta szerzett zárolásokat is feloldja. DDL (CREATE, ALTER, DROP, TRUNCATE) implicit commitot okozhat, ezért ne használd visszagörgethető műveletsor közepén. A program belsejében ne commitolj, ha a tranzakciót a hívó kezeli. Kivételkezelés önmagában nem visszagörgetés.

Új példa:
```sql
SAVEPOINT labor_teszt;
UPDATE muszer SET tartomany=tartomany+5 WHERE id=101;
SELECT tartomany FROM muszer WHERE id=101;
ROLLBACK TO labor_teszt;
SELECT tartomany FROM muszer WHERE id=101;
```
65, majd 60 az eredeti adatokkal. A SELECT és UPDATE ugyanabban a munkamenetben legyen.

## „Táblaszinten zárold”, „más tranzakció ne tudja párhuzamosan módosítani”
```sql
LOCK TABLE ZAR_TABLA IN EXCLUSIVE MODE;
SELECT ADAT_OSZLOP INTO v_ertek
FROM CEL_TABLA WHERE ID=p_id FOR UPDATE;
```
LOCK TABLE EXCLUSIVE az egész segédtáblát zárolja a tranzakció lezárásáig. A közös segédtáblát zároló hívások sorosíthatók, de ez nem akadályozza meg a segédtáblát nem használó közvetlen műveleteket a céltáblán. SELECT FOR UPDATE a kiválasztott rekordot zárolja, nem az egész táblát. NOWAIT: ne várakozzon zárolásra (ORA-00054); WAIT 5: legfeljebb 5 másodperc. Ne használd aggregátumokra a FOR UPDATE-ot.

Új példa: a Command Window-ban:
```sql
DECLARE
    v_tartomany muszer.tartomany%TYPE;
BEGIN
    SELECT tartomany INTO v_tartomany FROM muszer WHERE id=101 FOR UPDATE;
    UPDATE muszer SET tartomany=v_tartomany+1 WHERE id=101;
END;
/
ROLLBACK;
```
Két külön adatbázis-munkamenettel tesztelhető: elsőben a rollback előtt a második UPDATE ugyanarra a sorra vár; a második NOWAIT-tal hibát adhat. Teszt után mindkét session tranzakcióját zárd le.

## „Saját hibát hozz létre”, „hibakódot rendelj hozzá”, „dobd tovább”
```sql
CREATE OR REPLACE PACKAGE HIBA_CSOMAG AS
    nem_talalhato EXCEPTION;
    PRAGMA EXCEPTION_INIT(nem_talalhato,-20110);
    ervenytelen_adat EXCEPTION;
    PRAGMA EXCEPTION_INIT(ervenytelen_adat,-20111);
END HIBA_CSOMAG;
/
```
EXCEPTION deklaráció, PRAGMA EXCEPTION_INIT hibakód-hozzárendelés. RAISE HIBA_CSOMAG.ervenytelen_adat; saját kivételt vált ki. RAISE; a handlerben az aktuális hibát továbbdobja. RAISE_APPLICATION_ERROR(-20000,'Szoveges uzenet'); saját hibakód és üzenet, -20000…-20999. SQLCODE szám, SQLERRM szöveg.

Új teljes példa: műszerhibák és zárolással védett módosítás.
```sql
CREATE OR REPLACE PACKAGE pkg_labor_hiba AS
    nincs_muszer EXCEPTION;
    PRAGMA EXCEPTION_INIT(nincs_muszer,-20110);
    rossz_tartomany EXCEPTION;
    PRAGMA EXCEPTION_INIT(rossz_tartomany,-20111);
    alkalmazashiba EXCEPTION;
    PRAGMA EXCEPTION_INIT(alkalmazashiba,-20010);
END pkg_labor_hiba;
/
CREATE OR REPLACE PROCEDURE prc_muszer_modosit(
    p_id NUMBER,p_tartomany NUMBER,p_allapot VARCHAR2)
IS
    v_regi muszer.tartomany%TYPE;
    v_param VARCHAR2(1000);
BEGIN
    SAVEPOINT muszer_sp;
    v_param:='id='||NVL(TO_CHAR(p_id),'NULL')||
        ', tartomany='||NVL(TO_CHAR(p_tartomany),'NULL')||
        ', allapot='||NVL(p_allapot,'NULL');
    SELECT tartomany INTO v_regi FROM muszer WHERE id=p_id FOR UPDATE;
    IF p_tartomany IS NULL OR p_tartomany<=0 THEN
        RAISE pkg_labor_hiba.rossz_tartomany;
    END IF;
    UPDATE muszer SET tartomany=p_tartomany,allapot=p_allapot WHERE id=p_id;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('prc_muszer_modosit | '||v_param||' | '||SQLERRM);
        ROLLBACK TO muszer_sp;
        RAISE pkg_labor_hiba.nincs_muszer;
    WHEN pkg_labor_hiba.rossz_tartomany THEN
        ROLLBACK TO muszer_sp;
        RAISE;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('prc_muszer_modosit | '||v_param||' | '||SQLERRM);
        ROLLBACK TO muszer_sp;
        RAISE_APPLICATION_ERROR(-20010,'Muszer modositas sikertelen');
END;
/
SET SERVEROUTPUT ON
BEGIN prc_muszer_modosit(101,65,'UZEMEL'); END;
/
ROLLBACK;
-- külön tesztek: nem létező ID; nulla vagy NULL tartomány
BEGIN prc_muszer_modosit(999,65,'UZEMEL'); END;
/
BEGIN prc_muszer_modosit(101,0,'UZEMEL'); END;
/
```
Az utolsó két teszt szándékosan hibát dob, ellenőrizd a kódot, majd rollback. A rossz tartomány hibája továbbmegy, nem válik általános hibává, mert a külön handler megelőzi a WHEN OTHERS-t.

## „Hívásnaplózó tábla”, „művelet elején táblaszintű zárolás”, „OK státusz”
Minta lépései: hozz létre naplót DATE DEFAULT SYSDATE mezővel és kötelező szövegekkel, zároló táblát, csomag spec-et, body-t. A body-ban ments savepointot, zárolj, ellenőrizd az ID-k és értékek létezését, módosíts, INSERT napló. Minden hibánál írj ki eljárásnevet, paramétereket, hibát, és rollbackelj a savepointra. Ha a követelmény továbbdobást ír elő, RAISE; is kell.

Teljes új példa: műszer áttelepítése másik kutatóállomásra és tartomány módosítása.
```sql
CREATE TABLE labor_hivasnaplo(
    hivas_ideje DATE DEFAULT SYSDATE,
    eljaras_neve VARCHAR2(200) NOT NULL,
    parameterek VARCHAR2(4000) NOT NULL,
    statusz VARCHAR2(20) NOT NULL
);
CREATE TABLE labor_zar(id NUMBER PRIMARY KEY);
CREATE OR REPLACE PACKAGE pkg_attelepites AS
    PROCEDURE prc_attelepit(p_muszer_id NUMBER,p_allomas_id NUMBER,p_tartomany NUMBER);
END pkg_attelepites;
/
CREATE OR REPLACE PACKAGE BODY pkg_attelepites AS
    PROCEDURE prc_attelepit(p_muszer_id NUMBER,p_allomas_id NUMBER,p_tartomany NUMBER)
    IS
        v_db NUMBER;
        v_eljaras VARCHAR2(200):='pkg_attelepites.prc_attelepit';
        v_param VARCHAR2(4000);
    BEGIN
        SAVEPOINT attelepites_sp;
        v_param:='muszer='||NVL(TO_CHAR(p_muszer_id),'NULL')||
            ', allomas='||NVL(TO_CHAR(p_allomas_id),'NULL')||
            ', tartomany='||NVL(TO_CHAR(p_tartomany),'NULL');
        LOCK TABLE labor_zar IN EXCLUSIVE MODE;
        SELECT COUNT(*) INTO v_db FROM muszer WHERE id=p_muszer_id;
        IF v_db=0 THEN RAISE_APPLICATION_ERROR(-20021,'Nincs muszer'); END IF;
        SELECT COUNT(*) INTO v_db FROM allomas WHERE id=p_allomas_id;
        IF v_db=0 THEN RAISE_APPLICATION_ERROR(-20022,'Nincs allomas'); END IF;
        IF p_tartomany IS NULL OR p_tartomany<=0 THEN
            RAISE_APPLICATION_ERROR(-20023,'Ervenytelen tartomany');
        END IF;
        UPDATE muszer SET allomas_id=p_allomas_id,tartomany=p_tartomany WHERE id=p_muszer_id;
        IF SQL%ROWCOUNT=0 THEN RAISE_APPLICATION_ERROR(-20024,'Muszer eltunt'); END IF;
        INSERT INTO labor_hivasnaplo(eljaras_neve,parameterek,statusz)
        VALUES(v_eljaras,v_param,'OK');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE(v_eljaras||' | '||v_param||' | '||SQLERRM);
            ROLLBACK TO attelepites_sp;
    END prc_attelepit;
END pkg_attelepites;
/
SAVEPOINT kulso_teszt;
BEGIN pkg_attelepites.prc_attelepit(101,3,70); END;
/
SELECT allomas_id,tartomany FROM muszer WHERE id=101;
SELECT * FROM labor_hivasnaplo;
ROLLBACK TO kulso_teszt;
BEGIN pkg_attelepites.prc_attelepit(101,999,70); END;
/
BEGIN pkg_attelepites.prc_attelepit(101,3,-1); END;
/
SELECT allomas_id,tartomany FROM muszer WHERE id=101;
```
Siker: állomás 3, tartomány 70, OK napló; rollback után eredeti adatok. Hibás hívások nem módosítanak. A segédtábla üresen is zárolható. A napló táblában a hívásidőt kihagyjuk az INSERT-ből, ezért a default működik. Hibák: ORA-00054 foglalt erőforrás, ORA-00060 holtpont, ORA-01086 nincs érvényes savepoint (pl. közben commitoltál).

## Újrafuttatás
DDL implicit commit; zárolt táblánál először zárd le a saját tranzakciót. Naplótábla meglévő rekordjait ne töröld automatikusan. [Részletes útmutató](UJRAFUTTATAS.md).
