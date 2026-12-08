# 0 · Saját séma egy elkülönített gyakorlóadatbázisban

[Vissza a futtatási sorrendhez](README.md)

Oracle-ben a felhasználó létrehozásával ugyanilyen nevű séma jön létre. Ha kaptál üres sémát, csatlakozz hozzá és ugorj a [táblákhoz](kulcs.md). Az alábbi adminisztrátori szkript a kizárólag erre létrehozott **DEMO_EGBOLT** felhasználót minden objektumával együtt újraépíti. Előtte bontsd a gyakorlófelhasználó nyitott kapcsolatait. A USERS táblatérnek léteznie kell. A jelszó helyi gyakorlóérték.

~~~sql
BEGIN
  EXECUTE IMMEDIATE 'DROP USER demo_egbolt CASCADE';
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE <> -1918 THEN RAISE; END IF;
END;
/
CREATE USER demo_egbolt IDENTIFIED BY "DemoEgbolt_42"
  DEFAULT TABLESPACE users QUOTA 20M ON users;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE,
      CREATE TRIGGER, CREATE PROCEDURE, CREATE TYPE, CREATE JOB
TO demo_egbolt;
~~~

1. A -1918 jelentése „nincs ilyen felhasználó”. Első futtatáskor ez várt állapot. Más hiba továbbjut, például ha maradt nyitott munkamenet.
2. Nyiss **új kapcsolatot** az új névvel és jelszóval, ugyanarra az adatbázisra. A CURRENT_SCHEMA átállítása csak a nevek feloldását változtatja meg, a bejelentkezett felhasználó jogait nem.
3. Ellenőrizd a nevet, a sémát és a szükséges jogokat. Triggerhez CREATE TRIGGER, ütemezőhöz CREATE JOB kell. Egy kapott inicializáló szkriptből ezek hiányozhatnak.

~~~sql
SELECT USER, SYS_CONTEXT('USERENV','CURRENT_SCHEMA') AS sema FROM dual;
SELECT privilege FROM session_privs ORDER BY privilege;
~~~
