# Újrafuttatás – ne akadjon el a meglévő objektumokon

[Vissza](README.md) · [Séma reset](01-kornyezet.md#5-ha-a-sema-mar-letezik)

Először döntsd el: a feladat törlést kér, csak újrafuttathatóságot kér vagy meg kell őrizni az adatot? Ezek nem azonosak. Csak saját eldobható gyakorlósémán végezz törlést. A DDL implicit commitot okoz.

| Objektum | Ismételhető megközelítés |
|---|---|
| USER | meglévő ellenőrzése; előírt resetnél DROP USER CASCADE és CREATE |
| TABLE | megőrzés esetén ellenőrzés és ALTER; resetnél függőségi sorrendben DROP és CREATE |
| CONSTRAINT | USER_CONSTRAINTS alapján ellenőrzés; ha létezik és helyes, ne add hozzá újra |
| SEQUENCE | megőrzéskor tovább használd, ne indítsd újra meglévő ID-k mellett |
| VIEW, PROCEDURE, FUNCTION, TRIGGER | CREATE OR REPLACE, majd VALID ellenőrzés |
| PACKAGE | CREATE OR REPLACE spec és body |
| SQL TYPE | függőségek ellenőrzése; csak kompatibilis újrafordítás vagy tudatos reset |
| INSERT | újrafuttatás duplikációt okozhat; ha előírt, kulcsalapú MERGE |
| INDEX, MATERIALIZED VIEW, GTT | ellenőrzés és szükség szerinti módosítás; nincs általános OR REPLACE |
| SCHEDULER JOB | létező job ellenőrzése, módosítása, vagy tudatos eltávolítása és újralétrehozása |

## Ellenőrzés
```sql
SELECT object_name,object_type,status FROM user_objects ORDER BY object_type,object_name;
SELECT constraint_name,table_name FROM user_constraints;
SELECT name,type,referenced_name,referenced_type FROM user_dependencies;
```

## Helyőrzős példa: feltételes táblaeldobás (adatvesztés!)
```sql
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE CEL_TABLA';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN RAISE; END IF;
END;
/
```
A -942 itt a nem létező tábla/nézet hibája. Csak a várt hibát kezeld; más hibát tovább kell dobni. Példa: saját üres labor_teszt táblára cseréld a CEL_TABLA nevet, majd CREATE TABLE labor_teszt(id NUMBER PRIMARY KEY);. Egyéb szülő-gyermek függőségnél a gyermekobjektumokat előbb kell kezelni.

## Sequence, index – külön példák
```sql
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_labor_teszt';
EXCEPTION WHEN OTHERS THEN
    IF SQLCODE != -2289 THEN RAISE; END IF;
END;
/
CREATE SEQUENCE seq_labor_teszt START WITH 1;
```
Csak külön tesztszekvencia, nem meglévő üzleti rekordok azonosítójához. DROP INDEX esetén a hiányzó index hibakódja -1418. DROP USER esetén -1918. Egy általános WHEN OTHERS THEN NULL eltakarhatja a tényleges hibát, ne használd.

## CREATE OR REPLACE után
```sql
SELECT name,type,line,position,text FROM user_errors ORDER BY name,sequence;
SELECT object_name,object_type,status FROM user_objects WHERE status='INVALID';
```
A tényleges futtatás Oracle 11g R2 saját tesztkörnyezetben ellenőrizendő.

## Táblák megőrzése vagy törlése
[Teljes táblatörlési léptető](lepesek/TABLATORLES.md): ORA-00955 ellenőrzése, DROP TABLE, CASCADE CONSTRAINTS, PURGE, TRUNCATE, DELETE, feltételes DROP, függőségek, lomtár. A már helyes objektumot őrizd meg. Csak a feladat szerinti saját eldobható objektumot töröld.
