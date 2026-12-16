# Elakadtam – innen folytasd, ne találgass

[Vissza a léptetőhöz](START.md) · [Teljes ORA/PLS hibakódlista](../12-hibakereses.md) · [Újrafuttatás](../UJRAFUTTATAS.md)

A hiba megoldása után ugyanazt a lépést ellenőrizd újra. Nem kell az egész feladatsort újrafuttatni. Ha a létrehozás már sikerült, ne ismételd meg a DDL-t.

<a name="kapcsolat"></a>

## Nem tudok belépni / NO LISTENER
- ORA-12541: PowerShellben docker ps -a, saját konténer indítása, Test-NetConnection 127.0.0.1 -Port 1521.
- ORA-12514: szolgáltatásnév vagy induló adatbázis; listener állapot és log ellenőrzése.
- ORA-01017: felhasználó/jelszó ellenőrzése. A portteszt nem jelszóteszt.
[Kapcsolati útmutató](01.md#lepes-01-01) · [Részletes diagnosztika](../01-kornyezet.md#4-ora-12541-no-listener)

<a name="sema"></a>

## Létezik a séma / nem törölhető / nincs jog
ORA-01920: névütközés; ORA-01940: aktív kapcsolat; ORA-01031: hiányzó jog; ORA-01950: kvóta. Ellenőrizd SYSTEM-ként a konkrét sémát és a jogait. Csak saját eldobható sémát törölj, ha előírt. A jelszócsere nem törli a táblákat.
[Séma létezésének ellenőrzése](01.md#lepes-01-04) · [Jogosultságok](01.md#lepes-01-08) · [Sémareset variációk](../01-kornyezet.md#5-ha-a-séma-már-létezik)

<a name="objektum"></a>

## Tábla, trigger, sequence, oszlop nem létezik vagy már létezik
ORA-00942: nincs tábla vagy rossz séma. ORA-00955: név foglalt; ORA-00904: rossz oszlopnév. Ellenőrizd a SELECT USER FROM dual; és USER_OBJECTS, USER_TAB_COLUMNS nézeteket. Ne törölj automatikusan; a már elkészült helyes objektumot nem kell újra létrehozni.
[Táblák és oszlopok](12.md#lepes-12-02) · [Újrafuttatási döntések](../UJRAFUTTATAS.md) · [Táblák lépései](02.md)

<a name="adat"></a>

## INSERT, UPDATE, MERGE: hibás vagy duplikált adat
ORA-00001: ütköző PK/UNIQUE; ORA-02291: nincs hivatkozott szülő; ORA-02290: CHECK sérült; ORA-01400: kötelező mező hiányzik. Nézd meg a forrás- és céltábla azonosítóit, oszlopait, megszorításait. Módosítás előtt SELECT ugyanazzal a WHERE feltétellel; szükség esetén rollback az érvényes mentési pontra.
[Adatmódosítás](03.md) · [Megszorítások ellenőrzése](12.md#lepes-12-04)

<a name="eredmeny"></a>

## Lefutott, de nem ezt az eredményt vártam
Először SELECT csak a forrástábláról. Utána JOIN; ellenőrizd a párok számát. Csak ezután WHERE, GROUP BY, HAVING, analitika, rendezés. LEFT JOIN esetén COUNT(gyermek.id), nem COUNT(*), ha hiányzó kapcsolatra 0 kell. Ha a számított nézet más eredményt ad, nézd meg az alaptáblák aktuális adatait is.
[SELECT/JOIN fokozatosan](04.md#lepes-04-01) · [Csoportosítás](04.md#lepes-04-04) · [Analitika](04.md#lepes-04-08)

<a name="forditas"></a>

## Done üzenet, INVALID, PLS hiba, nincs konzolos eredmény
Először futtasd egyenként SQL Window-ban:
```sql
SELECT object_name,object_type,status FROM user_objects WHERE status='INVALID';
```
```sql
SELECT name,type,line,position,text FROM user_errors ORDER BY name,type,sequence;
```
Javítsd az első releváns hibát a mentett kódban, majd az egész CREATE OR REPLACE egységet fordítsd újra. PLS-00103: előző sor pontosvesszője, BEGIN/END, IF/LOOP. PLS-00306: paraméterlista. Ha VALID, de nincs output, lehet hogy csak létrehoztad, nem hívtad meg; Command Window-ban SET SERVEROUTPUT ON, majd külön meghívás.
[Fordítási hibák](12.md#lepes-12-05) · [PL/SQL és meghívás](05.md)

<a name="tipus"></a>

## Objektumtípus vagy lista nem működik
ORA-06531: lista inicializálása hiányzik, lista(). ORA-06533: EXTEND hiányzik. ORA-02303: függő típus vagy tábla miatt nem cserélhető; ellenőrizd a függőségeket, ne törölj adatot vakon. TYPE előbb, TYPE BODY utána, lista ezután.
[Típusok sorrendje](07.md#lepes-07-01) · [Lista kipróbálása](07.md#lepes-07-05) · [Újrafuttatás](../UJRAFUTTATAS.md)

<a name="tranzakcio"></a>

## Zárolás, várakozás, ROLLBACK probléma
ORA-00054: zárolt erőforrás; ORA-00060: holtpont; ORA-01086: nincs élő savepoint. Ellenőrizd, ugyanabban a munkamenetben vagy-e, és nem futott-e COMMIT vagy DDL a savepoint után. Saját gyakorló tranzakciót zárd le, ne szakíts meg idegen kapcsolatot.
[Zárolás és tranzakció](09.md#lepes-09-03) · [Tranzakciós szintaxis](../09-tranzakcio.md)

<a name="bind"></a>

## Dinamikus SQL: nincs minden bind / hibás lekérdezés
ORA-01008: a helyőrzők száma és USING értékek száma nem egyezik. Nézd meg a kiírt SQL szöveget. A feltétel nélküli ágban nincs USING; a kétfeltételes ágban két megfelelő érték van. A FETCH és SELECT oszlopszáma egyezzen. A szövegben ne legyen felesleges pontosvessző.
[Dinamikus SQL kipróbálása](10.md#lepes-10-02) · [Feltételek](10.md#lepes-10-03) · [Teljes függvény](10.md#lepes-10-07)

<a name="job"></a>

## Scheduler nem fut / job már létezik
ORA-27477: meglévő job; ORA-27486: jogosultság. Ellenőrizd USER_SCHEDULER_JOBS, az eljárás VALID állapotát és CREATE JOB jogot. A jobot kézzel futtatva külön ellenőrizd a céladatot; a szinkron futás nem mindig naplózódik.
[Scheduler lépések](11.md#lepes-11-01) · [Job ellenőrzés](11.md#lepes-11-07)

<a name="egyeb"></a>

## Egyéb hiba / XML / MongoDB
XML: ellenőrizd a tag-ek és XPath írásmódját. MongoDB: külön mongosh, nem SQL Window; a duplikált _id már létező dokumentumot jelent. Minden más esethez [teljes hibakódlista](../12-hibakereses.md).

## Ha még mindig nem sikerül (otthoni gyakorlás)
Jegyezd fel a fejezet/lépés számát, a futtatás helyét, a teljes hibaüzenetet, a várt és tényleges eredményt. A saját mentett kódodat nézd át. Ne publikálj jelszót, személyes vagy oktatói bizalmas adatot. A segédlet nem futtatja az Oracle-t és nem érzékeli automatikusan az eredményedet.

<a name="statisztika"></a>

## Dynamic Performance Tables not accessible / Automatic Statistics disabled
Ha a pontos üzenet ez és az SQL eredménye megjelenik, opcionális kliens-statisztika hiányzó jogosultsága lehet. OK, ha elérhető Don't show this message again. Ne adj emiatt adminjogot a saját sémának. Új kapcsolat ellenőrzése: SELECT USER, SYS_CONTEXT('USERENV','CURRENT_SCHEMA') FROM dual; mindkettőnek a várt sémanévnek kell lennie. [Kapcsolatváltás és .sql mentés](../01-kornyezet.md#6-új-kapcsolat-sql-fájl-mentése-és-dynamic-performance-tables-figyelmeztetés). Ha más hibát látsz, a teljes üzenetet ellenőrizd.

<a name="ora-00900"></a>

## ORA-00900 CREATE TABLE esetén
Próbáld a teljes utasítást új SQL Window-ban, F8-cal, pontosvessző és / nélkül. Command Window Editor-ban a pontosvessző szükséges, a / nem. A Markdown/diff jelöléseket ne futtasd. Ellenőrizd USER_TABLES-ben, nem jött-e már létre az objektum. [Részletes diagnosztika és fiktív példa](../12-hibakereses.md#ora-00900).

**Ha minden oszlop előtt SQL> prompt jelenik meg:** ne a Dialog konzolba illessz be több soros CREATE TABLE-t. Új Command Window → Editor → teljes kód pontosvesszővel → F8. [Részletes diagnosztika](../12-hibakereses.md#ora-00900).

<a name="ora-00955"></a>

## Table created, majd ORA-00955
A CREATE sikerült, majd a névütközés jelent meg. Dialogban SELECT * FROM muszer; → Enter, külön DESC muszer; → Enter. Ha a helyes tábla megvan, ne futtasd újra a CREATE-t. SQL Window-ban egyetlen önálló SELECT → F8. Az Editorban maradt régi scriptet ne futtasd újra véletlenül. [Részletes diagnosztika](../12-hibakereses.md#ora-00955) · [Törlés, ha valóban szükséges](TABLATORLES.md) · [Vissza a táblákhoz](02.md).

<a name="ismetelt-ddl"></a>

## Az összes CREATE és ALTER hibát dob, mert már létezik
ORA-00955 / ORA-02260 / ORA-02275 / ORA-02261 / ORA-02264 együtt gyakran a sikeresen lefutott script ismételt futását jelzi. Ne törölj! Új SQL Window → önálló USER_CONSTRAINTS lekérdezés → F8. Dialogban pontosvessző + Enter, ne F8-cal futtasd újra a régi Editort. [Részletes ellenőrzés és hibakódok](../12-hibakereses.md#ismetelt-ddl).

<a name="automatikus-id"></a>

## Automatikus ID nem a kért értéken indul / INSERT hibázik
A NEXTVAL és a próba INSERT fogyasztja a szekvencia értékét; ROLLBACK nem állítja vissza. Új NOCACHE sequence ellenőrzése USER_SEQUENCES.LAST_NUMBER, CACHE_SIZE, INCREMENT_BY. Trigger: USER_OBJECTS VALID és USER_TRIGGERS ENABLED. ORA-02291 esetén ellenőrizd a szülő ID-t, ORA-01400 esetén a kitöltést, ORA-04098 esetén USER_ERRORS, ORA-00001 esetén a már meglévő adatokat. Ne futtasd újra vagy COMMIT-old a részben sikertelen betöltést. [Teljes diagnosztika és óvatos helyreállítás](../03-dml.md#id-ellenorzes).

<a name="ismetelt-insert"></a>

## ORA-00001, de néhány INSERT sikeres
Az ismételt betöltésnél a UNIQUE megakadályozhatja a szülőrekordok duplikációját, miközben a gyermekrekordok új ID-val bekerülnek. Ellenőrizd az adatokat ugyanabban a sessionben. Csak az igazolt ismételt sorokat töröld; ne reseteld az egész sémát. Dialog: COMMIT; + Enter, ne F8. [Fiktív példa és biztonságos javítás](../03-dml.md#ismetelt-insert).
