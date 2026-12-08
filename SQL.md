# Oracle 11g SQL

[Vissza](README.md) · [Feladatmondatok](FELISMERES.md) · [Gyakorlás](GYAKORLAS.md)

## Táblák és megszorítások

1. Írd fel az oszlop nevét és típusát. Azonosítóhoz gyakori a `NUMBER`, szöveghez `VARCHAR2(n CHAR)`, fix egybetűs kódhoz `CHAR(1)`, időponthoz `DATE` vagy `TIMESTAMP`. A `NUMBER(6,3)` összesen hat számjegyet enged, ebből hármat a tizedespont után. Telefonszám szövegként őrzi a kezdő nullát.
2. Előbb a szülőt hozd létre. A PK egyedi és kötelező. Az FK létező szülőre mutat, a `NOT NULL` teszi kötelezővé a megadását. A `CHECK (<oszlop> > 0)` önmagában átengedi a NULL-t.
3. Ha a feladat kéri, a megszorításokat utólag és beszédes névvel add hozzá. 11g-ben az azonosítók jellemző határa 30 bájt.

A tábladefiníció alakja `CREATE TABLE <tábla> (<oszlopdefiníciók>)`. Egy oszlopdefiníció például `cimke VARCHAR2(60 CHAR)`. Több definíció közé vessző kerül. Névvel ellátott kötelezőség az oszlop típusát követheti: `CONSTRAINT <név> NOT NULL`.

Az utólagos szabály alakja `ALTER TABLE <tábla> ADD CONSTRAINT <név> <szabály>`. A szabály helyére például `PRIMARY KEY (<kulcs>)`, `UNIQUE (<oszlop>)`, `CHECK (<feltétel>)` vagy `FOREIGN KEY (<fk>) REFERENCES <szülő>(<pk>)` kerül. Kötelező mezőhöz a `MODIFY (<oszlop> CONSTRAINT <név> NOT NULL)` változatot használd.

**Séma.** Admin kapcsolatban `CREATE USER <uj_user> IDENTIFIED BY <jelszo> DEFAULT TABLESPACE <tabla_ter> QUOTA <meret> ON <tabla_ter>`, majd `GRANT CREATE SESSION, CREATE TABLE TO <uj_user>`. Külön add a kért `CREATE VIEW`, `CREATE TYPE`, `CREATE PROCEDURE`, `CREATE TRIGGER`, `CREATE SEQUENCE` vagy `CREATE JOB` jogot. Idegen séma táblájához objektumjog, például `GRANT SELECT ON <objektum> TO <user>`. Definer rights tárolt program fordításához közvetlen objektumjog kellhet. A synonym névfeloldást ad, az elérés jogát külön kell biztosítani. A `WITH GRANT OPTION` objektumjog továbbadására, a `WITH ADMIN OPTION` rendszerszintű jog vagy szerep továbbadására szolgál.

**Mit helyettesíts be?** A felhasználó neve lesz a séma neve. A jelszó helyére a gyakorlófeladatban megadott jelszó kerül, a kis- és nagybetűk számítanak. A táblatér az adatbázisban létező táblatér neve. A kvóta tárhelykorlát, például `20M`. A `DEFAULT TABLESPACE` és a `QUOTA` opcionális részei a létrehozásnak. Belépéshez `CREATE SESSION`, táblákhoz `CREATE TABLE` és megfelelő tárhely, saját nézethez `CREATE VIEW` kell. Új kapcsolatban a `SELECT USER FROM dual` eredménye mutatja, hogy sikerült-e átváltanod.

**Újrafuttatható séma-előkészítés.** A `DROP USER <uj_user> CASCADE` csak ellenőrzött, feláldozható gyakorlósémához való. DDL-t PL/SQL-ből `EXECUTE IMMEDIATE` futtat. Csak a hiányzó felhasználó ORA-01918 hibáját kezeld külön `PRAGMA EXCEPTION_INIT(e_missing, -1918)` deklarációval. A többi hiba jusson a hívóhoz. Adminból törölj, majd az új felhasználóval csatlakozz vissza. DDL előtt és sikeres DDL után az Oracle implicit commitot végez.

