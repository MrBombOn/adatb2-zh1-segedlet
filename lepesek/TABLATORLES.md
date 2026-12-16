# Táblák törlése, kiürítése, újralétrehozása – lépésről lépésre

[Vissza a táblákhoz](02.md) · [Közös léptető](START.md) · [Hibakeresés](ELAKADTAM.md#ora-00955)

**Felismerés:** „töröld a táblát”, „ürítsd ki”, „ha létezik, dobd el”, „újrafuttatható”, „már létezik”, „ORA-00955”, „ORA-02449”. A példa saját fiktív LABOR_TORLES teszttáblán dolgozik. Ne töröld az éppen elkészült feladat tábláit csak azért, mert már léteznek!

| Ha ezt kérik | Megoldás | Megmarad a szerkezet? | ROLLBACK? |
|---|---|---|---|
| Bizonyos rekordok törlése | DELETE FROM … WHERE … | igen | COMMIT előtt igen |
| Minden rekord törlése | DELETE FROM … | igen | COMMIT előtt igen |
| Gyors kiürítés | TRUNCATE TABLE … | igen | nem |
| A tábla megszüntetése | DROP TABLE … | nem | nem |
| Tábla és rá hivatkozó FK-k eltávolítása | DROP TABLE … CASCADE CONSTRAINTS | nem | nem |
| Lomtár kihagyása | DROP TABLE … PURGE | nem | nem |
| Törlés, csak ha létezik | PL/SQL EXECUTE IMMEDIATE + ORA-00942 kezelése | nem | nem |

## 1. Ellenőrizd a sémát és a táblákat (SQL Window, F8)

```sql
SELECT USER FROM dual
```

```sql
SELECT table_name FROM user_tables ORDER BY table_name
```

Ellenőrizd, hogy a saját gyakorlósémádban vagy. A tábla névütközésénél a USER_OBJECTS nézetből az objektum típusát is ellenőrizd; lehet, hogy nem is tábla.

## 2. Hozz létre egy külön teszttáblát (Command Window → Editor → F8)

```sql
CREATE TABLE labor_torles(id NUMBER PRIMARY KEY, megnevezes VARCHAR2(100));
INSERT INTO labor_torles VALUES(1,'Minta');
INSERT INTO labor_torles VALUES(2,'Proba');
COMMIT;
```

**Ellenőrzés:** Table created, két beszúrás. Ha már létezik, ellenőrizd az adatokat, ne ismételd meg a DDL-t.

```diff
- labor_torles → TABLA_NEV
- id → ELSODLEGES_KULCS
```

A nevek a feladatból, a tesztértékek a saját gyakorlóadatokból jönnek. A következő példák külön alternatívák, nem egyetlen kötelező script.

## 3. Adatok ellenőrzése

Dialog fülön egyetlen parancs, Enter:

```sql
DESC labor_torles;
```

```sql
SELECT * FROM labor_torles;
```

Elvárt két oszlop és két rekord. A DESC kliensparancs, nem általános SQL; SQL Window-ban helyette USER_TAB_COLUMNS lekérdezhető.

## 4. DELETE – egy rekord, majd visszavonás

Command Window Editor, az egész teszt egy munkamenetben:

```sql
SAVEPOINT torles_teszt;
DELETE FROM labor_torles WHERE id=1;
SELECT COUNT(*) FROM labor_torles;
ROLLBACK TO torles_teszt;
SELECT COUNT(*) FROM labor_torles;
```

Elvárt 1, majd 2. WHERE nélkül minden rekord törlődik. A törlést COMMIT előtt vissza lehet vonni; DDL implicit commitot okozhat.

```diff
- labor_torles → CEL_TABLA
- id=1 → A FELADATBAN MEGADOTT SZURES
```

Ha „csak azokat, amelyek…” szerepel a kérdésben, a WHERE feltételt abból állítsd össze.

## 5. TRUNCATE – minden rekord eltávolítása

```sql
TRUNCATE TABLE labor_torles;
SELECT COUNT(*) FROM labor_torles;
```

Elvárt 0. A tábla és megszorításai megmaradnak. Nem vonható vissza ROLLBACK-kal. Oracle 11g-ben engedélyezett, más táblából rá hivatkozó FK esetén a TRUNCATE akkor is akadályba ütközhet, ha a gyermek üres (ORA-02266); ne kapcsold ki automatikusan a megszorításokat.

## 6. DROP – a tábla szerkezetével együtt

Általános minta:

```sql
DROP TABLE TABLA_NEV;
```

Fiktív példa:

```sql
DROP TABLE labor_torles;
```

```diff
- TABLA_NEV → labor_torles
```

Elvárt Table dropped. Ellenőrzés külön SQL Window-ban:

```sql
SELECT table_name FROM user_tables WHERE table_name='LABOR_TORLES'
```

0 sor. A DROP a táblához tartozó megszorításokat és indexeket, triggereket is megszüntetheti. A külön sequence nem törlődik vele. Függő nézetek és programok INVALID-dá válhatnak. ROLLBACK nem állítja vissza.

## 7. Függőségek: idegen kulcs miatt nem törölhető

Ellenőrzés ugyanazon sémában:

Az Oracle idézőjel nélkül létrehozott objektumneveit nagybetűvel tárolja a szótárban.

```sql
SELECT p.table_name AS szulo,c.table_name AS gyermek,c.constraint_name AS fk_nev
FROM user_constraints c JOIN user_constraints p
ON p.constraint_name=c.r_constraint_name AND c.r_owner=p.owner
WHERE c.constraint_type='R' AND p.table_name='ALLOMAS';
```

Ha az összes saját eldobható kapcsolódó táblát törölni akarod, először a gyermeket, utána a szülőt: például a külön tesztmodellben a részlettábla → kapcsolódó tábla → szülőtábla. Ha csak a szülőt kell törölni és a hivatkozó megszorítások eltávolítása kifejezetten megengedett:

```sql
DROP TABLE TABLA_NEV CASCADE CONSTRAINTS;
```

A CASCADE CONSTRAINTS a bejövő külső kulcsokat távolítja el, nem a gyermektáblákat és nem a gyermekrekordokat. A gyermektáblák elvesztik ezeket a kapcsolatokat; szükség esetén újra létre kell hozni őket.

```sql
DROP TABLE TABLA_NEV CASCADE CONSTRAINTS PURGE;
```

PURGE kihagyja az Oracle lomtárát, ezért nem ajánlott alapértelmezésként. Csak kifejezetten végleges törléshez.

## 8. Újrafuttatható törlés – ha létezik, törölje

Általános PL/SQL minta, Command Window Editor:

```sql
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE TABLA_NEV';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
```

```diff
- TABLA_NEV → labor_torles
```

Fiktív teljes példa: a már törölt teszttábla miatt sem áll meg, és újra létrehozza azt.

```sql
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE labor_torles';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE labor_torles(id NUMBER PRIMARY KEY, megnevezes VARCHAR2(100));
```

A -942 a hiányzó tábla/nézet hibakódja. A többi hibát továbbdobja; ORA-02449 esetén előbb a függőséget rendezd, ne adj vakon CASCADE-ot. A teljes blokk ismételt futása törli az előző táblát és adatokat. Csak akkor megfelelő, ha ezt kéri a feladat, nem akkor, ha meg kell őrizni az adatokat. A hibás DROP után ne folytasd a CREATE-t, amíg nem javítottad az okot.

## 9. Ha véletlenül törölted

Ha a recycle bin engedélyezett és a tábla oda került (nem PURGE), megpróbálható:

```sql
SELECT original_name,object_name,type FROM user_recyclebin;
```

```sql
FLASHBACK TABLE labor_torles TO BEFORE DROP;
```

Ez nem garantált mentés, és a hivatkozó FK-kat, függő objektumokat külön ellenőrizni kell. Ha PURGE történt, ebből a lomtárból nem állítható vissza. A forrás SQL-t mindig tartsd meg.

## 10. Hibák és továbblépés

- [ORA-00955: a név már foglalt](ELAKADTAM.md#ora-00955)
- ORA-00942: nincs ilyen tábla (ellenőrizd a sémát és nevet).
- ORA-02449: másik tábla FK-ja a törlendő tábla kulcsára mutat.
- ORA-02266: hivatkozott kulcs miatt TRUNCATE nem lehetséges.
- ORA-00054: erőforrás zárolt, saját tranzakciót zárd le.

[ÉRTEM → vissza a táblák létrehozásához](02.md) · [Nem értem a megszorításokat](FOGALMAK.md#kulcsok) · [Újrafuttatás](../UJRAFUTTATAS.md)

Forrás: [Oracle DROP TABLE dokumentáció](https://docs.oracle.com/en/database/oracle/oracle-database/19/sqlrf/DROP-TABLE.html), [ORA-02449](https://docs.oracle.com/en/error-help/db/ora-02449/). A példák Oracle 11g R2 szintaxisra épülnek, tényleges helyi futtatásuk nem történt meg.
