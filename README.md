# Adatbázis 2 – feladatszöveg alapján kereshető kézikönyv

**Oracle 11g R2 · nulláról induló, otthoni felkészülési anyag.**

## START – ne a parancsot keresd, hanem a feladat mondatát!

**[Közös léptető – innen indulj](lepesek/START.md)** · [Kattintható fogalomtár](lepesek/FOGALMAK.md) · [Elakadtam / hibajavítás](lepesek/ELAKADTAM.md). Minden számozott lépésben a gyors kód és eredmény látható, a hosszabb magyarázat lenyitható.

**Új: [Lépésről lépésre – minden fejezethez külön kódok és piros behelyettesítési jelölések](lepesek/README.md)**. [Mit kell a feladat szövegéből kiolvasni?](lepesek/BEHELYETTESITES.md) A lenti keresőből közvetlenül a lépésekre és a teljes szintaxisra is eljutsz.

1. Olvasd el a teljes feladatot; az alábbi táblában Ctrl+F-fel keresd a jellemző magyar kifejezést (pl. „akkor is”, „minden sor mellett”, „kimenő paraméter”, „újrafuttatható”).
2. Nyisd meg a megfelelő linket. A fejezetben **általános szaknyelvi helyőrzős szintaxis → magyarázat → új, teljes gyakorlópélda → teszt → hibák** sorrendben tanulj.
3. Az általános példák helyőrzői (SZULO_TABLA, NUMERIKUS_OSZLOP, KULCS_OSZLOP stb.) nem kész, futtatandó kódok: az adott követelményhez kell megválasztani a neveket, típusokat, feltételeket, paramétereket. A teljes példák egy új, fiktív kutatóállomás adatmodelljén alapulnak.
4. A [gyakorló adatbázis](gyakorlas/init.sql) és a [gyakorló feladatsor](gyakorlas/README.md) segítségével otthon próbáld ki, majd saját megoldásodat ellenőrizd a [hibakeresővel](12-hibakereses.md).
5. Az ismert eredeti feladatsorokhoz tartozó témák tételes megfeleltetése: [FORRÁS-TÉRKÉP](FORRAS-TERKEP.md). Az eredeti feladatok teljes szövege, megoldáskódja és oktatói anyaga nem került publikálásra.

> **Szabályzat:** otthoni tanuláshoz készült. A kiadott szabályzat megengedi a saját, előre elkészített jegyzeteket és a publikus repókat, tiltja a teljes kódblokkok egy az egyben másolását és a ZH alatti AI-használatot. Az AI-val készült előzetes jegyzetek ZH-n történő használatát az oktatótól előzetesen tisztázni kell; nem állítjuk, hogy ez a kézikönyv engedélyezett ZH-segédlet. Ne módosíts publikus repót ZH közben. A saját megoldásodat önállóan írd.

---

## A. „Hozz létre…”, „Add meg…”, „Séma…”

