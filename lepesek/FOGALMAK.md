# Kattintható SQL-fogalomtár

[Vissza a léptetőhöz](START.md) · [Feladatszöveg-kereső](../README.md) · [Hibakeresés](ELAKADTAM.md)

A lépéseknél a konkrét kulcsszóra kattintva ide jutsz. A rövid magyarázat után a teljes fejezetben található a szaknyelvi minta, a fiktív példa és a variációk. A böngésző Vissza gombjával visszatérhetsz a megkezdett lépéshez.

<a name="kapcsolat"></a>

## Docker, listener, port

A Docker konténerben fut az adatbázis; a listener fogadja az Oracle hálózati kapcsolatot. A host 1521-es portja csak akkor elérhető, ha a konténer fut és a port publikált. A True portteszt még nem bizonyítja a sikeres Oracle belépést.

[Tovább: teljes szintaxis, példa és variációk](../01-kornyezet.md#4-ora-12541-no-listener) · [Vissza a léptetőhöz](START.md)

<a name="sema"></a>

## USER, séma, DUAL

A felhasználó birtokolja a séma objektumait. SELECT USER FROM dual; megmondja, kivel kapcsolódtál. A DUAL egysoros Oracle segédtábla. DBA_USERS adminisztrátori nézet; USER_TABLES az aktuális felhasználó saját tábláit sorolja.

[Tovább: teljes szintaxis, példa és variációk](../01-kornyezet.md) · [Vissza a léptetőhöz](START.md)

<a name="reset"></a>

## DROP, CREATE USER, CASCADE

A DROP USER CASCADE az egész saját gyakorlósémát és objektumait törli, nem csak kijelentkeztet. Ha megőrzés kell, ne törölj. A feltételes törlés csak a létező sémára fut. Aktív kapcsolatok esetén előbb zárd le azokat.

[Tovább: teljes szintaxis, példa és variációk](../01-kornyezet.md#5-ha-a-séma-már-létezik) · [Vissza a léptetőhöz](START.md)

<a name="jogok"></a>

## GRANT, QUOTA

CREATE SESSION a belépéshez, CREATE TABLE a táblákhoz, CREATE PROCEDURE a PL/SQL egységekhez, CREATE TYPE a saját SQL-típusokhoz. A QUOTA a tablespace tárhelyének használatát szabályozza. A konkrét jogot az admin adja.

[Tovább: teljes szintaxis, példa és variációk](../01-kornyezet.md) · [Vissza a léptetőhöz](START.md)

<a name="tipus"></a>

## NUMBER, VARCHAR2, CHAR, DATE

NUMBER(p,s): összesen p számjegy, s tizedesjegy. VARCHAR2 változó hosszú szöveg, CHAR fix hossz. DATE időrészt is tárol. A hossz és a pontosság a feladatszövegből jön, a paraméter deklarációjában VARCHAR2 méret nélkül áll.

[Tovább: teljes szintaxis, példa és variációk](../02-tablak.md) · [Vissza a léptetőhöz](START.md)

<a name="kulcsok"></a>

## PK, FK, UNIQUE, CHECK, NOT NULL

PK: egyedi és nem NULL; FK: létező szülőre hivatkozik; UNIQUE: egyediség; CHECK: feltétel; NOT NULL: kötelező. CHECK önmagában nem tiltja a NULL-t. A szülőtábla és annak kulcsa legyen kész a FK előtt.

[Tovább: teljes szintaxis, példa és variációk](../02-tablak.md) · [Vissza a léptetőhöz](START.md)

<a name="ddl"></a>

## CREATE, ALTER, OR REPLACE

A DDL objektumot hoz létre vagy módosít, implicit commitot okozhat. CREATE TABLE/SEQUENCE nem OR REPLACE; VIEW és PL/SQL programok általában újrafordíthatók. Ha létezik, előbb ellenőrizd, ne töröld automatikusan.

[Tovább: teljes szintaxis, példa és variációk](../UJRAFUTTATAS.md) · [Vissza a léptetőhöz](START.md)

<a name="sequence"></a>

## SEQUENCE, NEXTVAL, TRIGGER

A sequence számot oszt ki, a BEFORE INSERT sortrigger a :NEW.id mezőbe írja. A START WITH a legelső érték. NEXTVAL rollback után sem kerül vissza, ezért az adatfeltöltés előtt ne teszteld külön.

[Tovább: teljes szintaxis, példa és variációk](../03-dml.md) · [Vissza a léptetőhöz](START.md)

<a name="datum"></a>

## SYSDATE, TRUNC, ADD_MONTHS

SYSDATE az aktuális dátum és idő, TRUNC(SYSDATE) ma éjfél. +N napot ad hozzá, ADD_MONTHS(dátum,-N) N hónapot von le. DATE 'YYYY-MM-DD' rögzített dátum, TO_DATE explicit formátummal alakít szöveget.

[Tovább: teljes szintaxis, példa és variációk](../03-dml.md) · [Vissza a léptetőhöz](START.md)

<a name="insert"></a>

## INSERT ALL, INSERT FIRST, CTAS

INSERT ALL minden megfelelő ágat végrehajthat, INSERT FIRST az első igaz ágat. A SELECT 1 FROM dual a többszörös INSERT lezáró forrása. CTAS WHERE 1=0 üres másolatszerkezetet hoz létre, nem minden megszorítást másol át.

[Tovább: teljes szintaxis, példa és variációk](../03-dml.md) · [Vissza a léptetőhöz](START.md)

<a name="update"></a>

## UPDATE, EXISTS, IN

UPDATE SET módosít, WHERE kiválasztja a sorokat. Emelés N%-kal: * (1+N/100); csökkentés: * (1-N/100). EXISTS legalább egy megfelelő kapcsolódó sort keres. Módosítás előtt ugyanazzal a WHERE-rel SELECT-et futtass.

[Tovább: teljes szintaxis, példa és variációk](../03-dml.md) · [Vissza a léptetőhöz](START.md)

<a name="merge"></a>

## MERGE, MATCHED, NOT MATCHED

MERGE INTO cél USING forrás ON(kulcs). WHEN NOT MATCHED THEN INSERT csak a hiányzókat, WHEN MATCHED THEN UPDATE a létezőket módosítja. Ha csak beszúrást kérnek, ne adj UPDATE ágat. Ellenőrizd kétszeri futtatással.

[Tovább: teljes szintaxis, példa és variációk](../03-dml.md) · [Vissza a léptetőhöz](START.md)

<a name="select"></a>

## SELECT, FROM, WHERE, ORDER BY

SELECT: mit jeleníts meg; FROM: honnan; WHERE: mely sorok; ORDER BY: milyen sorrend. ASC növekvő, DESC csökkenő. A SELECT önmagában nem módosít adatot. Alias a táblák rövid neve, pl. m.id.

[Tovább: teljes szintaxis, példa és variációk](../04-lekerdezes.md) · [Vissza a léptetőhöz](START.md)

<a name="join"></a>

## JOIN, LEFT JOIN, ON

JOIN csak egyező párokat ad. LEFT JOIN minden bal oldali sort megőriz; hiányzó jobb oldalnál NULL. ON-ban az FK-t a megfelelő szülő PK-jával kapcsolod. A jobb oldal WHERE feltétele eltüntetheti a pár nélküli sort.

[Tovább: teljes szintaxis, példa és variációk](../04-lekerdezes.md) · [Vissza a léptetőhöz](START.md)

<a name="null"></a>

## NULL, NVL, COALESCE

NULL hiányzó érték, nem nulla. IS NULL vagy IS NOT NULL vizsgálja; NVL(oszlop,pótlás) helyettesít. COALESCE az első nem NULL értéket adja. Az Oracle üres szövege is NULL.

[Tovább: teljes szintaxis, példa és variációk](../04-lekerdezes.md) · [Vissza a léptetőhöz](START.md)

<a name="aggregacio"></a>

## COUNT, SUM, AVG, GROUP BY, HAVING

GROUP BY csoportokra vonja össze a sorokat. COUNT(*) sorokat számol, COUNT(gyermek.id) LEFT JOIN esetén a hiányzó gyermeket nem. SUM összeg, AVG átlag, MIN/MAX szélsőérték. HAVING a csoportot, WHERE az eredeti sort szűri.

[Tovább: teljes szintaxis, példa és variációk](../04-lekerdezes.md) · [Vissza a léptetőhöz](START.md)

<a name="lista"></a>

## LISTAGG, összefűzés

LISTAGG(oszlop,'elválasztó') WITHIN GROUP (ORDER BY oszlop) több eredménysor szövegét fűzi össze. A || két érték szöveges összefűzése. 11g SQL LISTAGG maximum 4000 bájt, túl hosszú eredménynél ORA-01489.

[Tovább: teljes szintaxis, példa és variációk](../04-lekerdezes.md) · [Vissza a léptetőhöz](START.md)

<a name="like"></a>

## LIKE, UPPER, szövegkeresés

LIKE '%A%' bárhol keres A-t, 'A%' elején, '%A' végén. _ egyetlen karakter. UPPER mindent nagybetűsít, így kis- és nagybetűtől független keresést tudsz írni.

[Tovább: teljes szintaxis, példa és variációk](../04-lekerdezes.md) · [Vissza a léptetőhöz](START.md)

<a name="analitika"></a>

## OVER, PARTITION BY, rangsor, ROWNUM

OVER csoportonként számol az eredeti sorok összevonása nélkül. PARTITION BY kijelöli a csoportot. ROW_NUMBER egyedi sorszám; RANK és DENSE_RANK holtversenyt kezel. ROWNUM top-N előtt belső SELECT-ben rendezz.

[Tovább: teljes szintaxis, példa és variációk](../04-lekerdezes.md) · [Vissza a léptetőhöz](START.md)

<a name="plsql"></a>

## DECLARE, BEGIN, END, :=, konzol

DECLARE a változók helye, BEGIN és END közé jönnek az utasítások, := értékadás. Command Window-ban a teljes egység után külön / sor. DBMS_OUTPUT.PUT_LINE konzolos kiírás; SET SERVEROUTPUT ON szükséges lehet.

[Tovább: teljes szintaxis, példa és variációk](../05-plsql.md) · [Vissza a léptetőhöz](START.md)

<a name="into"></a>

## SELECT INTO, %TYPE, %ROWTYPE

SELECT INTO PL/SQL-ben változóba tesz pontosan egy sort. Nulla sor NO_DATA_FOUND, több TOO_MANY_ROWS. %TYPE egy oszlop adattípusát veszi át; %ROWTYPE teljes rekordot. A SELECT és INTO listák száma és sorrendje egyezzen.

[Tovább: teljes szintaxis, példa és variációk](../05-plsql.md) · [Vissza a léptetőhöz](START.md)

<a name="alprogram"></a>

## FUNCTION, PROCEDURE, IN, OUT, RETURN

FUNCTION RETURN típussal és értékkel tér vissza. PROCEDURE műveletet végez, OUT változóban adhat eredményt. IN bemenet, OUT kimenet, IN OUT mindkettő. CREATE csak fordít, külön meghívás kell.

[Tovább: teljes szintaxis, példa és variációk](../05-plsql.md) · [Vissza a léptetőhöz](START.md)

<a name="elagazas"></a>

## IF, CASE, ELSIF

IF feltétel THEN ... ELSIF ... ELSE ... END IF; PL/SQL CASE utasítás END CASE; lezárással. SQL CASE kifejezés END-del zárul. A > szigorúan nagyobb, >= legalább, AND mindkettő, OR legalább egyik feltétel.

[Tovább: teljes szintaxis, példa és variációk](../05-plsql.md) · [Vissza a léptetőhöz](START.md)

<a name="kivetel"></a>

## EXCEPTION, SQLERRM, RAISE

EXCEPTION hibakezelő ág, WHEN OTHERS utolsó. SQLERRM a hiba szövege, SQLCODE a száma. RAISE; továbbdobja az eredeti hibát. RAISE_APPLICATION_ERROR saját kódot (-20000…-20999) és üzenetet ad. Hibakezelés nem automatikus rollback.

[Tovább: teljes szintaxis, példa és variációk](../09-tranzakcio.md) · [Vissza a léptetőhöz](START.md)

<a name="kurzor"></a>

## CURSOR, OPEN, FETCH, FOR LOOP

A kurzor több eredménysort jár be. Explicit kurzor deklarált névvel, implicit FOR ciklus inline SELECT-tel. FOR automatikusan megnyit és bezár. Kézi kezelés: OPEN → FETCH → EXIT WHEN %NOTFOUND → CLOSE.

[Tovább: teljes szintaxis, példa és variációk](../06-kurzor.md) · [Vissza a léptetőhöz](START.md)

<a name="tomb"></a>

## INDEX BY, FIRST, NEXT, COUNT

Asszociatív tömbnél az INDEX BY adja a kulcs típusát. FIRST az első létező kulcs, NEXT a következő; üres vagy végén NULL. COUNT az elemszám. Szöveges kulcsnál ne 1..COUNT ciklussal indexelj.

[Tovább: teljes szintaxis, példa és variációk](../06-kurzor.md) · [Vissza a léptetőhöz](START.md)

<a name="objektum"></a>

## TYPE, CONSTRUCTOR, SELF, EXTEND

Az objektumtípus attribútumokat tárol; CONSTRUCTOR FUNCTION inicializálja, SELF az aktuális objektum. A TYPE BODY a saját konstruktor megvalósítása. AS TABLE OF típuslista; lista() inicializál, EXTEND új helyet ad.

[Tovább: teljes szintaxis, példa és variációk](../07-tipusok.md) · [Vissza a léptetőhöz](START.md)

<a name="package"></a>

## PACKAGE, BODY, globális változó

A PACKAGE specifikáció publikus aláírásokat tartalmaz. A BODY a tényleges működés, a privát változók és az inicializációs blokk helye. Mindkettő legyen VALID, az aláírások egyezzenek.

[Tovább: teljes szintaxis, példa és variációk](../08-package.md) · [Vissza a léptetőhöz](START.md)

<a name="tranzakcio"></a>

## COMMIT, ROLLBACK, SAVEPOINT

COMMIT véglegesít, ROLLBACK a még nem véglegesített változásokat vonja vissza. SAVEPOINT részleges visszaállítási pont, ROLLBACK TO odáig von vissza. A teszt ugyanabban a munkamenetben fusson, DDL implicit commitot okozhat.

[Tovább: teljes szintaxis, példa és variációk](../09-tranzakcio.md) · [Vissza a léptetőhöz](START.md)

<a name="zarolas"></a>

## LOCK TABLE, FOR UPDATE

LOCK TABLE IN EXCLUSIVE MODE a táblát, SELECT ... FOR UPDATE az érintett sort zárolja. A zárolás tranzakcióhoz kötött. NOWAIT esetén foglaltságnál hibát kapsz, ne várakozz végtelenül.

[Tovább: teljes szintaxis, példa és variációk](../09-tranzakcio.md) · [Vissza a léptetőhöz](START.md)

<a name="bind"></a>

## EXECUTE IMMEDIATE, USING, BULK COLLECT

A dinamikus SQL szövegben :b_név helyőrző, az érték a USING-ban van, sorrendben. Egy sorhoz INTO, több sorhoz BULK COLLECT INTO, soronkénti bejáráshoz OPEN FOR. A paraméterértéket ne konkatenáld a SQL szövegébe.

[Tovább: teljes szintaxis, példa és variációk](../10-dinamikus.md) · [Vissza a léptetőhöz](START.md)

<a name="scheduler"></a>

## DBMS_SCHEDULER, job

Először kész eljárás, aztán CREATE_JOB. A repeat_interval a gyakoriság, enabled jelzi az automatikus futást. RUN_JOB kézzel indítja. CREATE JOB jog kellhet; saját tesztjobot gyakorlás után tiltsd le.

[Tovább: teljes szintaxis, példa és variációk](../11-objektumok.md) · [Vissza a léptetőhöz](START.md)

<a name="trigger"></a>

## TRIGGER, :OLD, :NEW

Trigger automatikusan fut az eseményre; BEFORE/AFTER + INSERT/UPDATE/DELETE az időpont és esemény. FOR EACH ROW soronként. :OLD régi, :NEW új mező. Normál triggerben nincs COMMIT.

[Tovább: teljes szintaxis, példa és variációk](../11-objektumok.md) · [Vissza a léptetőhöz](START.md)

<a name="nezet"></a>

## VIEW, INDEX, ideiglenes tábla

VIEW mentett lekérdezés, materializált nézet tárolt eredmény. INDEX keresési segédstruktúra, nem rendezési garancia. GTT adatai sessionenként elkülönülnek; ON COMMIT DELETE vagy PRESERVE ROWS határozza meg az élettartamot.

[Tovább: teljes szintaxis, példa és variációk](../11-objektumok.md) · [Vissza a léptetőhöz](START.md)

<a name="hibak"></a>

## USER_ERRORS, USER_OBJECTS

USER_ERRORS: fordítási hibák sora, pozíciója és szövege. USER_OBJECTS: VALID/INVALID. USER_TAB_COLUMNS: pontos oszlopnév és típus. A Done nem feltétlenül sikeres fordítás, a VALID nem feltétlenül helyes működés.

[Tovább: teljes szintaxis, példa és variációk](../12-hibakereses.md) · [Vissza a léptetőhöz](START.md)

<a name="xml"></a>

## XMLTYPE, XMLTABLE, MongoDB

XMLTYPE XML-t tárol, XMLTABLE XPath szerint sorokra és oszlopokra bont. MongoDB külön adatbázis és mongosh parancsokat használ; nem Oracle SQL Window-ban futtatandó.

[Tovább: teljes szintaxis, példa és variációk](../13-kiegeszito.md) · [Vissza a léptetőhöz](START.md)
