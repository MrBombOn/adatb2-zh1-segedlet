# Táblák és megszorítások

[Vissza a START döntési pontjához](../../../START/02-tabla.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../../FOGALMAK/SQL/README.md)

1. Írd fel az oszlop nevét és típusát. Azonosítóhoz gyakori a `NUMBER`, szöveghez `VARCHAR2(n CHAR)`, fix egybetűs kódhoz `CHAR(1)`, időponthoz `DATE` vagy `TIMESTAMP`. A `NUMBER(6,3)` összesen hat számjegyet enged, ebből hármat a tizedespont után. Telefonszám szövegként őrzi a kezdő nullát.
2. Előbb a szülőt hozd létre. A PK egyedi és kötelező. Az FK létező szülőre mutat, a `NOT NULL` teszi kötelezővé a megadását. A `CHECK (<oszlop> > 0)` önmagában átengedi a NULL-t.
3. Ha a feladat kéri, a megszorításokat utólag és beszédes névvel add hozzá. 11g-ben az azonosítók jellemző határa 30 bájt.

A tábladefiníció alakja `CREATE TABLE <tábla> (<oszlopdefiníciók>)`. Egy oszlopdefiníció például `cimke VARCHAR2(60 CHAR)`. Több definíció közé vessző kerül. Névvel ellátott kötelezőség az oszlop típusát követheti: `CONSTRAINT <név> NOT NULL`.

Az utólagos szabály alakja `ALTER TABLE <tábla> ADD CONSTRAINT <név> <szabály>`. A szabály helyére például `PRIMARY KEY (<kulcs>)`, `UNIQUE (<oszlop>)`, `CHECK (<feltétel>)` vagy `FOREIGN KEY (<fk>) REFERENCES <szülő>(<pk>)` kerül. Kötelező mezőhöz a `MODIFY (<oszlop> CONSTRAINT <név> NOT NULL)` változatot használd.

**Séma.** Admin kapcsolatban `CREATE USER <uj_user> IDENTIFIED BY <jelszo> DEFAULT TABLESPACE <tabla_ter> QUOTA <meret> ON <tabla_ter>`, majd `GRANT CREATE SESSION, CREATE TABLE TO <uj_user>`. Külön add a kért `CREATE VIEW`, `CREATE TYPE`, `CREATE PROCEDURE`, `CREATE TRIGGER`, `CREATE SEQUENCE` vagy `CREATE JOB` jogot. Idegen séma táblájához objektumjog, például `GRANT SELECT ON <objektum> TO <user>`. Definer rights tárolt program fordításához közvetlen objektumjog kellhet. A synonym névfeloldást ad, az elérés jogát külön kell biztosítani. A `WITH GRANT OPTION` objektumjog továbbadására, a `WITH ADMIN OPTION` rendszerszintű jog vagy szerep továbbadására szolgál.

**Mit helyettesíts be?** A felhasználó neve lesz a séma neve. A jelszó helyére a gyakorlófeladatban megadott jelszó kerül, a kis- és nagybetűk számítanak. A táblatér az adatbázisban létező táblatér neve. A kvóta tárhelykorlát, például `20M`. A `DEFAULT TABLESPACE` és a `QUOTA` opcionális részei a létrehozásnak. Belépéshez `CREATE SESSION`, táblákhoz `CREATE TABLE` és megfelelő tárhely, saját nézethez `CREATE VIEW` kell. Új kapcsolatban a `SELECT USER FROM dual` eredménye mutatja, hogy sikerült-e átváltanod.

**Újrafuttatható séma-előkészítés.** A `DROP USER <uj_user> CASCADE` csak ellenőrzött, feláldozható gyakorlósémához való. DDL-t PL/SQL-ből `EXECUTE IMMEDIATE` futtat. Csak a hiányzó felhasználó ORA-01918 hibáját kezeld külön `PRAGMA EXCEPTION_INIT(e_missing, -1918)` deklarációval. A többi hiba jusson a hívóhoz. Adminból törölj, majd az új felhasználóval csatlakozz vissza. DDL előtt és sikeres DDL után az Oracle implicit commitot végez.

**Ellenőrzés.** `USER_TAB_COLUMNS`, `USER_CONSTRAINTS`, `USER_CONS_COLUMNS`. Próbálj érvényes sort, duplikált kulcsot, hiányzó szülőt és olyan értéket, amely éppen elbukik a CHECK-en.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik táblában tároljam ezt az adatot?”

1. Írj két külön eseményt ugyanahhoz az eszközhöz. Jelöld, mely tulajdonság marad közös és melyik változik eseményenként.
2. Rendelj oszloptípust a tárolt jelentéshez. A `0012` kód szövegként megtartja a vezető nullákat.
3. Rajzolj be egy második eseménysort. A két eseménynek külön azonosítója, de ugyanaz az eszközhivatkozása lehet.

**Hasonló művelet korábbi lapon:** [ZH1 / 2. Két összefüggő tábla](../../../GYAKORLAS/ZH/zh1/02-2-ket-osszefuggo-tabla.md) · [ZH1-POT / 1. Szülő és eseménytábla](../../../GYAKORLAS/ZH/zh1-pot/02-1-szulo-es-esemenytabla.md).

---

[← Oracle 11g SQL](../../FOGALMAK/SQL/README.md) · [Következő → Lekérdezés](../../LEKERDEZES/fogalmak/02-lekerdezes.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kulcs.md)