| Feladatban keresd ezt a fordulatot | Mit jelent? | Hová menj? |
|---|---|---|
| „Hozz létre egy sémát”, „jelszó legyen” | CREATE USER | [01 – Séma](01-kornyezet.md)  · [01 lépések](lepesek/01.md) |
| „Ha már létezik, előtte dobd el”, „bármennyiszer újrafuttatható” | feltételes DROP USER, CASCADE, EXECUTE IMMEDIATE | [01 – Reset](01-kornyezet.md)  · [01 lépések](lepesek/01.md) |
| „Add meg a fejlesztéshez szükséges jogosultságokat” | GRANT CREATE SESSION/TABLE/VIEW/SEQUENCE/TRIGGER/PROCEDURE/TYPE | [01 – Jogok](01-kornyezet.md)  · [01 lépések](lepesek/01.md) |
| „Ezt a sémát használd a fejlesztéshez” | belépés saját felhasználóval, SELECT USER | [01 – Futtatás](01-kornyezet.md)  · [01 lépések](lepesek/01.md) |
| „Hozd létre a táblákat”, „az insert.sql nevei alapján” | CREATE TABLE, adattípusok | [02 – Táblák](02-tablak.md)  · [02 lépések](lepesek/02.md) |
| „Fixen egy karakter”, „nem VARCHAR2” | CHAR(1) | [02 – Típusok](02-tablak.md)  · [02 lépések](lepesek/02.md) |
| „Összesen N számjegy, ebből M tizedesjegy” | NUMBER(N,M) | [02 – Típusok](02-tablak.md)  · [02 lépések](lepesek/02.md) |
| „Kötelezően töltendő”, „opcionális” | NOT NULL, NULL | [02 – Megszorítások](02-tablak.md)  · [02 lépések](lepesek/02.md) |
| „Dátum”, „határidő”, „aktuális időpont alapértelmezetten” | DATE, DEFAULT SYSDATE | [02 – Adattípus](02-tablak.md), [08 – Napló](08-package.md)  · [02 lépések](lepesek/02.md) / [08 lépések](lepesek/08.md) |
| „Mindegyik megszorítás egyedi, beszédes nevű”, „utólag add hozzá” | ALTER TABLE ADD CONSTRAINT | [02 – Megszorítások](02-tablak.md)  · [02 lépések](lepesek/02.md) |
| „Az azonosító az elsődleges kulcs” | PRIMARY KEY | [02](02-tablak.md)  · [02 lépések](lepesek/02.md) |
| „Külső kulcs kapcsolja össze”, „hivatkozik” | FOREIGN KEY REFERENCES | [02](02-tablak.md)  · [02 lépések](lepesek/02.md) |
| „Egyedi legyen”, „nem ismétlődhet” | UNIQUE | [02](02-tablak.md)  · [02 lépések](lepesek/02.md) |
| „Szigorúan 0-nál nagyobb”, „legalább N karakter” | CHECK, LENGTH | [02](02-tablak.md)  · [02 lépések](lepesek/02.md) |
| „Automatikusan kerüljön kitöltésre az azonosító”, „N-ről induljon” | SEQUENCE START WITH, BEFORE INSERT TRIGGER, :NEW, NEXTVAL | [03 – ID](03-dml.md)  · [03 lépések](lepesek/03.md) |
| „Ne kelljen azonosítót kézzel beszúrni”, „az INSERT-et ne módosítsd” | sequence + trigger, eredeti INSERT csak utána | [03 – ID](03-dml.md)  · [03 lépések](lepesek/03.md) |

## B. „Töltsd fel…”, „Frissítsd…”, „Másold…”, „Válogasd szét…”

| Feladatban keresd ezt | Megoldási irány | Hová menj? |
|---|---|---|
| „Egyetlen utasítással töltsd fel egyszerre”, „mindkét táblát” | INSERT ALL | [03 – INSERT](03-dml.md), [Összetett minták](00-kombinaciok.md)  · [00 lépések](lepesek/00.md) / [03 lépések](lepesek/03.md) |
| „A beszúrás napja, óra és perc nélkül” | TRUNC(SYSDATE) | [03 – Dátum](03-dml.md)  · [03 lépések](lepesek/03.md) |
| „Pontosan egy hónappal korábban”, „jövőbe mutató dátum” | ADD_MONTHS, napok hozzáadása | [03 – Dátum](03-dml.md)  · [03 lépések](lepesek/03.md) |
| „Emeld meg N%-kal”, „növeld N-nel”, „csökkentsd” | UPDATE SET * (1+n/100) vagy +n | [03 – UPDATE](03-dml.md)  · [03 lépések](lepesek/03.md) |
| „Csak azokat, amelyekhez már legalább egy tartozik” | UPDATE WHERE EXISTS / IN | [03 – UPDATE](03-dml.md)  · [03 lépések](lepesek/03.md) |
| „Az összes kapcsolódó érték összege szorozva…”, „csak ha összesen eléri…” | korrelált SUM subquery + GROUP BY HAVING | [03 – UPDATE](03-dml.md)  · [03 lépések](lepesek/03.md) |
| „A szerkezete megegyezik, adatokat ne tartalmazzon”, „oszlopok kézi felsorolása tilos” | CTAS WHERE 1=0 | [03 – CTAS](03-dml.md)  · [03 lépések](lepesek/03.md) |
| „Dátum alapján válogasd szét”, „régi és új” | INSERT FIRST WHEN, ELSE | [03 – Szétválogatás](03-dml.md)  · [03 lépések](lepesek/03.md) |
| „Ha egy sor még nem létezik, szúrja be”, „egy utasítással”, „többször lefuttatható” | MERGE WHEN NOT MATCHED | [03 – MERGE](03-dml.md)  · [03 lépések](lepesek/03.md) |
| „A létező sorokat is módosítsa” | MERGE WHEN MATCHED THEN UPDATE | [03 – MERGE variáció](03-dml.md)  · [03 lépések](lepesek/03.md) |
| „Céltábla ürítése tilos”, „INSERT SELECT tilos” | MERGE, ne DELETE/TRUNCATE | [03 – MERGE](03-dml.md)  · [03 lépések](lepesek/03.md) |

