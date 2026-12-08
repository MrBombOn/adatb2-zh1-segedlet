# Saját séma · belépés, létrehozás vagy folytatás

[Vissza a START döntési pontjához](../../../START/01-sema.md) · [Témakereső](../../README.md)

## 1. Melyik kapcsolat van nyitva?

PL/SQL Developerben nyiss **File → New → Command Window** ablakot. Egyetlen lekérdezéssel ellenőrizd a belépett felhasználót és az alapértelmezett objektumtulajdonost.

~~~sql
SELECT USER AS belepve, SYS_CONTEXT('USERENV','CURRENT_SCHEMA') AS sema FROM dual;
SELECT username FROM all_users WHERE username = 'DEMO_EGBOLT';
~~~

- **A saját gyakorlóneveddel vagy bent.** Ugorj a 3. pontra. Meglévő kapcsolatnál a CREATE USER kihagyható.
- **A második lekérdezés nulla sort ad és új sémát kell építeni.** A létrehozásra jogosult kapcsolatban végezd el a 2. pontot.
- **Már létezik a felhasználó.** Lépj be a saját meglévő fiókodba. Ha másé a név, válassz másik engedélyezett gyakorlónevet. Az ORA-01920 szerepkörrel való névütközést is jelenthet. Adminisztrátor a DBA_ROLES nézetben ellenőrizheti.
- **A kapott init már létrehozta a sémát vagy a táblákat.** Menj a 3. pontra. A CURRENT_SCHEMA átállítása önmagában nem jelent be az új felhasználóként.

## 2. Üres gyakorlófelhasználó létrehozása

A DEMO_EGBOLT saját példanév, a jelszó gyakorlóérték. A USERS létező táblatér legyen. A QUOTA tárhelyet ad, a CREATE SESSION belépést enged. A többi jog az útvonal későbbi objektumaihoz kell.

~~~sql
CREATE USER demo_egbolt IDENTIFIED BY "DemoEgbolt_42"
  DEFAULT TABLESPACE users QUOTA 20M ON users;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE,
      CREATE TRIGGER, CREATE PROCEDURE, CREATE TYPE, CREATE JOB
TO demo_egbolt;
~~~

## 3. Új kapcsolat, majd leltár

A bejelentkezési ablakban írd be az új felhasználót és jelszót. A Database mezőben ugyanazt az adatbázist válaszd. Ebben a kapcsolatban nyiss új Command Window-t.

~~~sql
SELECT USER, SYS_CONTEXT('USERENV','CURRENT_SCHEMA') AS sema FROM dual;
SELECT table_name FROM user_tables ORDER BY table_name;
SELECT privilege FROM session_privs ORDER BY privilege;
~~~

**Akkor lépj tovább**, ha a várt tulajdonost látod. Üres sémában a táblalista üres. Ha az EG_MUSZER vagy EG_MERES már létezik, hasonlítsd össze az oszlopait a táblalappal. Folytasd az első hiányzó lépésnél. Az ORA-01031 jogosultsághiányra, az ORA-01950 táblatérkvótára utal. A jogosultságot vagy kvótát az adminisztrátori kapcsolatból állítsd be.

## Egyben futtatható előkészítés · meglévő saját fiókkal is

Az első két pont megértése után ezt a blokkot használhatod a külön CREATE és GRANT helyett. A saját, előre egyeztetett DEMO_EGBOLT gyakorlófelhasználódhoz futtasd adminisztrátori Command Window-ban. A lekérdezés ellenőrzi a fiókot; ha létezik, megőrzi a jelszavát, tábláit és adatait. A jogok megadása ismételhető. A példában a USERS a fejlesztésre kijelölt táblatér, a 20M az erre szánt kvóta.

~~~sql
DECLARE
  v_db PLS_INTEGER;
BEGIN
  SELECT COUNT(*) INTO v_db FROM all_users WHERE username = 'DEMO_EGBOLT';
  IF v_db = 0 THEN
    EXECUTE IMMEDIATE
      'CREATE USER demo_egbolt IDENTIFIED BY "DemoEgbolt_42" DEFAULT TABLESPACE users QUOTA 20M ON users';
  END IF;
  EXECUTE IMMEDIATE
    'GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE, CREATE TRIGGER, CREATE PROCEDURE, CREATE TYPE, CREATE JOB TO demo_egbolt';
END;
/
SELECT username FROM all_users WHERE username = 'DEMO_EGBOLT';
~~~

A várt kimenet egy DEMO_EGBOLT sor. A blokk után az adminisztrátori kapcsolat marad aktív. Végezd el a 3. pont szerinti belépést. Meglévő fióknál szükség esetén külön állíts be megfelelő kvótát, például adminisztrátorként: `ALTER USER demo_egbolt QUOTA 20M ON users;`. Más által használt vagy nagyobb kvótájú fiókra ne alkalmazd a demó kvótáját. A dinamikus DDL szövegének **belső** végén nincs pontosvessző, az EXECUTE IMMEDIATE utasítás **külső** végén van.

## Külön eset · a saját tesztsémát kifejezetten újra kell építeni

Ez az ág **a DEMO_EGBOLT minden objektumát és adatát törli**. Csak az erre kijelölt, eldobható sémánál futtasd, rendszergazdai kapcsolatból. Bontsd előtte a demófelhasználó összes nyitott kapcsolatát. ORA-01940 esetén a törlés nem történt meg. Az alábbi blokk csak a „felhasználó nem létezik” hibát nyeli el. Utána hajtsd végre a 2., majd a 3. pontot.

~~~sql
BEGIN
  EXECUTE IMMEDIATE 'DROP USER demo_egbolt CASCADE';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE <> -1918 THEN RAISE; END IF;
END;
/
~~~

---

**Ellenőrzés a továbblépés előtt.** A felhasználó és a CURRENT_SCHEMA a saját sémádra mutat.

[← Első lépések PL/SQL Developerben](../kliens.md) · [Következő → Mit írhatok az oszlop típusához és a VALUES után?](../../TABLA/peldak/adattipus.md) · [Elakadtam](../../HIBAKERESO/README.md)