**Ellenőrzés.** `USER_TAB_COLUMNS`, `USER_CONSTRAINTS`, `USER_CONS_COLUMNS`. Próbálj érvényes sort, duplikált kulcsot, hiányzó szülőt és olyan értéket, amely éppen elbukik a CHECK-en.

## Lekérdezés

Egy táblához kezdd egy `SELECT <oszlop> FROM <tabla>` lekérdezéssel. A `WHERE` egyedi sorokat szűr, az `ORDER BY` rendezi a végeredményt. `DISTINCT` az összes kijelölt oszlop együttes ismétlődését szűri. A `NULL` ismeretlen vagy hiányzó érték. Teszteld `IS NULL`-lal, jeleníts meg alapértéket `NVL(<expr>, <alap>)` vagy `COALESCE` segítségével. Szövegrész keresése `UPPER(<nev>) LIKE '%A%'`. A `BETWEEN` mindkét határt tartalmazza.

**Kapcsolás és összesítés.** Kapcsolj először a kulcson, nézd meg a sorszámot. Majd csoportosíts egy szülőnként. A pár nélküli szülőt a `LEFT JOIN` tartja meg. A jobb oldal feltételét tedd az `ON`-ba, ha a szülőnek akkor is meg kell maradnia, amikor a feltételhez nincs megfelelő gyerek.

A kapcsolás alakja `LEFT JOIN <gyerek> g ON g.<fk> = s.<pk>`, ahol `s` a szülő rövid neve. A csoport kulcsai a `GROUP BY <oszlopok>` részbe kerülnek. A csoport darabszámára például `HAVING COUNT(<gyerek_pk>) >= <minimum>` szűr.

Darabszámhoz `COUNT(<gyerek_pk>)`, feltételes pontozáshoz `SUM(CASE WHEN <feltétel> THEN 1 ELSE 0 END)`. Rendezett felsorolás alakja `LISTAGG(<szöveg>, '<elválasztó>') WITHIN GROUP (ORDER BY <rendezés>)`. A csoport kulcsát és a szűrés szintjét a feladatból állapítsd meg.

`COUNT(*)` a pár nélküli szülő üres kapcsolt sorát is számolná. Több egy-a-többhöz kapcsolatnál a JOIN felszorozhatja a sorokat. Ilyenkor táblaáganként aggregálj kapcsolás előtt. 11gR2 `LISTAGG` szöveghatáránál ORA-01489 jöhet.

**Legelső/legutolsó.** Előbb rendezz zárt belső lekérdezésben, használj egyedi második kulcsot holtversenyre, majd kívül szűrj `WHERE ROWNUM <= <n>`. Ha a kiválasztott szülőhöz minden gyerek kell, a szülőt választod ki először, és utána kapcsolod. `FETCH FIRST` és `LIMIT` helyett ezt használd 11g-ben.

**Csoportérték minden sor mellett.** `SUM(<ertek>) OVER (PARTITION BY <csoport>)` megtartja az eredeti sorokat. `ROW_NUMBER() OVER (PARTITION BY <csoport> ORDER BY <ertek> DESC, <pk>)` sorszámot ad. `RANK` holtverseny után kihagy helyet, `DENSE_RANK` nem. Analitikus eredményre kívül szűrj. Pár hiányára jó a korrelált `NOT EXISTS`, amelyet a szülő kulcsára kapcsolsz.

**Dátum.** Naptári nap kezdete `TRUNC(SYSDATE)`, egy hónappal előbb `ADD_MONTHS(TRUNC(SYSDATE), -1)`. Küszöbnél adj szabályt az egyenlő határra is. A nap soraihoz `<datum> >= <nap> AND <datum> < <nap> + 1`. Fix literál `DATE '2026-12-01'`, megjelenítés `TO_CHAR(<datum>, 'YYYY-MM-DD')`. A DATE órát, percet és másodpercet is tárol.

**Halmaz és CASE.** Azonos számú, kompatibilis oszlopokkal `UNION` egyedivé tesz, `UNION ALL` mindent megtart, `INTERSECT` közös sorokat, `MINUS` az elsőből hiányzó második párjait adja vissza. `CASE WHEN <feltetel> THEN <ertek1> ELSE <ertek2> END` oszlopként is működik.

## Adatmódosítás