## C. „Listázd ki…”, „Minden sor mellett…”, „Jelenjen meg…”

| Feladatban keresd ezt | Megoldási irány | Hová menj? |
|---|---|---|
| „Készíts lekérdezést”, „listázd ki” | SELECT FROM WHERE | [04 – SELECT](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Készíts nézetet”, „nézet neve” | CREATE OR REPLACE VIEW AS | [04 – Nézet](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „A hozzá tartozó … adatai” | JOIN ON FK=PK | [04 – JOIN](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Azokat is, akikhez nem tartozik”, „akkor is, ha egyetlen sincs” | LEFT JOIN | [04 – JOIN](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Ha nincs, 0 / szöveg jelenjen meg” | NVL, COUNT(gyermek.id) | [04 – NULL](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Csoportosítva”, „darabszám”, „összeg”, „átlag” | GROUP BY, COUNT, SUM, AVG | [04 – Aggregáció](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Csak olyan csoport, ahol legalább / kevesebb / legfeljebb” | HAVING COUNT… | [04 – Aggregáció](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Legalább kettő VAGY a kód…” | HAVING … OR … | [04 – Aggregáció](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Összefűzve, vessző/pipe/hash/pontosvessző elválasztóval”, „név szerint rendezve” | LISTAGG WITHIN GROUP ORDER BY | [04 – LISTAGG](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Címében szerepel a karakter”, „kis- vagy nagybetűsen” | UPPER(oszlop) LIKE '%A%' | [04 – LIKE](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Még sosem volt”, „0 darab”, „kevesebb mint N”, szövegszűréssel | LEFT JOIN + COUNT(gyermek.id) + WHERE LIKE + HAVING | [Összetett minták](00-kombinaciok.md)  · [00 lépések](lepesek/00.md) |
| „Minden N fölötti után 1 pont, egyébként 0” | SUM(CASE WHEN … THEN 1 ELSE 0 END) | [04 – CASE](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Minden sor mellett az adott kategória összege” | SUM OVER(PARTITION BY) | [04 – Analitika](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Kategóriánként sorszám”, „érték szerint csökkenő” | ROW_NUMBER OVER(PARTITION BY … ORDER BY … DESC) | [04 – Analitika](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „ABC-sorrendben legutolsó”, „legelső N” | rendezett subquery + ROWNUM | [04 – Top N](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Legnagyobb csoportonként”, „holtverseny is” | RANK / DENSE_RANK + külső szűrés | [04 – Top N](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |
| „Rendezd a listát két érték szerint is” | ORDER BY oszlop1 DESC, oszlop2 DESC | [04 – SELECT](04-lekerdezes.md)  · [04 lépések](lepesek/04.md) |

## D. „Készíts eljárást…”, „Függvény…”, „Térjen vissza…”

| Feladatban keresd ezt | Megoldási irány | Hová menj? |
|---|---|---|
| „Tárolt eljárás” | CREATE OR REPLACE PROCEDURE | [05 – Eljárás](05-plsql.md)  · [05 lépések](lepesek/05.md) |
| „Függvény”, „visszatérési érték” | CREATE OR REPLACE FUNCTION RETURN | [05 – Függvény](05-plsql.md)  · [05 lépések](lepesek/05.md) |
| „Azonosítót vár paraméterként” | IN NUMBER | [05](05-plsql.md)  · [05 lépések](lepesek/05.md) |
| „Egy / két szöveges kimenő paraméter” | OUT VARCHAR2 | [05](05-plsql.md)  · [05 lépések](lepesek/05.md) |
| „Nincs IN paramétere” | csak OUT deklaráció | [06 – Tömb](06-kurzor.md)  · [06 lépések](lepesek/06.md) |
| „Kérdezd le és tárold lokális változóba” | SELECT INTO, %TYPE | [05 – SELECT INTO](05-plsql.md)  · [05 lépések](lepesek/05.md) |
| „Az adattípus egyezzen az oszloppal / teljes rekorddal” | %TYPE / %ROWTYPE | [05](05-plsql.md)  · [05 lépések](lepesek/05.md) |
| „Nincs találat”, „túl sok sor”, „-1 / -2” | NO_DATA_FOUND, TOO_MANY_ROWS | [05 – Kivétel](05-plsql.md)  · [05 lépések](lepesek/05.md) |
| „Írja ki a konzolra” | DBMS_OUTPUT.PUT_LINE, SET SERVEROUTPUT ON | [05](05-plsql.md)  · [05 lépések](lepesek/05.md) |
| „Ha 0 / pontosan 1 / több”, „fűzd össze” | COUNT INTO, IF ELSIF ELSE, LISTAGG | [05 – Elágazás](05-plsql.md)  · [05 lépések](lepesek/05.md) |
| „Többágú elágazás, ne IF”, „összetett CASE WHEN” | CASE … WHEN … END CASE | [05 – CASE](05-plsql.md), [08](08-package.md)  · [05 lépések](lepesek/05.md) / [08 lépések](lepesek/08.md) |
| „És”, „vagy” feltételek | AND, OR | [05 – CASE](05-plsql.md)  · [05 lépések](lepesek/05.md) |
| „Számold meg, átlag, szorzat, összeg” | COUNT/AVG/SUM INTO, * | [05](05-plsql.md), [08](08-package.md)  · [05 lépések](lepesek/05.md) / [08 lépések](lepesek/08.md) |
| „Váratlan hiba”, „hiba szövege”, „dobd tovább” | WHEN OTHERS, SQLERRM, RAISE | [05 – Hibakezelés](05-plsql.md)  · [05 lépések](lepesek/05.md) |
| „Explicit kurzor segítségével járd be”, „Oracle végezze a kezelését” | CURSOR + FOR r IN c LOOP | [06 – Kurzor](06-kurzor.md)  · [06 lépések](lepesek/06.md) |
| „Implicit kurzor segítségével járd be”, „lokális összeg” | FOR r IN (SELECT …), összeg := összeg + … | [06](06-kurzor.md), [08](08-package.md)  · [06 lépések](lepesek/06.md) / [08 lépések](lepesek/08.md) |
| „Nyisd meg, olvasd be, zárd le” | OPEN FETCH CLOSE, %NOTFOUND | [06](06-kurzor.md)  · [06 lépések](lepesek/06.md) |
| „Asszociatív tömb”, „azonosító szöveggé alakítva legyen az index” | INDEX BY VARCHAR2, TO_CHAR(id) | [06 – Tömb](06-kurzor.md)  · [06 lépések](lepesek/06.md) |
| „Járd be a feltöltött tömböt”, „fűzd össze elválasztóval” | FIRST, NEXT, WHILE, összefűzés | [06 – Tömb](06-kurzor.md)  · [06 lépések](lepesek/06.md) |

## E. „Objektumtípus…”, „Konstruktor…”, „Csomag…”

| Feladatban keresd ezt | Megoldási irány | Hová menj? |
|---|---|---|
| „Saját objektumtípus”, „N attribútum” | CREATE TYPE AS OBJECT | [07 – Típusok](07-tipusok.md)  · [07 lépések](lepesek/07.md) |
| „Paraméter nélküli konstruktor” | CONSTRUCTOR FUNCTION, TYPE BODY, SELF | [07](07-tipusok.md)  · [07 lépések](lepesek/07.md) |
| „Kétparaméteres konstruktor”, „harmadik mező automatikusan fix érték” | túlterhelt konstruktor, SELF.attr := érték | [07](07-tipusok.md)  · [07 lépések](lepesek/07.md) |
| „Saját típuslista objektumokból” | CREATE TYPE … AS TABLE OF … | [07](07-tipusok.md)  · [07 lépések](lepesek/07.md) |
| „Töltsd a kapott adatokat listába” | lista(), EXTEND, LAST, objektumkonstruktor | [07 – Lista](07-tipusok.md)  · [07 lépések](lepesek/07.md) |
| „Nem létezik a szülő, pontosan egy alapértelmezett elem” | SELECT INTO, kivételág, kétparaméteres konstruktor | [07 – Lista](07-tipusok.md)  · [07 lépések](lepesek/07.md) |
| „Nincs adat, üres konstruktor; túl sok sor, NULL” | objektum RETURN, NO_DATA_FOUND/TOO_MANY_ROWS | [07](07-tipusok.md)  · [07 lépések](lepesek/07.md) |
| „Csomag (fejléc és törzs)” | PACKAGE + PACKAGE BODY | [08 – Package](08-package.md)  · [08 lépések](lepesek/08.md) |
| „Globális / privát változó”, „inicializációs blokkban állítsd be” | spec vagy body deklaráció, záró BEGIN…END | [08](08-package.md)  · [08 lépések](lepesek/08.md) |
| „Ha érték kisebb a csomagszintű alapértéknél, növeld meg” | SELECT INTO, IF, UPDATE | [08 – Package példa](08-package.md)  · [08 lépések](lepesek/08.md) |
| „Darabszám és átlag alapján kategorizálás”, „listát ad vissza OUT” | COUNT/AVG/LISTAGG, CASE, OUT | [08](08-package.md)  · [08 lépések](lepesek/08.md) |
| „Nincs kapcsolódó rekord, üzenet; különben frissítsd mindet” | COUNT INTO, IF, UPDATE, OUT | [08](08-package.md)  · [08 lépések](lepesek/08.md) |

## F. „Zárold…”, „Naplózd…”, „Dinamikus SQL…”, „Ütemezd…”

| Feladatban keresd ezt | Megoldási irány | Hová menj? |
|---|---|---|
| „A művelet elején táblaszinten zárold a segédtáblát” | LOCK TABLE IN EXCLUSIVE MODE | [09](09-tranzakcio.md)  · [09 lépések](lepesek/09.md) |
| „Más tranzakció ne tudja módosítani az érintett rekordot” | SELECT FOR UPDATE | [09](09-tranzakcio.md)  · [09 lépések](lepesek/09.md) |
| „Ellenőrizd, létezik-e”, „pozitív legyen”, „hibánál ne módosítsa” | COUNT/SELECT INTO, IF, RAISE, SAVEPOINT | [09](09-tranzakcio.md)  · [09 lépések](lepesek/09.md) |
| „Saját hibák csomagja”, „hibakód” | EXCEPTION, PRAGMA EXCEPTION_INIT | [09](09-tranzakcio.md)  · [09 lépések](lepesek/09.md) |
| „Kapott paraméterek és eljárás neve is legyen a hibában” | DBMS_OUTPUT, SQLERRM, paraméterek összefűzése | [09](09-tranzakcio.md)  · [09 lépések](lepesek/09.md) |
| „Általános alkalmazáshiba szöveges üzenettel” | RAISE_APPLICATION_ERROR | [09](09-tranzakcio.md)  · [09 lépések](lepesek/09.md) |
| „Hívásnaplózó tábla”, „aktuális időpont alapértelmezett”, „OK státusz” | DATE DEFAULT SYSDATE, INSERT napló | [09](09-tranzakcio.md), [08](08-package.md)  · [08 lépések](lepesek/08.md) / [09 lépések](lepesek/09.md) |
| „A módosítást és naplót együtt vonja vissza” | SAVEPOINT, ROLLBACK TO | [09](09-tranzakcio.md)  · [09 lépések](lepesek/09.md) |
| „Dinamikus SQL”, „ne közvetlen szövegösszefűzéssel égesd bele” | bind :b, USING | [10](10-dinamikus.md)  · [10 lépések](lepesek/10.md) |
| „Csak a ténylegesen megadott, nem NULL feltételek” | dinamikus WHERE + 4 USING ág | [10](10-dinamikus.md)  · [10 lépések](lepesek/10.md) |
| „Találatokat saját típuslistában adja vissza” | objektum SELECT, EXECUTE IMMEDIATE BULK COLLECT INTO | [10](10-dinamikus.md)  · [10 lépések](lepesek/10.md) |
| „Lekérdezett sorokat írasd ki”, „nyitva maradt erőforrások lezárása” | SYS_REFCURSOR, OPEN FOR USING, FETCH, CLOSE | [10](10-dinamikus.md)  · [10 lépések](lepesek/10.md) |
| „Ütemezett feladat”, „lejárt határidő”, „kézi elindítás” | DBMS_SCHEDULER.CREATE_JOB, RUN_JOB, EXISTS | [11](11-objektumok.md)  · [11 lépések](lepesek/11.md) |
| „Módosításkor fusson automatikusan”, „régi és új érték naplózása” | AFTER UPDATE TRIGGER, :OLD/:NEW | [11](11-objektumok.md)  · [11 lépések](lepesek/11.md) |
| „Index”, „ideiglenes tábla”, „csak olvasható”, „materializált nézet”, „nagy szöveg” | INDEX, GTT, READ ONLY, MV, CLOB | [11](11-objektumok.md)  · [11 lépések](lepesek/11.md) |
| „NoSQL”, „MongoDB”, „XML” | dokumentumok, kollekció, XMLTYPE | [13](13-kiegeszito.md)  · [13 lépések](lepesek/13.md) |

## G. Ha elromlott

| Kérdés | Hová menj? |
|---|---|
| „Hol futtassam?”, „Done in…”, „Melyik userben vagyok?” | [01 – Környezet](01-kornyezet.md)  · [01 lépések](lepesek/01.md) |
| „ORA-…”, „PLS-…”, „INVALID”, „nem fordul le” | [12 – Hibakeresés](12-hibakereses.md)  · [12 lépések](lepesek/12.md) |
| „Hogy ellenőrizzem a táblákat és oszlopokat?” | [12 – USER_* nézetek](12-hibakereses.md)  · [12 lépések](lepesek/12.md) |
| „Nem látom a konzolos kiírást” | [05 – SET SERVEROUTPUT ON](05-plsql.md)  · [05 lépések](lepesek/05.md) |
| „Hogyan kombináljam a kérdés több részét?” | [00 – Összetett minták](00-kombinaciok.md)  · [00 lépések](lepesek/00.md) |

## Tanulási sorrend a minimumponthoz

01–03: kötelező alapok. 04: gyakran visszatérő SQL-lekérdezés. 05–07: rövidebb PL/SQL, kurzor, típus. 08–11: összetett csomag, zárolás, dinamikus SQL, ütemezés. Ezt a sorrendet a nehézség és a feladatsorok alapján választottuk, nem hivatalos ponthatár alapján. A vizsgán elérhető tényleges pontozás és a segédanyagok engedélyezése az oktatótól függ.

[Az összes fejezet és forrás megfeleltetése](FORRAS-TERKEP.md) · [Gyakorló init](gyakorlas/init.sql) · [Önálló feladatok](gyakorlas/README.md) · [Ellenőrzési korlátok](AUDIT.md)

## Új: újrafuttatás, létező objektumok, NO LISTENER
- [Oracle kapcsolat: ORA-12541, Docker, port, listener](01-kornyezet.md#4-ora-12541-no-listener)
- [Sémareset aktív munkamenetekkel vagy adatmegőrzéssel](01-kornyezet.md#5-ha-a-séma-már-létezik)
- [Újrafuttatási döntési táblázat minden objektumhoz](UJRAFUTTATAS.md)

## Tábla már létezik, törlés vagy újrakezdés
| Feladatszöveg / probléma | Megoldás | Útmutató |
|---|---|---|
| „Table created”, majd ORA-00955 | Meglévő objektum ellenőrzése, DESC, SELECT | [Hibajavítás](lepesek/ELAKADTAM.md#ora-00955) |
| „Töröld a táblát”, „ha létezik, előbb töröld” | DROP TABLE, EXECUTE IMMEDIATE | [Táblatörlés lépésenként](lepesek/TABLATORLES.md) |
| „Ürítsd ki”, „csak a rekordokat töröld” | TRUNCATE / DELETE | [Táblatörlés lépésenként](lepesek/TABLATORLES.md) |
| „Külső kulcs miatt nem törölhető” / ORA-02449 | Függőségek ellenőrzése, gyermek előbb, CASCADE CONSTRAINTS csak szükség esetén | [Táblatörlés lépésenként](lepesek/TABLATORLES.md) |
