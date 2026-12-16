# 01 – Környezet, SQL Window, séma, jogosultság

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/01.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.

[Vissza](README.md)

## Alapfogalmak

Adatbázis = a tárolt adatok és kiszolgáló rendszer; séma = egy felhasználó által birtokolt objektumok névtere; tábla = oszlopokból és sorokból áll. SYSTEM adminisztrációra, a saját séma fejlesztésre szolgál. SQL adatokkal és objektumokkal dolgozik, PL/SQL változókkal, ciklusokkal és hibakezeléssel egészíti ki.

## 1. Hol futtasd?

Otthoni Oracle XE környezetben indítsd a már telepített adatbázist (ha a saját Docker-konténer neve adatb2-oracle: PowerShellben `docker start adatb2-oracle`). A PL/SQL Developerben bejelentkezés SYSTEM-ként, a saját adatbázis kapcsolat adataival. File → New → SQL Window; a szerkesztőbe írd a SELECT-et, F8. Az eredmény az alsó rácsban. Több SQL/PLSQL utasításhoz File → New → Command Window → Editor, F8; mentsd Ctrl+S-sel. A Command Window-ban a PL/SQL egységek után külön sorban / szükséges, egyszerű SQL után ;. SQL Window-ban egyetlen PL/SQL blokkot / nélkül futtass. A konzolhoz Command Window-ban SET SERVEROUTPUT ON. A billentyűk testre szabhatók.

```sql
SELECT USER FROM dual;
SELECT SYS_CONTEXT('USERENV','CURRENT_SCHEMA') FROM dual;
```

A USER a kapcsolat felhasználója, a CURRENT_SCHEMA az alapértelmezett névtér; nem feltétlenül ugyanaz. A DUAL egy egysoros Oracle segédtábla. DDL/DCL utasításnál a Done üzenet normális, nincs eredménytábla.

## 2. Séma létrehozása, újrafuttathatóság

**Felismerés:** „séma”, „jelszó”, „fejlesztési jogosultságok”, „ha létezik, törölje”.

**Általános minta (helyőrzők: sématulajdonos neve, jelszó, tablespace):**

```sql
DECLARE
    v_darabszam NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_darabszam
    FROM dba_users
    WHERE username = 'SEMA_TULAJDONOS';
    IF v_darabszam > 0 THEN
        EXECUTE IMMEDIATE 'DROP USER SEMA_TULAJDONOS CASCADE';
    END IF;
END;
/
CREATE USER SEMA_TULAJDONOS IDENTIFIED BY "JelszoHelye"
DEFAULT TABLESPACE users QUOTA UNLIMITED ON users;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW,
      CREATE SEQUENCE, CREATE TRIGGER, CREATE PROCEDURE,
      CREATE TYPE TO SEMA_TULAJDONOS;
```

A COUNT aggregátum mindig egy sort ad. A DROP DDL, ezért PL/SQL-ből EXECUTE IMMEDIATE szükséges. CASCADE a séma objektumait is törli. A dba_users olvasásához és a felhasználó törléséhez adminisztrátori jog kell. A script csak az aktív kapcsolatok lezárása után futtatható újra. Nem törlünk idegen vagy éles sémát! Csak a kért saját fejlesztési sémát.

### Teljes új példa – műszerlabor

Feladat: hozz létre KUTATOLAB sémát, amelyben a gyakorlópéldák futnak.

```sql
DECLARE
    v_db NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_db FROM dba_users
    WHERE username = 'KUTATOLAB';
    IF v_db > 0 THEN
        EXECUTE IMMEDIATE 'DROP USER KUTATOLAB CASCADE';
    END IF;
END;
/
CREATE USER KUTATOLAB IDENTIFIED BY "LaborPelda2026"
DEFAULT TABLESPACE users QUOTA UNLIMITED ON users;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW,
      CREATE SEQUENCE, CREATE TRIGGER, CREATE PROCEDURE,
      CREATE TYPE TO KUTATOLAB;
```

SYSTEM-ként futtasd, majd Session → Log on, KUTATOLAB névvel és a fenti fiktív gyakorlójelszóval. Új SQL Window, SELECT USER FROM dual; eredmény KUTATOLAB. Ezután csak itt dolgozz. A [gyakorló init](gyakorlas/init.sql) a táblákat is felépíti, de csak a KUTATOLAB kapcsolatban futtatandó.

## 3. Jogosultságvariációk

