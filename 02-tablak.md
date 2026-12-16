# 02 – Táblák, adattípusok, megszorítások

> **Most először csinálod?** [Számozott lépések, külön futtatható kódok és piros behelyettesítési jelölések](lepesek/02.md). Minden lépéshez ott a futtatási ablak, a kód, a feladatból kiolvasandó értékek és az elvárt eredmény; a teljes megoldás és variációi itt lent maradtak.

[Vissza](README.md)

## Adattípusválasztás

| Feladatban | Oracle típus | Jelentés / variáció |
|---|---|---|
| Azonosító, egész szám | NUMBER vagy NUMBER(10,0) | 10 számjegy egész; NUMBER megadott pontosság nélkül rugalmas |
| 6 számjegy, ebből 2 tizedes | NUMBER(6,2) | négy egész + két tizedes; 9999.99 a max pozitív |
| Pénz | NUMBER(12,2) | decimális pontosság; a méretet a követelményhez igazítsd |
| változó hosszú név, kód | VARCHAR2(100 CHAR) | legfeljebb 100 karakter; telefonszám, sorozatszám is szöveg |
| fix kód | CHAR(1 CHAR) | 1 karakter; kitöltés szóközzel |
| dátum és másodperc pontosság | DATE | időrészt is tárol |
| nagyobb időpontpontosság | TIMESTAMP | tört másodpercek; időzónás változat is van |
| nagy szöveg / bináris adat | CLOB / BLOB | LOB, nem VARCHAR2 helyettesítő minden esetben |
| logikai PL/SQL változó | BOOLEAN | 11g-ben nem SQL táblaoszlop |

NULL = hiányzó/ismeretlen érték; nem 0. Oracle-ben az üres karakterlánc NULL-ként viselkedik. Kötelező mező: NOT NULL. A szám SQL literálja ponttal írandó, a szöveg egyszeres idézőjelben, a nevek általában idézőjel nélkül.

## Általános helyőrzős megoldás

**Felismerés:** hozz létre szülőtáblát, kapcsolódó gyermektáblát, az oszlopneveket az INSERT alapján válaszd. Ha ALTER TABLE-t kérnek, NOT NULL kivételével utólag add a megszorításokat.

```sql
CREATE TABLE SZULO_TABLA (
    ELSODLEGES_KULCS NUMBER,
    MEGNEVEZES VARCHAR2(100 CHAR)
        CONSTRAINT SZULO_NEV_NN NOT NULL,
    EGYEDI_KOD VARCHAR2(30 CHAR) NOT NULL,
    FIX_KOD CHAR(1 CHAR) NOT NULL,
    MERTEK NUMBER(6,2),
    LETREHOZAS DATE DEFAULT SYSDATE,
    OPCIONALIS_LEIRAS VARCHAR2(500 CHAR)
);
CREATE TABLE GYERMEK_TABLA (
    ELSODLEGES_KULCS NUMBER,
    HIVATKOZO_KULCS NUMBER NOT NULL,
    NUMERIKUS_ERTEK NUMBER NOT NULL
);
ALTER TABLE SZULO_TABLA ADD CONSTRAINT SZULO_ID_PK
    PRIMARY KEY (ELSODLEGES_KULCS);
ALTER TABLE GYERMEK_TABLA ADD CONSTRAINT GYERMEK_ID_PK
    PRIMARY KEY (ELSODLEGES_KULCS);
ALTER TABLE GYERMEK_TABLA ADD CONSTRAINT GYERMEK_SZULO_FK
    FOREIGN KEY (HIVATKOZO_KULCS) REFERENCES SZULO_TABLA(ELSODLEGES_KULCS);
ALTER TABLE SZULO_TABLA ADD CONSTRAINT SZULO_KOD_UK UNIQUE (EGYEDI_KOD);
ALTER TABLE GYERMEK_TABLA ADD CONSTRAINT GYERMEK_ERTEK_CK CHECK (NUMERIKUS_ERTEK > 0);
ALTER TABLE SZULO_TABLA ADD CONSTRAINT SZULO_NEV_CK CHECK (LENGTH(MEGNEVEZES) >= 4);
```

