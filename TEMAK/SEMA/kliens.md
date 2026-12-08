# Első lépések PL/SQL Developerben

[Vissza a START döntési pontjához](../../START/01-sema.md) · [Témakereső](../README.md)

[Vissza a kezdőlapra](../../README.md) · [SQL](../FOGALMAK/sql.md) · [PL/SQL](../PROGRAM/plsql.md)

Az adatbázis tárolja az adatot. A PL/SQL Developer kliens, amely elküldi a parancsot az Oracle-nek. A séma egy Oracle-felhasználóhoz tartozó objektumok névtere. A tábla oszlopai az adatfajtákat írják le, a sorok az egyedi tételeket. Az elsődleges kulcs azonosítja a sort, az idegen kulcs másik kulcsra mutat.

1. Indítsd a PL/SQL Developert. A bejelentkezési ablakban töltsd ki a kurzustól kapott **Username**, **Password**, **Database** mezőt, majd **OK**. Hétköznapi sémához normál csatlakozás kell. Rendszergazdai kapcsolatot csak a feladat által előírt előkészítéshez használj.
2. **File → New → SQL Window**. Írd be `SELECT USER FROM dual`, majd **Execute** (alapértelmezésben F8). A rácsban megjelenő név a kapcsolat felhasználója. Ellenőrizd az ablak kapcsolatát felhasználóváltáskor is. Futtasd a `SELECT table_name FROM user_tables ORDER BY table_name` lekérdezést.
3. Kurzusos inicializálás előtt olvasd el a fájlt. Keresd a séma törlését/létrehozását, a `CONNECT` utasításokat és a függőségeket. Kizárólag gyakorló adatbázisban futtasd. A GUI-fájl megnyitása önmagában nem állítja át a kapcsolatot.
4. Többutasításos, `/` sorokat, `SET`-et vagy `CONNECT`-et tartalmazó szkripthez **File → New → Command Window**. SQL*Plus jellegű futtatás például `@"C:\gyakorlas\init.sql"`. Ellenőrizd a kimenetet már az első hiba után és futtasd újra a `SELECT USER FROM dual;` parancsot. A `/` saját sorban a kliensnek szól a PL/SQL blokk után. Command Window-ban egy már pontosvesszővel futtatott sima SQL után a plusz `/` megismételheti az előző utasítást.
5. Egy tárolt egység fordításához használható **File → New → Program Window**, majd **Compile**. Scriptben a `CREATE OR REPLACE` után nézd a hibákat a lenti lekérdezéssel. A név nagybetűs az adatszótárban, ha idézőjel nélkül hoztad létre.
6. Névtelen teszthez **File → New → Test Window**, majd **Execute** és **DBMS Output**. Command Window-ban kapcsold be a kimenetet `SET SERVEROUTPUT ON` paranccsal, és futtass blokkot. Ha nincs kimenet, ellenőrizd a munkamenetet és az Output beállítását.
7. **File → Save As**. Gyakorláskor külön fájlba mentsd a telepítést, a feladatot és a tesztet. Az éles ZH mentési rendje az aktuális kiírás szerint történik. Újrafuttatás előtt döntsd el, melyik adat már létezik, és melyik DDL lépés adott automatikus commitot.

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../GYAKORLAS/kozos-pelda.md)

~~~sql
SELECT object_name, object_type, status
FROM user_objects
WHERE object_name = UPPER('<objektum>');

SELECT type, line, position, text
FROM user_errors
WHERE name = UPPER('<objektum>')
ORDER BY type, sequence;
~~~

**Hibakeresés.** ORA-00942 esetén kapcsolat, séma, objektumnév és jogosultság. ORA-00904 esetén oszlop vagy alias. ORA-02291 esetén hiányzó szülőkulcs. ORA-01031 esetén szükséges jog vagy kvóta. PLS- hibánál olvasd el az első fordítási hibát és a jelzett sor előtti utasítást is. Az intézményi menüpontok vagy gyorsbillentyűk kliensverzió és beállítás szerint eltérhetnek.

## Alkalmazás gyakorlás közben

Kapcsolódás után SQL Window-ban először SELECT USER FROM dual segítségével azonosítsd a felhasználót. Egyetlen ismert lekérdezéssel próbáld az F8 futtatást. Tárolt egység fordítása után a USER_ERRORS eredményét is nézd meg, majd külön teszthívással figyeld a kimenetet.

---

**Ellenőrzés a továbblépés előtt.** A SELECT USER a várt kapcsolatot mutatja.

[← Adatbázisok 2 · Oracle 11g](../../README.md) · [Következő → Saját séma · belépés, létrehozás vagy folytatás](peldak/sema.md) · [Elakadtam](../HIBAKERESO/README.md)