CREATE SESSION: belépés; CREATE TABLE: tábla (kvóta is szükséges); CREATE VIEW: nézet; CREATE PROCEDURE: eljárás, függvény és package; CREATE TYPE: SQL objektumtípus; CREATE TRIGGER, CREATE SEQUENCE: trigger és sequence; CREATE JOB: saját ütemezett job; CREATE MATERIALIZED VIEW: materializált nézet. A szükséges jogokat add, ne DBA szerepet.

```sql
-- SYSTEM kapcsolat:
GRANT CREATE JOB TO KUTATOLAB;
-- objektumtulajdonos kapcsolat, ha létezik OLVASO_SEMA:
GRANT SELECT ON muszer TO OLVASO_SEMA;
REVOKE SELECT ON muszer FROM OLVASO_SEMA;
```

A grant és revoke DCL. Más sémában lévő objektumokhoz közvetlen objektumjog kellhet tárolt program fordításakor; szerepen keresztüli jog nem mindig elég.

## Hibaelhárítás

- ORA-01918: nem létező felhasználó; a feltételes törlés ezt előzi meg.
- ORA-01940: bejelentkezett felhasználó nem törölhető; zárd be a saját kapcsolatait.
- ORA-01017: rossz név/jelszó; idézőjeles jelszó kis/nagybetű érzékeny.
- ORA-01031: hiányzó jogosultság; megfelelő adminisztrátor adjon konkrét jogot.
- ORA-01950: nincs tablespace-kvóta.
- ORA-12154/12514/12541: kapcsolat, alias, szolgáltatás vagy listener hibája; ellenőrizd a helyi konfigurációt.

## 4. ORA-12541 NO LISTENER

Windows PowerShell (nem SQL Window), Docker Desktop elindítása után:

```powershell
docker ps -a
docker start adatb2-oracle
docker ps
docker port adatb2-oracle
Test-NetConnection 127.0.0.1 -Port 1521
docker logs --tail 80 adatb2-oracle
```

A konténer neve telepítésenként eltérhet. Up és a 1521/TCP hostport hozzárendelése szükséges. Ha a portteszt False, nézd meg a logot; ha a DB indul, várd meg a kész állapotot. Ha a konténer fut, a szolgáltatás mégsem elérhető, a saját gyakorlókörnyezetben megpróbálható a docker restart adatb2-oracle. Ne töröld a konténert. Ha a hostport nincs publikálva, az újralétrehozás előtt mentsd az adatokat, ne próbálkozz vakon. Konténerben ellenőrzés: docker exec adatb2-oracle bash -lc "lsnrctl status"; egyes image-eknél Oracle környezeti változók vagy az oracle felhasználó szükségesek. ORA-12514: listener elérhető, de a kért szolgáltatás nincs regisztrálva; ellenőrizd a szolgáltatásnevet. ORA-12154: alias nem feloldható; használd a saját ellenőrzött Easy Connect címet. ORA-01017: rossz hitelesítő adat.

PL/SQL Developer: SYSTEM, a saját telepítéskor beállított adminjelszó, Database: saját TNS alias (pl. XE_LOCAL) vagy 127.0.0.1:1521/XE, Connect as Normal. A valódi adminjelszót ne publikáld. File → New → SQL Window → SELECT USER FROM dual; → F8. Várt: SYSTEM.

## 5. Ha a séma már létezik

### A. Megőrzés – nincs DROP-követelmény

SYSTEM-ként ellenőrizd:

```sql
SELECT username,account_status FROM dba_users WHERE username='KUTATOLAB';
```

Ha létezik és használható, csatlakozz hozzá; ne futtass CREATE USER-t még egyszer. Ha az oktató a séma újralétrehozását írja elő, ez nem helyettesíti a resetet. Jelszócsere saját gyakorlósémához: ALTER USER KUTATOLAB IDENTIFIED BY "UjFiktivJelszo"; szükség esetén a megfelelő GRANT ismételhető. Alternatív sémanév csak szabad gyakorláskor, nem rögzített névvel kért feladatban.

### B. Törlés, ha létezik – aktív session nélkül

Az előző 2. fejezet COUNT + EXECUTE IMMEDIATE mintája. Más megoldás, amely kizárólag a nem létező user hibáját nyeli el:

```sql
BEGIN
    EXECUTE IMMEDIATE 'DROP USER KUTATOLAB CASCADE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -1918 THEN RAISE; END IF;
END;
/
```

A CREATE USER és GRANT ez után következik. Aktív session esetén ORA-01940-et nem szabad elnyelni; zárd be a kapcsolatokat. Ha a Command Window a hiba után is folytatja a scriptet, ellenőrizd a hibát, ne folytasd a fejlesztést sikertelen reset után.