- **Több rekord egy utasításban.** Szintaktikai váz: `INSERT ALL INTO <tabla> (<oszlopok>) VALUES (<ertekek>) INTO <tabla> (<oszlopok>) VALUES (<ertekek>) SELECT 1 FROM dual`. Második cél esetén a megfelelő tábla nevét add. Az Oracle a többtáblás beszúrást egy utasításként kezeli. Ellenőrizd a szülő–gyerek kulcsokat és a két célt.
- **Üres szerkezet.** `CREATE TABLE <cel> AS SELECT <oszlopok> FROM <forras> WHERE 1 = 0`. A CTAS nem viszi át automatikusan a PK/FK/UNIQUE/CHECK megszorításokat és indexeket. A szükséges elemeket külön hozd létre.
- **Új sor, ha hiányzik.** Az egyezés kulcson történjen, a forrás kulcsa legyen egyedi. Ismételd meg a futtatást és ellenőrizd, hogy a darabszám változatlan.

A cél és a forrás megnevezése `MERGE INTO <cél> c USING <forrás> f`. A `c` és az `f` helyi rövid név. Az összehasonlításhoz `ON (c.<kulcs> = f.<kulcs>)`, a hiányzó sor ágához `WHEN NOT MATCHED THEN INSERT (<oszlopok>) VALUES (<forrásértékek>)` tartozik.

- **Szétválogatás.** `INSERT FIRST WHEN <feltetel> THEN INTO <cel1> (...) VALUES (...) ELSE INTO <cel2> (...) VALUES (...) SELECT ... FROM <forras>`. `FIRST` az első illeszkedő ágat használja. `ALL` minden illeszkedő ágba beszúr. A SELECT-ben nevezd el az ágakban használt kifejezéseket. NULL és határnap legyen a tesztben.
- **Százalékos frissítés.** Növelésnél `SET <ertek> = <ertek> * (1 + <szazalek>/100)`. `WHERE EXISTS (SELECT 1 FROM <gyerek> g WHERE g.<fk> = a.<pk>)` a kapcsolattal rendelkező sorokat választja. Összeg szerinti frissítéshez előbb képezz egy forrást `GROUP BY <fk> HAVING SUM(...) >= ...` használatával. Ebből lehet illeszkedő ágú `MERGE`-et vagy korrelált `UPDATE`-et készíteni. Teszteld az egyenlő határt és a pár nélküli sort.
- **Törlés.** Ugyanazzal a WHERE-rel előbb SELECT. Ezután `DELETE FROM <tabla> WHERE <feltetel>`. `TRUNCATE` DDL, azonnali tranzakciós következményekkel. Gyakorláskor `SAVEPOINT <pont>`, változtatás, ellenőrzés, majd `ROLLBACK TO <pont>` vagy `COMMIT`.

## Nézetek és sémaobjektumok

- `CREATE OR REPLACE VIEW <nev> AS <select>`. A nézet lekérdezést tárol. Aggregált nézet általában nem közvetlenül írható. Egyszerű, módosítható nézetnél `WITH CHECK OPTION` a szűrőnek megfelelő állapotot védi, `WITH READ ONLY` tiltja a DML-t. Összetett nézethez szükség esetén `INSTEAD OF` trigger.
- `CREATE INDEX <idx> ON <tabla> (<oszlop>)` segíthet a keresésben, íráskor fenntartási költsége van. A partíció nagy táblát rendez elkülöníthető részekbe. Tartományos váz: `PARTITION BY RANGE (<kulcs>) (PARTITION <resz> VALUES LESS THAN (<hatar>), PARTITION <maradek> VALUES LESS THAN (MAXVALUE))`. Elérhetőség kiadástól függ.
- A tablespace logikai tároló, datafile a hozzá tartozó fizikai fájl. Az instance memóriából és háttérfolyamatokból áll. Normalizáláskor különítsd el az entitásokat, és az egy-a-többhöz kapcsolatot FK-val, a több-a-többhöz kapcsolatot kapcsolótáblával ábrázold. A kapcsolótábla üzleti egyediségét külön ellenőrizd.

[Oracle 11gR2 SQL Language Reference](https://docs.oracle.com/cd/E11882_01/server.112/e41084/toc.htm)
