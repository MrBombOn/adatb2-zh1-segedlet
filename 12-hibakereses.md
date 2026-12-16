# 12 – Hibakeresés, gyors javítás

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/12.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.
[Vissza](README.md)

## Minden CREATE után ellenőrizd

SQL Window, F8:
```sql
SELECT USER FROM dual;
SELECT object_name,object_type,status
FROM user_objects WHERE status='INVALID' ORDER BY object_type,object_name;
SELECT name,type,line,position,text
FROM user_errors ORDER BY name,type,sequence;
```
A Done üzenet nem bizonyítja, hogy a PL/SQL program VALID. Ha INVALID, javítsd a forráskódban a konkrét hibás sort, ments, futtasd újra a CREATE OR REPLACE utasítást. Ne csak újrafordítsd a változatlan hibás kódot.

```sql
SELECT table_name FROM user_tables ORDER BY table_name;
SELECT table_name,column_name,data_type,data_length,nullable
FROM user_tab_columns WHERE table_name='MUSZER' ORDER BY column_id;
SELECT table_name,constraint_name,constraint_type,status
FROM user_constraints ORDER BY table_name,constraint_name;
SELECT sequence_name FROM user_sequences;
SELECT trigger_name,status FROM user_triggers;
SELECT object_name,object_type,status FROM user_objects ORDER BY object_type,object_name;
```

## Feladat közben kapott hibaüzenetek

| Kód | Mi történt? | Mit ellenőrizz? |
|---|---|---|
| ORA-00942 | tábla/nézet hiányzik | USER, table_name, helyes schema, GRANT |
| ORA-00904 | érvénytelen azonosító | pontos oszlopnév, alias, idézőjel |
| ORA-00918 | nem egyértelmű oszlop | t.id, u.id különböző táblaaliasok |
| ORA-00907 | zárójel hiányzik | függvények, CREATE TABLE zárójelek |
| ORA-00933 | hibás SQL-vég | ; /, rossz szintaxis, 11g-ben nincs LIMIT |
| ORA-00979 | nem GROUP BY kifejezés | minden nem aggregált oszlop csoportosítva |
| ORA-00955 | objektumnév már foglalt | user_objects, egyszeri DDL vagy OR REPLACE ahol támogatott |
| ORA-01031 | nincs jog | megfelelő GRANT adminisztrátortól |
| ORA-01950 | nincs kvóta | tablespace-kvóta |
| ORA-01940 | user aktív | a saját törlendő user kapcsolatait zárd be |
| ORA-00001 | PK/UNIQUE duplikált | azonosító, sequence kezdőérték, duplikált INSERT |
| ORA-01400 | kötelező mező NULL | INSERT oszloplista, trigger |
| ORA-01438 | NUMBER pontosság túllépése | NUMBER(p,s), szám nagysága |
| ORA-01722 | nem szám | TO_NUMBER, adattípus, implicit konverzió |
| ORA-01861 | dátummaszk eltér | DATE literál vagy TO_DATE pontos maszkkal |
| ORA-12899 | túl hosszú szöveg | VARCHAR2 hossz, bájt/karakter |
| ORA-02290 | CHECK megsértve | pozitivitás, LENGTH, megengedett értékek |
| ORA-02291 | FK szülő hiányzik | szülő beszúrása, pontos ID |
| ORA-02292 | gyerek miatt törlés tilos | kapcsolat, helyes törlési sorrend |
| ORA-01403 | NO_DATA_FOUND | SELECT INTO nulla találat, kezelj külön ágat |
| ORA-01422 | TOO_MANY_ROWS | SELECT INTO több találat, helyes WHERE vagy kurzor |
| ORA-01489 | LISTAGG túl hosszú | 11g SQL 4000 bájt, szöveghossz/alternatív CLOB |
| ORA-06502 | PL/SQL értékhiba | változóhossz, típus, konverzió |
| ORA-06503 | FUNCTION nem tért vissza | minden normál ág RETURN érték |
| ORA-06531 | nem inicializált kollekció | v_lista := TIPUS_LISTA() |
| ORA-06533 | túl nagy index | EXTEND, LAST |
| ORA-06530 | nem inicializált objektum | konstruktor meghívása |
| ORA-01008 | nincs minden bind megadva | SQL :b és USING sorrend, darab |
| ORA-01001 | invalid cursor | OPEN, FETCH, CLOSE sorrend |
| ORA-00054 | zárolt erőforrás | saját tranzakció lezárása, NOWAIT |
| ORA-00060 | holtpont | azonos zárolási sorrend, tranzakció újrakezelése |
| ORA-01086 | savepoint nem él | COMMIT/DDL után eltűnik |
| ORA-04063 / 06575 | függő objektum invalid | user_errors az érintett objektumra |
| ORA-04091 | mutating table | row trigger ne olvassa saját tábláját |
| ORA-04068 | package állapot elveszett | új session / újrapróbálás módosítás után |
| ORA-02303 | függő SQL-típus | függő objektumok miatt típuscsere akadályozott |
| PLS-00103 | szintaktikai tokenhiba | előző sor ;, BEGIN/END, IF/LOOP |
| PLS-00201 | nem deklarált név | deklaráció, séma, jogosultság |
| PLS-00306 | hibás paraméterlista | típus, sorrend, darab, OUT változó |
| PLS-00323 | hiányzó csomagbeli implementáció | spec és body aláírások |