### C. Aktív saját gyakorló session is van (adminisztráció)

Előbb zárd be a saját KUTATOLAB ablakokat és kapcsolatokat, mentsd a munkát. Ha még maradt session, SYSTEM-ként:

```sql
SELECT sid,serial#,status FROM v$session WHERE username='KUTATOLAB';
```

Az alábbi blokk csak a konkrét saját, eldobható gyakorlósémára vonatkozik. A session kill megszakíthatja és visszagörgetheti annak munkáját. ALTER SYSTEM jogosultság kell.

```sql
DECLARE
    v_db NUMBER;
BEGIN
    FOR r IN (SELECT sid,serial# FROM v$session WHERE username='KUTATOLAB') LOOP
        BEGIN
            EXECUTE IMMEDIATE 'ALTER SYSTEM KILL SESSION '''||
                r.sid||','||r.serial#||''' IMMEDIATE';
        EXCEPTION WHEN OTHERS THEN
            IF SQLCODE NOT IN (-30,-31) THEN RAISE; END IF;
        END;
    END LOOP;
    SELECT COUNT(*) INTO v_db FROM dba_users WHERE username='KUTATOLAB';
    IF v_db>0 THEN EXECUTE IMMEDIATE 'DROP USER KUTATOLAB CASCADE'; END IF;
END;
/
```

A -30 eltűnt session, -31 megjelölt megszüntetésre. A megjelölt session még létezhet, és a DROP ORA-01940-et kaphat; ilyenkor zárd le a klienst, ellenőrizd a sessionöket, és csak utána futtasd újra. Ne ismételd vakon a teljes scriptet. A sikeres DROP után az előző fejezet CREATE USER + GRANT része fut. A törlés és újralétrehozás szándékosan elveszíti a séma objektumait.

[További objektumok újrafuttatása](UJRAFUTTATAS.md)

## 6. Új kapcsolat, SQL-fájl mentése és Dynamic Performance Tables figyelmeztetés

A séma elkészülte után **ne futtasd újra a reset scriptet**. Mentsd a Command Window Editor tartalmát File → Save As segítségével .sql fájlba (pl. 01.sql). Ha a program más kiterjesztést ajánl, válassz SQL vagy All files típust, ha van; ellenőrizd a tényleges kiterjesztést a Windows Intézőben. A PL/SQL egységeket követő külön / sorokat tartsd meg. Ha nem engedi a kívánt kiterjesztést, a szerkesztő forrását másold egyszerű szövegszerkesztőbe és mentsd .sql-ként. Megnyitás után Command Window-ban futtatható. A konzolos kimenet nem helyettesíti a forráskódot.

A PL/SQL Developer felső Session lapján válaszd a Log on gombot, majd add meg az új séma nevét és a létrehozáskor megadott jelszavát, azonos adatbázis címmel, Normal módban. A fiktív példa: KUTATOLAB / LaborPelda2026 / XE_LOCAL (vagy a működő Easy Connect cím) / Normal. Ezzel az alapértelmezett kapcsolatot változtatod; a már nyitott ablakok megőrizhetik a régi kapcsolatukat. Nyiss **új** SQL Window-t, F8-cal futtasd:

```sql
SELECT USER AS bejelentkezett_user,
       SYS_CONTEXT('USERENV','CURRENT_SCHEMA') AS aktualis_sema
FROM dual;
```

Mindkét oszlopban a feladat pontos sémanévét várjuk. Ha eltérnek, ne folytasd a DDL-t: az ALTER SESSION SET CURRENT_SCHEMA nem valódi új belépés. Ha nem találod a kapcsoló menüt, a mentés után zárd be és nyisd újra az IDE-t, majd jelentkezz be közvetlenül a saját sémával. Ezzel a régi kapcsolatok is lezárhatók.

Ha a pontos üzenet **Dynamic Performance Tables not accessible / Automatic Statistics disabled for this session**, az általában a kliens opcionális statisztikáihoz szükséges V$ nézetek olvasási jogának hiánya. Ha a fenti SELECT sikerül, nem szükséges plusz adminisztratív jogosultságot adni emiatt. OK; a Don't show this message again opció használható, ha megjelenik. Más ORA/PLS hibát ne hagyj figyelmen kívül. [Hibakeresés](lepesek/ELAKADTAM.md#statisztika).

A PL/SQL Developer 12 gyártói kézikönyve: https://www.manualzz.com/doc/31790024/allround-automations-12.0-pl-sql-developer-user-s-guide (Connection List és Command Window fejezetek). A helyi felületet és konkrét hibaüzenetet külön ellenőrizd.
