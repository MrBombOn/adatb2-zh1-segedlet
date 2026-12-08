# Témakereső · magyar feladatmondat és Oracle-parancs

A GitHub-oldalon nyomj **Ctrl+F**-et, és írj be például ennyit: `FOREIGN KEY`, `hiányzó`, `kvóta` vagy `kurzor`. A témanevek a mappák kezdőlapjára, az alattuk lévő műveletek az adott részlethez visznek.

[Végigvezetett START](../START/README.md) · [ORA- és PLS-hibák](HIBAKERESO/README.md) · [Mi írható a helyőrzőbe?](FOGALMAK/behelyettesites.md)

## Séma és belépés

[Mappa megnyitása](SEMA/README.md) · CREATE USER, GRANT, kvóta, CURRENT_SCHEMA, már létezik

- [CREATE USER és belépési próba](SEMA/peldak/sema.md)
- [1. Felhasználó létrehozása](SEMA/lepesek/01-1-felhasznalo-letrehozasa.md)
- [2. Táblatér és tárhely](SEMA/lepesek/02-2-tablater-es-tarhely.md)
- [3. Belépési és objektumjog](SEMA/lepesek/03-3-belepesi-es-objektumjog.md)
- [4. Kapcsolatváltás és próba](SEMA/lepesek/04-4-kapcsolatvaltas-es-proba.md)
- [5. Ismételhető előkészítés](SEMA/lepesek/05-5-ismetelheto-elokeszites.md)

## Táblák, adattípusok és kulcsok

[Mappa megnyitása](TABLA/README.md) · CREATE TABLE, CHAR, VARCHAR2, NUMBER, ALTER, PRIMARY KEY (PK), FOREIGN KEY (FK), UNIQUE, CHECK

- [Adattípusok és elfogadható értékek](TABLA/peldak/adattipus.md)
- [CREATE TABLE, PK és FK](TABLA/peldak/kulcs.md)
- [ALTER TABLE változatok](TABLA/peldak/alter.md)
- [1. Oszlopdefiníció](TABLA/lepesek/01-1-oszlopdefinicio.md)
- [2. Kulcs vagy ellenőrzés](TABLA/lepesek/02-2-kulcs-vagy-ellenorzes.md)
- [3. Kötelező érték](TABLA/lepesek/03-3-kotelezo-ertek.md)
- [Ideiglenes munkatábla élettartama](TABLA/valtozatok/ideiglenes.md)

## Adatok betöltése és módosítása

[Mappa megnyitása](ADAT/README.md) · INSERT ALL, INSERT FIRST, UPDATE, MERGE, archívum, dátum, SAVEPOINT

- [ADD, MODIFY, INSERT vagy UPDATE](ADAT/peldak/hozzaadas.md)
- [MERGE és ismételhető archívum](ADAT/peldak/archiv.md)
- [1. Egyszerre több sor](ADAT/lepesek/01-1-egyszerre-tobb-sor.md)
- [2. Üres másolat és egyeztetés](ADAT/lepesek/02-2-ures-masolat-es-egyeztetes.md)
- [3. Csak hiányzó kulcs](ADAT/lepesek/03-3-csak-hianyzo-kulcs.md)
- [4. Dátum alapján szétválogatás](ADAT/lepesek/04-4-datum-alapjan-szetvalogatas.md)
- [5. Célzott módosítás](ADAT/lepesek/05-5-celzott-modositas.md)
- [Teljes hónap, időponttal tárolt dátumok](ADAT/valtozatok/honapvege.md)
- [Csak az utolsó lépés visszavonása](ADAT/valtozatok/savepoint.md)

## Lekérdezés és nézet

[Mappa megnyitása](LEKERDEZES/README.md) · LEFT JOIN, GROUP BY, HAVING, LISTAGG, ROW_NUMBER, holtverseny, ROWNUM