PK = egyedi és nem NULL; FK = létező szülőre mutat (NULL csak ha megengedett); UNIQUE = egyedi nem NULL értékek; CHECK = igaz vagy ismeretlen, ezért pozitív *kötelező* számhoz NOT NULL is kell. Constraint neve legyen egyedi, beszédes, 11g-ben max. 30 bájt.

## Teljes új példa – kutatóállomások és műszerek

Feladat: állomásoknak egyedi kód, legalább 4 karakteres név; műszereknek kötelező állomás, fix típusbetű, pozitív mérési tartomány. Az azonosító legyen mindkét táblában PK. Az init már tartalmazza ezeket, ezért ezt külön, üres gyakorló sémában vagy az init helyett futtasd.

```sql
CREATE TABLE allomas (
    id NUMBER,
    nev VARCHAR2(100 CHAR) CONSTRAINT allomas_nev_nn NOT NULL,
    kod VARCHAR2(20 CHAR) CONSTRAINT allomas_kod_nn NOT NULL
);
CREATE TABLE muszer (
    id NUMBER,
    allomas_id NUMBER CONSTRAINT muszer_allomas_nn NOT NULL,
    sorozatszam VARCHAR2(30 CHAR) CONSTRAINT muszer_sorszam_nn NOT NULL,
    tipus CHAR(1 CHAR) CONSTRAINT muszer_tipus_nn NOT NULL,
    tartomany NUMBER(6,2) CONSTRAINT muszer_tartomany_nn NOT NULL,
    allapot VARCHAR2(20 CHAR) DEFAULT 'UZEMEL' NOT NULL,
    uzembe_datum DATE NOT NULL
);
ALTER TABLE allomas ADD CONSTRAINT allomas_id_pk PRIMARY KEY(id);
ALTER TABLE muszer ADD CONSTRAINT muszer_id_pk PRIMARY KEY(id);
ALTER TABLE allomas ADD CONSTRAINT allomas_kod_uk UNIQUE(kod);
ALTER TABLE allomas ADD CONSTRAINT allomas_nev_ck CHECK(LENGTH(nev)>=4);
ALTER TABLE muszer ADD CONSTRAINT muszer_allomas_fk
    FOREIGN KEY(allomas_id) REFERENCES allomas(id);
ALTER TABLE muszer ADD CONSTRAINT muszer_sorszam_uk UNIQUE(sorozatszam);
ALTER TABLE muszer ADD CONSTRAINT muszer_tartomany_ck CHECK(tartomany>0);
```

Ellenőrzés:
```sql
SELECT table_name, constraint_name, constraint_type, status
FROM user_constraints ORDER BY table_name, constraint_name;
SELECT table_name,column_name,data_type,data_precision,data_scale,nullable
FROM user_tab_columns ORDER BY table_name,column_id;
```

## Variációk

```sql
-- összetett egyediség: egy állomáson egy sorozatkód
ALTER TABLE muszer ADD CONSTRAINT muszer_allomas_sor_uk
UNIQUE(allomas_id,sorozatszam);
-- megengedett értékek
ALTER TABLE muszer ADD CONSTRAINT muszer_tipus_ck CHECK(tipus IN ('H','N','P'));
-- tábla módosítása
ALTER TABLE muszer ADD megjegyzes VARCHAR2(500 CHAR);
ALTER TABLE muszer MODIFY megjegyzes VARCHAR2(1000 CHAR);
ALTER TABLE muszer RENAME COLUMN megjegyzes TO leiras;
ALTER TABLE muszer DROP COLUMN leiras;
-- megszorítás kezelése (nem vizsgamegoldás kerülőút)
ALTER TABLE muszer DISABLE CONSTRAINT muszer_tipus_ck;
ALTER TABLE muszer ENABLE CONSTRAINT muszer_tipus_ck;
ALTER TABLE muszer DROP CONSTRAINT muszer_tipus_ck;
```

ON DELETE CASCADE csak ha előírt: szülő törlésekor a gyermekek is törlődnek. ON DELETE SET NULL csak opcionális FK esetén. Hiba: ORA-02291 nincs szülő; ORA-02292 van gyermek; ORA-00001 duplikált kulcs; ORA-02290 CHECK sérült; ORA-01400 kötelező mező hiányzik; ORA-01438 túl nagy szám; ORA-12899 túl hosszú szöveg.

