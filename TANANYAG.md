# Tananyagmutató · 14 előadás és 12 gyakorlati csomag

[Kezdőlap](README.md) · [Behelyettesítési útmutató](BEHELYETTESITES.md) · [Öt ZH3-levezetés](ZH/zh3-levezetes.md)

Az előadások a Moodle PDF-ek számozását követik. A gyakorlati csomagoknál a ZIP pontos dátumát és sorszámát keresd a saját példányodban. Az alábbi fájlnevek megmutatják, hol találod az adott változatot.

## Előadások

[00 · Bevezetés és Oracle a gyakorlatban](#ea-00) · [01 · Reláció, tárolás és séma](#ea-01) · [02 · SQL, modell és normalizálás](#ea-02) · [03 · DML, DDL, tranzakció és jog](#ea-03) · [04 · Táblák, nézetek, indexek és partíciók](#ea-04) · [05 · Tárolt programok és csomagok](#ea-05) · [06 · Elágazások, ciklusok és kurzor](#ea-06) · [07 · Objektumok, gyűjtemények és LOB](#ea-07) · [08 · Tranzakciók, zárak és autonóm műveletek](#ea-08) · [09 · Triggerek és szekvenciák](#ea-09) · [10 · Kivételek és jobok](#ea-10) · [11 · Speciális nézetek és táblák](#ea-11) · [12 · Natív dinamikus SQL és DBMS_SQL](#ea-12) · [13 · Nem relációs tárolás, MUMPS, MongoDB, XML](#ea-13)

## Gyakorlati csomagok

- [20261129 · Alapmodell és beszúrás](#gy-1)
- [20261129 (1) · SELECT és induló DML/DDL](#gy-2)
- [20261129 (3) · Nézet és módosítás](#gy-3)
- [20261129 (4) · Függvények és visszatérési utak](#gy-4)
- [20261129 (5) · Eljárás, előzmény, csomag és output](#gy-5)
- [20261129 (6) · Kurzorváltozatok, típus, BULK COLLECT](#gy-6)
- [20261129 (7) · Dinamikus műveletek, %ROWTYPE és zárolás](#gy-7)
- [20261129 (8) · Kulcsgenerálás, naplózás és kivételek](#gy-8)
- [20261129 (9) · Scheduler és dinamikus kurzorok](#gy-9)
- [20261129 (10) · Opcionális szűrők és függőségek](#gy-10)
- [20261208 · A dátumos listázás decemberi csomagja](#gy-11)
- [20261208 (1) · Oszlopstatisztika, kollekció, XML/CLOB és paraméterátadás](#gy-12)

<a id="ea-00"></a>

### 00. Bevezetés és Oracle a gyakorlatban

A kliens kapcsolatot nyit, az adatbázis tárolja az objektumokat. A céges és technológiai bevezetés után a gyakorlásban azt ellenőrizd, mely adatbázisban és felhasználóval dolgozol. [Kapcsolódó magyarázat](KORNYEZET.md)

<a id="ea-01"></a>

### 01. Reláció, tárolás és séma

Különítsd el az adatbázist, az instance-t, a felhasználót, a táblateret és a táblát. A táblatér logikai tároló, az adatfájl fizikai állomány. Új tábla és új felhasználó létrehozása külön művelet. [Kapcsolódó magyarázat](SEMA/README.md)

<a id="ea-02"></a>

### 02. SQL, modell és normalizálás

Ha egy sorba több ismétlődő értéket írnál, vizsgáld meg a külön gyerektáblát. A lekérdezésnél előbb az egy eredménysor jelentését mondd ki, majd válassz szűrést, kapcsolást és csoportosítást. [Kapcsolódó magyarázat](LEKERDEZES/PELDAK.md)

<a id="ea-03"></a>

### 03. DML, DDL, tranzakció és jog

A DELETE sorokat érint, a DROP a sémaobjektumot. DDL előtt gondolj az implicit commitra. Idegen séma táblájának olvasásához objektumjog kellhet. A synonym egy név, a hozzáférést külön jog adja. [Kapcsolódó magyarázat](SQL.md)

<a id="ea-04"></a>

### 04. Táblák, nézetek, indexek és partíciók

A constraint üzleti szabályt véd, az index hozzáférési útvonalat adhat. Tartománypartíciónál olvasd el, hogy a felső határ kizáró-e. Nézethez először a mögöttes SELECT-et futtasd le. [Kapcsolódó magyarázat](SQL.md#nézetek-és-sémaobjektumok)

<a id="ea-05"></a>

### 05. Tárolt programok és csomagok

A specifikáció mutatja, mit hívhat a kliens. A törzs adja a megvalósítást. Ha a létrehozás után INVALID az objektum, az első fordítási hibát és az érintett függőséget vizsgáld. [Kapcsolódó magyarázat](PROGRAM/PELDAK.md)

<a id="ea-06"></a>

### 06. Elágazások, ciklusok és kurzor

Egy sorhoz SELECT INTO, több sor feldolgozásához kurzor vagy tömeges gyűjtés alkalmas. A CASE ágak sorrendje számít, ha ugyanarra az adatra két feltétel is igaz. [Kapcsolódó magyarázat](PROGRAM/README.md)

<a id="ea-07"></a>

### 07. Objektumok, gyűjtemények és LOB

A RECORD a PL/SQL blokk adatszerkezete lehet, az önálló SQL objektumtípus lekérdezésben és SQL listában is használható. Gyűjteménynél ellenőrizd az inicializálást és az indexelést. [Kapcsolódó magyarázat](TIPUS/PELDAK.md)

<a id="ea-08"></a>

### 08. Tranzakciók, zárak és autonóm műveletek

A sorzárat külön munkamenetből próbáld. Ha két tranzakció ellentétes sorrendben vár egymás erőforrására, deadlock alakulhat ki. Autonóm napló esetén a napló és az üzleti módosítás külön zárul. [Kapcsolódó magyarázat](ZH/zh3-levezetes.md#zarolas)

<a id="ea-09"></a>

### 09. Triggerek és szekvenciák

Válaszd meg az eseményt, az időpontot és a szintet. Sortriggerben az OLD és NEW szerepe INSERT, UPDATE és DELETE esetében eltér. Új kulcshoz előbb működő szekvencia szükséges. [Kapcsolódó magyarázat](HALADO/README.md#lepes-1)

<a id="ea-10"></a>

### 10. Kivételek és jobok

A hiba kiírása, továbbadása és átalakítása eltérő hatást gyakorol a hívóra. Jobnál külön szemléld az eljárás üzleti eredményét és a Scheduler futási állapotát. [Kapcsolódó magyarázat](ZH/zh3-levezetes.md#utemezes)

<a id="ea-11"></a>

### 11. Speciális nézetek és táblák

Nézet definíciót tárol, materializált nézet eredményadatot is. Ideiglenes táblánál az ON COMMIT opció dönt az adat élettartamáról. Külső táblához a DIRECTORY szerveroldali helyre mutat. [Kapcsolódó magyarázat](HALADO.md#kitekintés)

<a id="ea-12"></a>

### 12. Natív dinamikus SQL és DBMS_SQL

A fix eredményalak és változó érték gyakran kezelhető natív SQL-lel és binddal. Futás közben azonosítandó oszlopoknál a DBMS_SQL oszlopleírása és típushoz kötött kiolvasása kerül előtérbe. [Kapcsolódó magyarázat](HALADO.md#dinamikus-sql)

<a id="ea-13"></a>

### 13. Nem relációs tárolás, MUMPS, MongoDB, XML

Kitekintés a tárgyleírás szerint. Dokumentumban egy entitás változó felépítésű mezői együtt tárolhatók. XML esetén külön kérdés az XML-szerkezet előállítása, az elemek kiválasztása és a szöveg CLOB-ban kezelése. [Kapcsolódó magyarázat](HALADO.md#kitekintés)

<a id="gy-1"></a>

### Gyakorlat-20261129 · Alapmodell és beszúrás

Az admin- és a sémaszkriptek kapcsolatai eltérnek. Rajzold fel a kulcsokat, mielőtt feltöltöd a táblákat. A lekérdezés eredménysorait a beszúrt kapcsolatokból előre számold ki. [Kapcsolódó magyarázat](TABLA/README.md)

**A csomag fájljai**

- `001_sys.sql`
- `002_dog_manager.sql`
- `003_vacc.sql`
- `004_dog_manager_insert_data.sql`
- `005_selects.sql`

<a id="gy-2"></a>

### Gyakorlat-20261129 (1) · SELECT és induló DML/DDL

Olvasd szét az adatdefiníciót és az adatváltoztatást. UPDATE előtt azonos feltételű SELECT mutassa meg a célkulcsokat. DDL-t ne tegyél visszagörgetésre épülő DML-próba közepére. [Kapcsolódó magyarázat](ADAT/PELDAK.md)

**A csomag fájljai**

- `001_sys.sql`
- `002_dog_manager.sql`
- `003_selects.sql`
- `004_dml_ddl_indulo.sql`

<a id="gy-3"></a>

### Gyakorlat-20261129 (3) · Nézet és módosítás

A nézet eredménye változhat az alaptábla adatainak módosításakor. Módosítás előtt és után ugyanazzal a lekérdezéssel olvasd ki ugyanazt a kulcsot. [Kapcsolódó magyarázat](LEKERDEZES/README.md)

**A csomag fájljai**

- `00_sys.sql`
- `01_dog_manager.sql`
- `02_view.sql`
- `03_dog_manager_update.sql`
- `04_select_view.sql`

<a id="gy-4"></a>

### Gyakorlat-20261129 (4) · Függvények és visszatérési utak

Dátum mínusz szám napokkal tol vissza. A darabszám szerinti elágazást és a SELECT INTO kivételágait külön vizsgáld 0, 1, több eredmény mellett. [Kapcsolódó magyarázat](PROGRAM/PELDAK.md)

**A csomag fájljai**

- `00_sys.sql`
- `01_dog_manager.sql`
- `02_get_prev_date.fnc`

<a id="gy-5"></a>

### Gyakorlat-20261129 (5) · Eljárás, előzmény, csomag és output

Kövesd végig a módosított kulcsot az eredeti és a történeti táblában. A tesztfájlban különítsd el a hívás paramétereit és a megfigyelt kimenetet. [Kapcsolódó magyarázat](PROGRAM/README.md)

**A csomag fájljai**

- `00_sys.sql`
- `01_dog_manager.sql`
- `02_add_vacc_type.prc`
- `03_add_vacc_type_test.tst`
- `04_dog_owner_hist.sql`
- `05_change_owner.prc`
- `06_pkg_my_package.pck`
- `07_pkg_my_package_test.tst`
- `08_all_dog_details.prc`
- `09_dbms_output.sql`

<a id="gy-6"></a>

### Gyakorlat-20261129 (6) · Kurzorváltozatok, típus, BULK COLLECT

A 04 jelű eljárás közvetlen FOR lekérdezéssel jár be, az 05 nevesített kurzoros FOR-ral, a 06 kézzel nyit és olvas. Hasonlítsd össze, ki zárja a kurzort. Az objektumlistás változatban a sor helyett példány kerül a gyűjteménybe. [Kapcsolódó magyarázat](TIPUS/README.md)

**A csomag fájljai**

- `00_sys.sql`
- `00_type_grant.sql`
- `01_get_last_modification.fnc`
- `02_get_last_modification_v2.fnc`
- `03_for_loop.sql`
- `04_print_all_dogs.prc`
- `05_print_all_dogs.prc`
- `06_print_all_dogs.prc`
- `07_ty_vacc_type.typ`
- `08_ty_vacc_type_l.tps`
- `09_bulk_collect.sql`
- `10_concat.sql`
- `11_single_type.sql`
- `12_assoc_array.sql`

<a id="gy-7"></a>

### Gyakorlat-20261129 (7) · Dinamikus műveletek, %ROWTYPE és zárolás

Ugyanazt a kulcsot két külön sessionben vizsgáld. Írd fel külön, ki tartja az első zárat és mely műveletre vár a másik session. Egyetlen várakozás még nem jelent deadlockot. [Kapcsolódó magyarázat](ZH/zh3-levezetes.md#zarolas)

**A csomag fájljai**

- `00_sys.sql`
- `01_sys_deadlock_grant.sql`
- `02_dynamic.sql`
- `03_rowtype.sql`
- `04_dog_manager_deadlock.pdc`
- `05_table.sql`
- `06_dog_change_owner.prc`

<a id="gy-8"></a>

### Gyakorlat-20261129 (8) · Kulcsgenerálás, naplózás és kivételek

Kövesd az eseményláncot a beszúrástól a triggeren keresztül a naplóig. Kísérletként írd fel, rollback után melyik változás maradhat meg, ha a napló autonóm tranzakcióban készült. [Kapcsolódó magyarázat](ZH/zh3-levezetes.md#hibak)

**A csomag fájljai**

- `00_sys.sql`
- `01_sys_grant_to_dog_manager.sql`
- `02_dog_seq.sql`
- `03_dog_seq_trg.trg`
- `04_dog_manager_vacc_type_alters_seq.sql`
- `05_vacc_type_trg.trg`
- `06_dog_manager_vacc_type_h.sql`
- `07_vacc_type_h_trg.trg`
- `08_pkg_dog_owner.pck`
- `09_dog_owner_ch_trg.trg`
- `10_err_log.sql`
- `11_pkg_err_log.pck`
- `12_pkg_exception.pks`
- `13_pkg_dog_owner.pck`

<a id="gy-9"></a>

### Gyakorlat-20261129 (9) · Scheduler és dinamikus kurzorok

Hasonlítsd össze a natív REF CURSOR, az EXECUTE IMMEDIATE és a DBMS_SQL életciklusát. A DBMS_SQL.DEFINE_COLUMN az eredmény helyét és típusát készíti elő, a COLUMN_VALUE a FETCH után olvassa ki az adott oszlopot. [Kapcsolódó magyarázat](ZH/zh3-levezetes.md#dinamikus)

**A csomag fájljai**

- `00_sys.sql`
- `01_sys_grant.sql`
- `02_job.sql`
- `03_dog_manager_cursor.sql`
- `04_dog_manager_dbms_sql.sql`
- `05_dog_manager_execute_immediate.sql`

<a id="gy-10"></a>

### Gyakorlat-20261129 (10) · Opcionális szűrők és függőségek

Próbáld ki a név- és dátumszűrőt négy kombinációban: egyik sem, csak az első, csak a második, mindkettő. A kiadott példa két bindot a belső adatforrásban mindig szerepeltet. Így ugyanazt a két értéket adhatja át a USING listában. [Kapcsolódó magyarázat](BEHELYETTESITES.md#halado)

**A csomag fájljai**

- `00_sys.sql`
- `01_list_dogs_by_birth_date.fnc`
- `02_test_list_dogs_by_birth_date.tst`
- `03_dependencies.sql`

<a id="gy-11"></a>

### Gyakorlat-20261208 · A dátumos listázás decemberi csomagja

Ugyanezt a feladattípust ellenőrizd nulla találattal is. A lista típusát és a benne tárolt objektum alakját a fordítás előtt kell létrehozni. Függőséget a USER_DEPENDENCIES nézetben vizsgálhatsz. [Kapcsolódó magyarázat](TIPUS/PELDAK.md)

**A csomag fájljai**

- `00_sys.sql`
- `01_list_dogs_by_birth_date.fnc`
- `02_test_list_dogs_by_birth_date.tst`
- `03_dependencies.sql`

<a id="gy-12"></a>

### Gyakorlat-20261208 (1) · Oszlopstatisztika, kollekció, XML/CLOB és paraméterátadás

Oszloponként számolt COUNT(oszlop) kihagyja a NULL-t. A FIRST/NEXT és EXISTS törölt indexeknél is használható. CLOB-nál külön próba a hossz, részszöveg és keresési pozíció. IN OUT esetén figyeld meg a hívó változóját sikeres visszatérés után. [Kapcsolódó magyarázat](BEHELYETTESITES.md#program)

**A csomag fájljai**

- `00_sys.sql`
- `01_dependencies.sql`
- `02_dog_manager_col_stats.sql`
- `03_ty_vacc_type_l.tps`
- `04_collections.sql`
- `05_xml_clob_complex_bonus.sql`
- `06_reference_vs_value.sql`

## Összetett órai példák levezetése

### Opcionális keresőfeltételek és objektumlista

1. Nevezd el a két bemenetet, és határozd meg a hiányuk jelentését. Egy hiányzó névrészlet például jelentheti a névszűrés kikapcsolását. Ez más feladat, mint a NULL nevű rekordok keresése.
2. A dátumhatárt DATE típusú változóban tartsd. A névrészlet szöveges érték. A keresési mintában a százalék mindkét oldalon részszövegkeresést jelent, kizárólag a végén pedig előtagkeresést.
3. Rajzolj négy sort a név megadva/hiányzik és dátum megadva/hiányzik kombinációkhoz. Mindegyiknél írd fel, hány kötési hely van a ténylegesen összeálló SQL-ben. Az órai belső SELECT állandó számú helyet tart fenn. Ha más felépítést választasz, a USING listát annak megfelelően kell alakítani.
4. A SELECT-lista egy objektumpéldányt képezzen soronként, ha a visszatérő gyűjtemény ilyen példányokat tárol. Nulla találatnál vizsgáld a lista COUNT-ját. Egyetlen találatnál nézd meg a példány két attribútumát külön.

### Oszloponkénti statisztika ismeretlen oszlopnevekkel

A sor bejárásához és az oszlopnév bejárásához eltérő adatforrás kell. Itt először a USER_TAB_COLUMNS sorain haladsz végig. Egy ilyen sor megmondja, melyik adatmezőről kell statisztikát képezni. A következő lekérdezés már a tényleges adattáblát olvassa.

- A táblanév szűrőként az adatszótárban szöveges **érték**. Az elkészülő statisztikai lekérdezés FROM részében **azonosító**. Az utóbbi helyre egy értékbind nem használható.
- A COUNT, MIN, MAX három kimenet, ezért három megfelelő célváltozót tervezz ugyanabban a sorrendben. Szám és dátum összehasonlításánál az eredeti adattípus szerinti sorrend kell. Szöveggé alakítást a megjelenítéshez végezz meghatározott formátummal.
- Saját próbaadat: három sorban az értékek NULL, 7 és 12. A várt darab 2, minimum 7, maximum 12. Minden sor NULL esetén a darab 0, a szélsőértékek NULL-ok. Egy nem támogatott adattípus hibáját az érintett oszloppal együtt azonosítsd.

### Gyűjtemény törléssel és XML/CLOB feldolgozással

Képzelj el egy inicializált nested table-t az 1, 2 és 3 indexen tárolt elemekkel. A középső elem törlése után COUNT = 2, LAST = 3, EXISTS(2) hamis, NEXT(1) = 3. Emiatt az 1-től COUNT-ig tartó ciklus hézagos listához téves. Bejárás előtt ellenőrizd az üres esetet is.

A bónuszpélda több átalakítást kapcsol össze: relációs sorok → objektumgyűjtemény → XML → megjelenítendő szöveg. Minden lépcső után válassz ellenőrzést. A listában legyen meg a várt elemszám. Az XML-ben az ismétlődő elem azonosítsa az egy példányhoz tartozó attribútumokat. A szöveges formázást csak ezután vizsgáld. Nagy dokumentumnál a rövid VARCHAR2-be alakítás méretkorlátot érhet el.

CLOB olvasási részlet:

```sql
DBMS_LOB.SUBSTR(<clob>, <hossz>, <kezdo_pozicio>)
```

A hossz itt a kért karakterek száma, a kezdőpozíció 1-től számít. Az ABCDE szövegben 2 karakter a 3. pozíciótól CD. Hosszhoz GETLENGTH, részszöveg helyéhez INSTR használható. A találat hiányát és a NULL bemenetet külön vizsgáld.

### Függőségek, napló és jogosultság több egységnél

Egy tárolt rutin táblára, típusra és másik csomagra is épülhet. Fordításnál előbb az alapobjektumokat ellenőrizd, aztán a rájuk hivatkozó egységet. A USER_ERRORS első hibája gyakran közvetlenebb nyom, mint a híváskor látott invalid object üzenet.

Történeti sor írásakor különítsd el az adatváltozást és a hibanaplót. Normál tranzakcióban a történeti sor is visszagördülhet az adatváltozással. Autonóm napló esetén a külön commitolt bejegyzés megmaradhat. Próba közben jegyezd fel a várt üzleti sor és a várt naplósor állapotát siker, illetve rollback után. Az autonóm rutin ne kérje ugyanazt a zárat, amelyet az őt meghívó tranzakció tart.