- [LEFT JOIN és analitikus nézet](LEKERDEZES/peldak/nezet.md)
- [1. Kapcsolás](LEKERDEZES/lepesek/01-1-kapcsolas.md)
- [2. Csoport és lista](LEKERDEZES/lepesek/02-2-csoport-es-lista.md)
- [3. Sorszám sorvesztés nélkül](LEKERDEZES/lepesek/03-3-sorszam-sorvesztes-nelkul.md)
- [4. Rendezett első sor](LEKERDEZES/lepesek/04-4-rendezett-elso-sor.md)
- [5. Nézet](LEKERDEZES/lepesek/05-5-nezet.md)
- [Mindkettőben szereplő vagy csak az elsőben lévő kulcsok](LEKERDEZES/valtozatok/halmaz.md)
- [Minden első helyezett egy csoportban](LEKERDEZES/valtozatok/holtverseny.md)
- [Két független gyermeklista összesítése](LEKERDEZES/valtozatok/ket-ag.md)
- [Csak azok, akikhez egyetlen megfelelő esemény sem tartozik](LEKERDEZES/valtozatok/nincs-kapcsolat.md)

## Eljárás, függvény és csomag

[Mappa megnyitása](PROGRAM/README.md) · IN, OUT, RETURN, SELECT INTO, kurzor, kivétel, package body

- [Explicit kurzor és OUT paraméterek](PROGRAM/peldak/kurzor.md)
- [1. Egy sor és kivételek](PROGRAM/lepesek/01-1-egy-sor-es-kivetelek.md)
- [2. Háromféle kimenet](PROGRAM/lepesek/02-2-haromfele-kimenet.md)
- [3. Kurzoros bejárás](PROGRAM/lepesek/03-3-kurzoros-bejaras.md)
- [4. Csomag és inicializálás](PROGRAM/lepesek/04-4-csomag-es-inicializalas.md)

## Objektumtípus és gyűjtemény

[Mappa megnyitása](TIPUS/README.md) · OBJECT, SELF, konstruktor, TABLE OF, FIRST, NEXT, EXTEND

- [Konstruktor és objektumlista](TIPUS/peldak/objektum.md)
- [1. Konstruktor](TIPUS/lepesek/01-1-konstruktor.md)
- [2. Objektumok listája](TIPUS/lepesek/02-2-objektumok-listaja.md)
- [3. Kulcs szerinti tömb](TIPUS/lepesek/03-3-kulcs-szerinti-tomb.md)
- [Törölt indexű gyűjtemény biztonságos bejárása](TIPUS/valtozatok/ritka-index.md)

## Trigger, zár, hibanapló, dinamikus SQL és ütemezés

[Mappa megnyitása](HALADO/README.md) · NEXTVAL, trigger, LOCK TABLE, AUTONOMOUS_TRANSACTION, USING, DBMS_SCHEDULER

- [Szekvencia, sortrigger és audit](HALADO/peldak/trigger.md)
- [Autonóm napló és saját hibák](HALADO/peldak/naplo.md)
- [Zárolt csomagolt módosítás](HALADO/peldak/modositas.md)
- [Dinamikus keresés bindokkal](HALADO/peldak/kereso.md)
- [Ütemező és kézi próba](HALADO/peldak/idozites.md)
- [1. Szekvencia és trigger](HALADO/lepesek/01-1-szekvencia-es-trigger.md)
- [2. Zárolás és hiba](HALADO/lepesek/02-2-zarolas-es-hiba.md)
- [3. Bind és több eredménysor](HALADO/lepesek/03-3-bind-es-tobb-eredmenysor.md)
- [4. Ütemező](HALADO/lepesek/04-4-utemezo.md)
- [Futásig ismeretlen oszlopszerkezet](HALADO/valtozatok/dinamikus-alak.md)
- [Autonóm hibanapló visszagörgetett módosításnál](HALADO/valtozatok/naplo.md)

## További tananyag és hibakeresés

[Fogalmak és behelyettesítés](FOGALMAK/README.md) · [Előadások, index, partíció, XML és nem relációs tárolás](../TANANYAG/eloadasok/README.md) · [Gyakorlatok fájlonként](../TANANYAG/gyakorlatok/README.md) · [Hibakódok](HIBAKERESO/README.md)
