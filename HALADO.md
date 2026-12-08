# Haladó Oracle 11g

[Vissza](README.md) · [PL/SQL](PLSQL.md) · [ZH3-próba](GYAKORLAS.md#korábbi-zh-k)

## Triggerek és zárolás

**Automatikus kulcs.** 11g-ben hozz létre szekvenciát, majd `BEFORE INSERT ... FOR EACH ROW` triggert. Ha a kézi azonosító megengedett, csak hiányzó `:NEW` kulcsnál kérj `NEXTVAL`-t. Az első `NEXTVAL` a `START WITH` értéket adja, ezért ellenőrzésképp se fogyaszd el a kezdőértéket a betöltés előtt. A `CURRVAL` csak az adott munkamenet első `NEXTVAL` hívása után érhető el. A rollback nem adja vissza a sorszámot. Szükség szerint külön szekvencia kell táblánként.

~~~sql
CREATE SEQUENCE <seq> START WITH <kezdet> INCREMENT BY 1;

CREATE OR REPLACE TRIGGER <trigger_nev>
  BEFORE INSERT ON <tabla>
  FOR EACH ROW
BEGIN
  IF :NEW.<id> IS NULL THEN
    :NEW.<id> := <seq>.NEXTVAL;
  END IF;
END;
/
~~~

**Naplózás és esemény.** Sortriggerben `:OLD` és `:NEW` elérhető az esemény szerint. INSERT-nél az új, DELETE-nél a régi értéket használd. `INSERTING`, `UPDATING`, `DELETING` eseménypredikátumok. A trigger `WHEN` feltételében a korrelációs név kettőspont nélkül szerepel. Sortriggerből a módosuló tábla lekérdezése ORA-04091-et okozhat. Naplót külön táblában tárolj. Normál triggerben nincs COMMIT.

**Védd a sort a tranzakció végéig.** Keresd ki elsőként a célrekordot `SELECT t.<oszlop> INTO v_regi FROM <tabla> t WHERE t.<pk> = p_id FOR UPDATE;` lekérdezéssel. A `FOR UPDATE NOWAIT` rögtön jelez foglaltságnál, a `WAIT <másodperc>` korlátozza a várakozást. Validálj és módosíts ugyanabban a tranzakcióban. Ha a tranzakció a hívóé, az zárja le. Két külön kapcsolatban teszteld, ellenőrizd a sessionök elkülönülését. Commit vagy rollback után a második kapcsolat haladhat. Több sor zárásánál következetes sorrend csökkenti a deadlock esélyét.

**Saját hibák.** A csomag fejlécében például `e_invalid EXCEPTION;` és `PRAGMA EXCEPTION_INIT(e_invalid, -20111);`. Váltsd ki `RAISE_APPLICATION_ERROR(-20111, '<uzenet>');` hívással. A tartomány −20999 és −20000 közötti. A várt hibát kezeld saját ágban. A váratlan hibát naplózhatod `SQLCODE`, `SQLERRM` és `DBMS_UTILITY.FORMAT_ERROR_BACKTRACE` adatokkal. Kivételblokkban a paramétereket, az egység nevét és a hibát a feladat szerint add hozzá. A `RAISE;` megőrzi az elkapott hibát. Egy már leképezett üzleti hibát ne fedjen el a túl széles `WHEN OTHERS`. Ha a feladat külön általános kódot kér, a saját kivételeket előtte kezeld. Az autonóm naplótranzakció külön commitol vagy rollbackel, így túlélheti a fő tranzakció visszagörgetését. Ne próbáljon a fő tranzakció által fogott sorhoz férni.

## Dinamikus SQL

Statikus SQL-t válassz, ha fordításkor ismert a szerkezet és a feladat ezt megengedi. Egy ismert alakú dinamikus sorhoz `EXECUTE IMMEDIATE v_sql INTO v_ertek USING p_ertek;`. DML-hez `EXECUTE IMMEDIATE v_sql USING p_ertek;`. A SQL-sztring végére ne tegyél pontosvesszőt egyetlen SQL utasításnál. Táblanevet és oszlopnevet nem lehet értékbinddal megadni. A megengedett azonosítókat előre meghatározott listából válaszd.

**Több sor ismert oszlopokkal.** Deklarálj `SYS_REFCURSOR` változót és a select-listához illeszkedő változókat. Egy személyre szabható műveletsorrend:

~~~sql
OPEN v_cur FOR
  'SELECT <oszlop> FROM <tabla> WHERE <szurt_oszlop> = :p'
  USING p_ertek;
LOOP
  FETCH v_cur INTO v_ertek;
  EXIT WHEN v_cur%NOTFOUND;
  DBMS_OUTPUT.PUT_LINE(v_ertek);
END LOOP;
CLOSE v_cur;
~~~

Kivételágban `IF v_cur%ISOPEN THEN CLOSE v_cur; END IF;`, majd a feladat szerinti hibajelzés vagy `RAISE;`. A FETCH utáni kilépés a feldolgozás előtt legyen. Dinamikus SQL-ben az értékbindok sorrendje a helyőrzők megjelenési sorrendjét követi. Kis, ismert alakú eredményhez használható még az `EXECUTE IMMEDIATE ... BULK COLLECT INTO ... USING ...`.

**Változó oszlopszerkezet.** `DBMS_SQL.OPEN_CURSOR` → `PARSE` → `BIND_VARIABLE` → szükség esetén `DESCRIBE_COLUMNS` → `DEFINE_COLUMN` → `EXECUTE` → amíg `FETCH_ROWS > 0`, `COLUMN_VALUE` → `CLOSE_CURSOR`. A `DEFINE_COLUMN` és `COLUMN_VALUE` típusát egyeztesd. Kivételnél csak a megnyitott kurzort zárd, majd add tovább a hibát. Tesztbe tegyél aposztrófot tartalmazó bindértéket, nulla, egy és több találatot.

## Ütemezés

1. A műveletet előbb saját eljárásban teszteld. A szűrést futtasd SELECT-ként is. Döntsd el, mikor történjen commit és hogyan látszik a sikertelen futás. A háttérfutás kimenete eltérhet a kliensben szinkron futtatott tesztétől.
2. Legyen `CREATE JOB` jogosultság. Hozd létre letiltva, utána futtasd kézzel a saját sémában. Ha ütemezni is kell, a sikeres teszt után engedélyezd és ellenőrizd a következő tervezett futást.
3. Nézd a `USER_SCHEDULER_JOBS` és `USER_SCHEDULER_JOB_RUN_DETAILS` nézetet. Kézi, aktuális kapcsolatban futtatott teszt és ütemezett háttérfutás kimenete és naplózása eltérhet. Ütemezett futásnál a hibát ne nyeld el, ha hibás job státuszt vársz.

~~~sql
BEGIN
  DBMS_SCHEDULER.CREATE_JOB(
    job_name        => '<job>',
    job_type        => 'STORED_PROCEDURE',
    job_action      => '<parameter_nelkuli_eljaras>',
    start_date      => SYSTIMESTAMP,
    repeat_interval => 'FREQ=DAILY;BYHOUR=6;BYMINUTE=0;BYSECOND=0',
    enabled         => FALSE,
    auto_drop       => FALSE);
END;
/
BEGIN
  DBMS_SCHEDULER.RUN_JOB(job_name => '<job>', use_current_session => TRUE);
END;
/
~~~

A szükséges sorrendet és gyakoriságot a feladat adja meg. Teszt után `DBMS_SCHEDULER.ENABLE('<job>')` csak akkor kell, ha a rendszeres futás része a feladatnak. A futtató felhasználó és a job tulajdonosa jogosultságait is nézd meg.

## Kitekintés

- **Speciális nézetek és táblák.** A materialized view tárolja az eredményt és frissítési szabálya lehet, például `BUILD IMMEDIATE REFRESH COMPLETE ON DEMAND`. A global temporary table definíciója állandó, adatai munkamenethez kötöttek. `ON COMMIT DELETE ROWS` a tranzakció végén ürít, `ON COMMIT PRESERVE ROWS` a session végéig tart. A külső tábla `ORGANIZATION EXTERNAL`, `TYPE ORACLE_LOADER`, `DEFAULT DIRECTORY`, `LOCATION` elemekkel szerveroldali fájlt olvas. Ehhez adatbázis DIRECTORY és megfelelő hozzáférés kell.
- **XML és NoSQL.** `XMLTYPE` XML-t ábrázol, `XMLTABLE` ismétlődő csomópontokból készít SQL-sorokat a `PASSING` és `COLUMNS` részekkel. A CLOB szöveges tároló. A 13. előadást a tantárgyleírás kitekintésként jelöli, a decemberi gyakorlatban XML/CLOB bónusz is szerepel. A dokumentum-, kulcs–érték-, oszlopcsalád- és gráf-adatbázis eltérő hozzáférési mintákra készül. A tanulásban az igazolt ZH-típusok után vedd elő.
- **Függőségek.** A `USER_DEPENDENCIES` megmutatja, mire támaszkodik egy objektum. Ha módosul a függőség, ellenőrizd a `USER_OBJECTS.STATUS` és `USER_ERRORS` értékeit, majd a függőségi sorrendben fordíts.

[Oracle 11gR2 PL/SQL Language Reference](https://docs.oracle.com/cd/E11882_01/appdev.112/e25519/toc.htm) · [Oracle 11gR2 DBMS_SCHEDULER](https://docs.oracle.com/cd/E11882_01/appdev.112/e40758/d_sched.htm)