## Új példa – hibás oszlopnév, javítás
```sql
-- Hibás (szándékosan, külön futtasd): SELECT tartomanyy FROM muszer;
SELECT column_name FROM user_tab_columns WHERE table_name='MUSZER';
-- Javított:
SELECT tartomany FROM muszer;
```
Hibakereséskor először a tényleges oszlopneveket ellenőrizd. PLS-00103 esetén gyakran az előző sor hibás, nem az, amelyre mutat.

## Tesztelési sorrend minden feladathoz
1. USER helyes? 2. Alaptáblák léteznek? 3. INSERT adatok és kapcsolatok stimmelnek? 4. Futtasd a saját egységet. 5. USER_ERRORS üres és objektum VALID? 6. Egy sikeres, egy nem létező, egy NULL/határérték bemenet. 7. DML-nél nézd meg az előtte-utána eredményt, tesztet rollbackeld. 8. Mentsd a forrásfájlt. Eljáráskonzolhoz SET SERVEROUTPUT ON. A hivatalos szabály szerint INVALID/szintaktikai hiba az adott feladatot 0 pontossá teszi; részpont nem garantált.

## Kapcsolat és újrafuttatás
ORA-12541 (NO LISTENER), ORA-12154, ORA-12514: [kapcsolati hibák](01-kornyezet.md#4-ora-12541-no-listener). ORA-01940, ORA-01920, ORA-01918: [séma reset](01-kornyezet.md#5-ha-a-séma-már-létezik). ORA-00955, ORA-00001, ORA-02303, ismételt futás: [objektumtípusonkénti döntési útmutató](UJRAFUTTATAS.md).

## Dynamic Performance Tables not accessible
Ha az üzenet Automatic Statistics disabled for this session, és a SELECT USER FROM dual; rendesen eredményt ad, valószínűleg opcionális kliens-statisztikai jogosultság hiányzik. Ez nem önmagában hibás séma vagy sikertelen lekérdezés. OK / Don't show this message again (ha van). Nem kell emiatt szélesebb jogosultságot adni. [Kapcsolatváltás és mentés](01-kornyezet.md#6-új-kapcsolat-sql-fájl-mentése-és-dynamic-performance-tables-figyelmeztetés) · [Elakadtam](lepesek/ELAKADTAM.md#statisztika).

<a name="ora-00900"></a>

## ORA-00900 – invalid SQL statement, CREATE TABLE futtatásakor

A hibakód nem bizonyítja önmagában, hogy a CREATE TABLE szerkezete hibás: az Oracle nem ismerte fel a ténylegesen elküldött utasítást. Először ellenőrizd a futtatási ablakot, a kijelölést és a másolt szöveget.

1. File → New → SQL Window; a saját gyakorlósémában futtasd F8-cal a SELECT USER FROM dual utasítást.
2. Tiszta SQL Window-ban, kijelölés nélkül, egyetlen teljes CREATE TABLE utasítást próbálj ki, pontosvessző és / nélkül. Példa (új fiktív tábla, nem ZH-megoldás):

```sql
CREATE TABLE labor_sql_proba (
    id NUMBER,
    nev VARCHAR2(100) CONSTRAINT labor_sql_proba_nev_nn NOT NULL
)
```

3. Command Window → Editor esetén az SQL utasítás végére pontosvessző kerül: CREATE TABLE ... (...);. A / külön sorban a PL/SQL egységek lezárásához kell, egyszerű CREATE TABLE után ne add hozzá.
4. Ne másolj Markdown kódkeretet (három backtick), diff jelölést, felsorolást vagy magyarázatot a futtatandó SQL-be. Ne futtass csak egy oszlopdeklarációt vagy a CREATE TABLE utasítás egy részét.
5. Ellenőrizd, hogy létrejött-e a tábla, külön SQL Window-ban:

```sql
SELECT table_name FROM user_tables WHERE table_name='LABOR_SQL_PROBA'
```

Ha megjelenik, sikerült, ne ismételd meg a CREATE-t. Ha ORA-00955 jön, ellenőrizd a már létező objektumot, ne töröld automatikusan. Ha ORA-00900 továbbra is fennáll, ellenőrizd a teljes ténylegesen elküldött utasítást, a kliens ablakát és a kijelölést; a hiba pontos oka ezek nélkül nem állapítható meg. A teszt táblát csak saját eldobható gyakorlósémában hozd létre, és csak akkor töröld, ha biztosan a saját tesztobjektumod.

[Oracle hivatalos hibaleírás](https://docs.oracle.com/error-help/db/ora-00900/).


### Árulkodó jel: minden oszlop előtt új SQL> prompt jelenik meg

Ha a konzol `SQL> CREATE TABLE ...`, majd egy-egy oszlopdeklaráció előtt ismét `SQL>` promptot mutat, a kliens valószínűleg több külön utasításként dolgozza fel a bemásolt kódot. A `2`, `3` stb. folytatási sorszámok és az `SQL>` prompt nem a forráskód részei. Nyiss új Command Window-t, válaszd az **Editor** fület (ne a Dialog fület), illeszd be a teljes CREATE TABLE utasítást egyszerre, pontosvesszővel a végén, és nyomj F8-at. A futtatás ezután a Dialog fülre válthat, ez normális. Az előző SELECT-et is pontosvesszővel zárd, ha Command Window-ban használod. Egy SQL Window-ban alternatívaként egyetlen teljes utasítást futtass. Ellenőrizd a USER_TABLES-ben az eredményt; ne ismételd meg a sikeres CREATE-t. A konkrét tördelési ok a szerkesztő megtekintése nélkül nem bizonyított.

[PL/SQL Developer 12 kézikönyv – Command Window](https://www.manualzz.com/doc/31790024/allround-automations-12.0-pl-sql-developer-user-s-guide).

<a name="ora-00955"></a>

## ORA-00955 a sikeres CREATE TABLE után

Ha először `Table created` jelent meg, majd ORA-00955, a második CREATE valószínűleg ugyanazt a már létrehozott objektumot próbálta létrehozni. Nem kell automatikusan törölni vagy elölről kezdeni.

1. Command Window **Dialog** fülén írj be egyetlen parancsot, pontosvesszővel, majd Enter (ne F8, ha az Editorban még a CREATE script van).
2. A SELECT és a DESC külön futtatandó; a SELECT végén ne maradjon le a pontosvessző a Dialogban.

```sql
SELECT * FROM muszer;
```

```sql
DESC muszer;
```

A DESC a kliens parancsa, az oszlopneveket/típusokat mutatja. Új SQL Window-ban F8-cal önálló SELECT-et futtass, például:

```sql
SELECT object_name,object_type,status
FROM user_objects WHERE object_name='MUSZER'
```

```sql
SELECT column_name,data_type,data_length,data_precision,data_scale,nullable
FROM user_tab_columns WHERE table_name='MUSZER' ORDER BY column_id
```

**Table created**: siker. **0 rows selected**: a lekérdezés sikerült, a tábla üres. **ORA-00955**: a név már foglalt (nem feltétlenül tábla; ellenőrizd USER_OBJECTS-ban). Ha a megfelelő tábla és oszlopok léteznek, térj vissza a következő létrehozandó objektumhoz. A sikeres DDL-t őrizd meg a mentett SQL-forrásban, de ne futtasd újra. A teljes konzolkimenet és a pontos kattintások ismerete nélkül a megismételt futtatás konkrét mechanizmusa nem bizonyított.

[Ha valóban törlést kér a feladat: lépésenkénti DROP/DELETE/TRUNCATE](lepesek/TABLATORLES.md).

<a name="ismetelt-ddl"></a>

## Egyszerre ORA-00955, ORA-02260, ORA-02275, ORA-02261, ORA-02264

Ha egy korábban sikeresen futtatott CREATE/ALTER script ismét lefut, az összes objektumra névütközés vagy meglévő megszorítás hibája jöhet. Ez nem igazolja önmagában a megszorítások helyességét; ellenőrizd a tényleges állapotot. ORA-00955: objektumnév foglalt; ORA-02260: a táblának már van PK-ja; ORA-02275: ilyen FK már létezik; ORA-02261: ilyen egyedi vagy elsődleges kulcs már létezik; ORA-02264: megszorításnév foglalt. Ne törölj és ne futtasd újra automatikusan a scriptet.

**Futtatási csapda:** ha a Dialogban a SELECT végéről lemarad a pontosvessző, az utasítás befejezésére várhat. F8 a Command Window Editor scriptjét ismét futtathatja. Dialog: egy teljes parancs pontosvesszővel, Enter; Editor: teljes script F8; külön SQL Window: önálló SELECT F8. Ellenőrzésre a legbiztosabb egy új SQL Window.

Fiktív kutatólabos példa (a saját táblanevekhez igazítandó):

```sql
SELECT c.table_name,c.constraint_name,c.constraint_type,cc.column_name,c.status,c.validated
FROM user_constraints c
JOIN user_cons_columns cc ON cc.constraint_name=c.constraint_name
WHERE c.table_name IN ('ALLOMAS','MUSZER','MERES')
ORDER BY c.table_name,c.constraint_type,c.constraint_name,cc.position
```

Külön ellenőrizd a feltételeket:

```sql
SELECT table_name,constraint_name,search_condition
FROM user_constraints
WHERE constraint_type='C' AND table_name IN ('ALLOMAS','MUSZER','MERES')
```

A P/R/U/C darabszám a konkrét követelményekből számítandó. A C típus a NOT NULL és CHECK megszorításokat egyaránt tartalmazza; a PK nem igényel külön NOT NULL megszorítást. ENABLED és VALIDATED állapotot várunk. A darabszám nem igazolja a konkrét oszlopokat vagy a CHECK kifejezéseket. Ha minden helyes, mentsd a forrásfájlt, és lépj tovább. A helyi kliens pontos viselkedése és az adatbázis állapota a konzolkimenetből csak következtethető.

## ORA-00001 és sikeres INSERT vegyesen
Ismételt betöltéskor a UNIQUE/PK-val védett rekordok hibázhatnak, más táblákba új ID-val ismét bekerülhetnek az adatok. Ne futtasd újra az INSERT fájlt. Az eredeti és ismételt rekordokat azonosítsd ugyanabban a sessionben, csak a bizonyított felesleges ID-kat töröld, ellenőrizd az eredményt, utána COMMIT. A sequence fogyasztását a hibás INSERT és ROLLBACK sem állítja vissza. [Részletes helyreállítás](03-dml.md#ismetelt-insert).
