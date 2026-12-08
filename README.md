# Adatbázisok 2 · Oracle 11g összpót

**Teljes, másolható Oracle-példát keresel?** [Példatár futtatási sorrenddel](PELDATAR/README.md) · [Elsődleges és idegen kulcs összekötése](PELDATAR/kulcs.md) · [ALTER TABLE változatok](PELDATAR/alter.md) · [Dinamikus keresés](PELDATAR/kereso.md).

## Melyik mappát nyisd meg először?

1. **[Több ZH-ban visszatérő feladatok](01-visszatero/README.md)** – séma, megszorítás, lekérdezés, objektum és PL/SQL csomag. Innen indulj, ha a legtöbbször gyakorolt alapokat keresed.
2. **[Igazolt összetett változatok és ZH3](02-igazolt-valtozatok/README.md)** – ha a feladat több lépést köt össze, vagy a ZH3-próba öt levezetését keresed.
3. **[További lehetséges változatok](03-lehetseges-valtozatok/README.md)** – külön feladatlap holtversenyre, több gyermeklista összesítésére, hiányzó kapcsolatra, mentési pontra és más határesetekre.

**Közvetlenül a tananyagba:** [Behelyettesítés és fogalmak](FOGALMAK/README.md) · [14 előadás, 12 gyakorlati csomag és fájlonkénti útmutatók](TANANYAG/README.md).


**Gyors ugrás:** [Mit írhatok a helyőrzőbe?](BEHELYETTESITES.md) · [A ZH3 öt feladatának levezetése](ZH/zh3-levezetes.md) · [Minden előadás és gyakorlati csomag](TANANYAG.md)

A böngésző és a segédanyagok használatáról az aktuális [alkalmi szabályokat](SZABALYOK.md) olvasd el.

## Mit kér a feladat?

**Először a mondatot szeretnéd megérteni?** [Keresés a feladat szavai alapján](FELISMERES.md#keresés-a-feladat-szavai-alapján). Válassz egy mondatot, olvasd el a hozzá tartozó kódrészletet, és számold ki a példa várt eredményét.

- **[Séma és belépés](SEMA/README.md)** · [Felhasználó létrehozása](SEMA/README.md#lepes-1) · [Táblatér és tárhely](SEMA/README.md#lepes-2) · [Belépési és objektumjog](SEMA/README.md#lepes-3) · [Kapcsolatváltás és próba](SEMA/README.md#lepes-4) · [Ismételhető előkészítés](SEMA/README.md#lepes-5)
- **[Táblák és megszorítások](TABLA/README.md)** · [Oszlopdefiníció](TABLA/README.md#lepes-1) · [Kulcs vagy ellenőrzés](TABLA/README.md#lepes-2) · [Kötelező érték](TABLA/README.md#lepes-3)
- **[Beszúrás, másolat és módosítás](ADAT/README.md)** · [Egyszerre több sor](ADAT/README.md#lepes-1) · [Üres másolat és egyeztetés](ADAT/README.md#lepes-2) · [Csak hiányzó kulcs](ADAT/README.md#lepes-3) · [Dátum alapján szétválogatás](ADAT/README.md#lepes-4) · [Célzott módosítás](ADAT/README.md#lepes-5)
- **[Kapcsolás, összesítés és rangsor](LEKERDEZES/README.md)** · [Kapcsolás](LEKERDEZES/README.md#lepes-1) · [Csoport és lista](LEKERDEZES/README.md#lepes-2) · [Sorszám sorvesztés nélkül](LEKERDEZES/README.md#lepes-3) · [Rendezett első sor](LEKERDEZES/README.md#lepes-4) · [Nézet](LEKERDEZES/README.md#lepes-5)
- **[Függvény, eljárás, kurzor és csomag](PROGRAM/README.md)** · [Egy sor és kivételek](PROGRAM/README.md#lepes-1) · [Háromféle kimenet](PROGRAM/README.md#lepes-2) · [Kurzoros bejárás](PROGRAM/README.md#lepes-3) · [Csomag és inicializálás](PROGRAM/README.md#lepes-4)
- **[Objektum és gyűjtemény](TIPUS/README.md)** · [Konstruktor](TIPUS/README.md#lepes-1) · [Objektumok listája](TIPUS/README.md#lepes-2) · [Kulcs szerinti tömb](TIPUS/README.md#lepes-3)
- **[Trigger, zárolás, dinamikus SQL és job](HALADO/README.md)** · [Szekvencia és trigger](HALADO/README.md#lepes-1) · [Zárolás és hiba](HALADO/README.md#lepes-2) · [Bind és több eredménysor](HALADO/README.md#lepes-3) · [Ütemező](HALADO/README.md#lepes-4)

**Összetett feladatnál** olvasd el először, milyen végeredményt kér. Például egy név szerinti összesítő nézethez keresd meg a [kapcsolást](LEKERDEZES/README.md#lepes-1), futtasd le önállóan, add hozzá a [csoportosítást](LEKERDEZES/README.md#lepes-2), és a kipróbált lekérdezést foglald [nézetbe](LEKERDEZES/README.md#lepes-5). Ha ütemezett adatmódosítást kér, előbb válaszd ki az érintett sorokat, teszteld a [módosítást](ADAT/README.md#lepes-5), majd próbáld ki az [ütemezőt](HALADO/README.md#lepes-4).

**Korábbi ZH-t gyakorolsz?** [Válassz feladatsort és feladatszámot](ZH/README.md).


## Innen indulj

1. [Első futtatás PL/SQL Developerben](KORNYEZET.md) — kapcsolat, séma, SQL Window, Command Window, fordítás és teszt.
2. [Feladatmondatok felismerése](FELISMERES.md) — a feladat igéjétől és elvárt eredményétől a megfelelő eszközig.
3. [SQL és adatbázis-objektumok](SQL.md) — táblák, lekérdezések, adatváltoztatás, nézetek.
4. [PL/SQL programok](PLSQL.md) — blokkok, paraméterek, kivételek, kurzorok, típusok és csomagok.
5. [Triggerek, zárolás, dinamikus SQL, jobok](HALADO.md) — a ZH3 próba fő mintái és további féléves témák.
6. [Gyakorlás és időbeosztás](GYAKORLAS.md) — önálló feladatok és minden elérhető régi ZH gyakorlási útvonala.

[Összpót és szabályok](SZABALYOK.md) · [Forráslefedettség és ellenőrzés](AUDIT.md)

### Mit kezdj a helyőrzőkkel?

A `<tabla>`, `<oszlop>`, `<feltetel>` az adott feladat adataival helyettesítendő. A csúcsos zárójelek jelölések. Az objektum nevét a feladatból vagy az adatszótárból vedd. Ha értéket adsz meg, használj a típusnak megfelelő literált, például `42`, `'minta'` vagy `DATE '2026-12-01'`. A `:p` dinamikus SQL-ben bind helye, az értéke a `USING` után érkezik.

Minden feladat előtt írd le magadnak, mi az eredmény: tábla, lekérdezés, függvényérték, kimeneti paraméter, konzolos sor vagy módosított adat. Utána próbálj ki legalább egy normál és egy határesetet.

## Hogyan válassz aloldalt?

Először a kért kimenet alapján válassz témát. Ha egy szó vagy paraméter jelentése hiányzik, kezdd a behelyettesítési példával. Összetett kérésnél egy kisebb művelet eredményét ellenőrizd, mielőtt hozzáadod a következőt.

**Két belépési pont**

- [Mi kerülhet a helyőrzőbe?](BEHELYETTESITES.md)
- [Tananyagmutató](TANANYAG.md)