## Újrafuttatás
CREATE TABLE nem OR REPLACE; ha létezik, ellenőrizd a szerkezetet, vagy saját eldobható táblát resetelj; függő gyermek előbb. [Részletes útmutató](UJRAFUTTATAS.md).

## INSERT fájlból visszafejtés – hiányzó ID és adattípusok

Ha a feladat mellékelt INSERT scriptet ad, előbb olvasd el, de még ne futtasd. A CREATE TABLE neve az INSERT INTO utáni név; a zárójelből jön az oszloplista. Ha az INSERT nem tartalmaz ID-t, de a feladat azonosítót és automatikus kitöltést kér, az ID oszlopot akkor is létre kell hozni. A sequence/trigger legyen kész az adatfeltöltés előtt.

Fiktív példa: INSERT INTO kalibracios_minta(kod,telefonszam,jel,mertek,megjegyzes,datum) VALUES('12/3','+3612345678','H',12.50,NULL,DATE '2026-01-15');.

- A kód és telefonszám szöveg (VARCHAR2), akkor is, ha számjegyeket tartalmaz: /, + és vezető nullák megőrzése.
- A fix egy karakteres jel CHAR(1), ha a feladat így írja elő.
- A NUMBER(6,2) összesen hat számjegyet enged, ebből kettő tizedes; a pozitív tartomány maximuma 9999.99. Nem pontosan hat számjegy kötelező.
- A NULL érték az opcionális mezőre utalhat, de a kötelezőségről a feladat dönt. DATE literál → DATE.
- A nem előírt VARCHAR2 hossz saját ésszerű választás; CHAR hosszszemantika ékezetes neveknél is karakterszámot jelent.
- Ha minden megszorításnak beszédes név kell, a NOT NULL-t is nevezd el az oszlop deklarációjában: MEZO VARCHAR2(100 CHAR) CONSTRAINT TABLA_MEZO_NN NOT NULL. A többit külön ALTER TABLE utasítással add hozzá, ha ezt kérik.
- Sorrend: CREATE minden tábla → PK → FK → UNIQUE → CHECK → ellenőrzés. Ne futtasd az INSERT-et addig, amíg az előírt automatikus ID-k nincsenek készen.

### Újrafuttatás és ellenőrzés
Ha egy CREATE vagy ALTER már sikerült, a következő lépés futtatásakor ne futtasd újra a teljes eddigi scriptet. A sikeres forrásblokkokat egy .sql fájlban őrizd meg sorrendben; teszteléskor csak az aktuális blokkot futtasd külön szerkesztőben. ORA-00955 esetén ellenőrizd a USER_TABLES / USER_OBJECTS nézetet. ORA-02260 (már van PK), ORA-02264 (név foglalt), ORA-02261 (már létező egyedi vagy elsődleges kulcs) esetén ellenőrizd a USER_CONSTRAINTS és USER_CONS_COLUMNS nézeteket. Ne töröld automatikusan a meglévő helyes objektumot.

```sql
SELECT c.table_name,c.constraint_name,c.constraint_type,cc.column_name,c.status
FROM user_constraints c
JOIN user_cons_columns cc ON cc.constraint_name=c.constraint_name
WHERE c.table_name='KALIBRACIOS_MINTA'
ORDER BY c.constraint_name,cc.position;
```
A tábla neve helyőrző jellegű fiktív példa. P=PK, R=FK, U=UNIQUE, C=CHECK vagy NOT NULL; ENABLED a bekapcsolt megszorítás.

## Sikeres CREATE, ellenőrzés, ORA-00955 és táblatörlés
A Table created üzenet után a CREATE-t ne futtasd újra. Command Window Dialog: SELECT * FROM muszer; és külön DESC muszer; (Enter). Az üres tábla normális, ha az INSERT még nem történt meg. [Részletes ORA-00955 hibakeresés](12-hibakereses.md#ora-00955).

[DROP TABLE, DELETE, TRUNCATE, CASCADE CONSTRAINTS, PURGE, feltételes törlés – külön léptető](lepesek/TABLATORLES.md). Törlés előtt nézd meg a sémát és a külsőkulcs-kapcsolatokat; a DDL nem visszavonható ROLLBACK-kal.
