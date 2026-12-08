# Forráslefedettség és ellenőrzés

[Tételes előadás- és gyakorlati fájlmutató](../TANANYAG/forrasmutato.md)

[Vissza](../README.md) · [Szabályok](szabalyok.md) · [Gyakorlás](../GYAKORLAS/README.md)

## Leltár

- A Moodle-export 15 belső ZIP-et tartalmaz. Ezekből 12 órai gyakorlati csomag, három próba-ZH export. A két ZH3-próba négy kibontott fájlja páronként azonos SHA-256 lenyomatú.
- Kicsomagolás után 24 PDF, 90 SQL vagy PL/SQL szkript és kliensfájl, négy sémaábra és egy félév végi szöveges tájékoztató szerepelt. A 24 PDF között 14 előadás, egy tárgykövetelmény, egy ZH-szabályzat és nyolc feladatlap van. A feladatlapokból hét különböző. Az init és tesztállományokhoz tartozó objektum- és futtatási sorrendet a gyakorlási útvonal követi.
- A hivatalos tárgykövetelmény képként tárolt oldalait megjelenítve ellenőriztem. A kurzus saját ZH-szabályzata és félév végi tájékoztatója, valamint az oktatói levelezés adta a szabályok és az időpontok ellenőrzési alapját. Ezek teljes tartalma és a Moodle fájljai a saját kurzuskörnyezetben érhetők el.
- A korábbi repóban szereplő ZH1 mintákat összevetettem az eredeti ZH1 és mindkét pótlás feladatlapjával. A korábbi struktúra és Git-történet visszakereshető az archivált ágon.

## Előadások, gyakorlatok és ZH-típusok

- **00–04. előadás.** Környezet, relációs modell, séma, SQL, DDL, DML, jogok, tábla, nézet, index, partíció. Az első gyakorlatoktól a nézetes gyakorlatig, valamint a ZH1 három változatához. [Környezet](../TEMAK/SEMA/kliens.md) · [SQL](../TEMAK/FOGALMAK/sql.md)
- **05–07. előadás.** Programok, paraméterek, output, csomag, elágazás, ciklus, kurzor, objektum, gyűjtemény, LOB. A függvényes, eljárásos, kurzoros és típusos gyakorlatokhoz, valamint a ZH2 három változatához. [PL/SQL](../TEMAK/PROGRAM/plsql.md)
- **08–10. előadás.** Zárolás, deadlock, tranzakció, szekvencia, trigger, kivételek, napló, job. A zárolásos, triggeres és jobos gyakorlatokhoz, valamint a ZH3-próbához. [Haladó](../TEMAK/HALADO/attekintes.md)
- **11–13. előadás.** Speciális nézetek, ideiglenes és külső táblák, dinamikus SQL, XML és NoSQL. A dinamikus SQL a ZH3-próbában is szerepel. A függőségek, referencia és értékátadás, kollekció és XML/CLOB a decemberi kiegészítő gyakorlatokban is felbukkannak. [PL/SQL](../TEMAK/PROGRAM/plsql.md) · [Haladó](../TEMAK/HALADO/attekintes.md)

## Ellenőrzési határ

A korábbi kiadás ellenőrzése 1811 belső linkre és horgonypontjaikra, a Markdown kódblokkok lezárására és a közzétett fájlok személyes adataira is kiterjedt. A hét feladatlaphoz 39 sorszámozott rávezetés készült. A kiemelt kódrészletek szintaktikai minták, az adott feladat adatait és döntéseit a hallgató adja meg. Hét korábbi SQLite-ellenőrzés lefedte az SQL közös részéből a pár nélküli sorokat, csoportszűrést, analitikus számítást, első hely kiválasztását és a módosítás visszavonását. Az Oracle-specifikus szintaxist az Oracle 11g Release 2 referenciával vetettem össze. A csúcsos zárójeles helyőrzőkkel jelölt vázak behelyettesítést igényelnek. Oracle 11g futtatás és a tantárgyi PL/SQL Developer GUI teljes próbája ebben a környezetben nem állt rendelkezésre. A teljes anyagban a futási eredmények, előfeltételek és határesetek ezért helyi gyakorlósémában ellenőrizendők. A korábbi kiadás ellenőrzésekor az összpót lapja még nem állt rendelkezésre.

[Oracle SQL referencia](https://docs.oracle.com/cd/E11882_01/server.112/e41084/toc.htm) · [Oracle PL/SQL referencia](https://docs.oracle.com/cd/E11882_01/appdev.112/e25519/toc.htm)

A mappás kiadás ellenőrzése során minden Markdown-oldal elérhető volt a kezdőlapról. Az előfordulási sorrend a hét különböző korábbi lapon alapul. A kiegészítő változatok külön tanulási példák.

## Alkalmazás gyakorlás közben

Előfordulás ellenőrzésekor előbb azonosítsd az eredeti feladatsort és feladatszámot. Utána különítsd el az eredeti követelményt a hozzá adott gyakorlóváltozattól. A szintaxis statikus ellenőrzését és a valódi Oracle-futtatást külön eredményként kezeld.

## Két további feladatlap

Az öt és a nyolc feladategység témáit, két adatbetöltő fájlt, az inicializálót és a kapcsolati ábrát az [önálló példatár](../GYAKORLAS/kozos-pelda.md) összeállításához vetettük össze. A két anyag közös témája a generált kulcs, a zárolt módosítás és az opcionális keresés. A különbségekhez külön példa tartozik, többek között auditmezőkhöz, tartós hibanaplóhoz, ütemezéshez, analitikus nézethez, archívumhoz és kurzoros listához. Oracle 11g fordítás és futtatás a példatárhoz sem volt elérhető.

## Végigjárható kiadás

A kliens megnyitásától a gyakorlási tervig a Következő hivatkozás 16 állomáson vezet végig. Mind a 325 Markdown-lap elérhető a kezdőlapról, és 3247 belső hivatkozás célját és horgonypontját ellenőriztük. A példatár és az előadás- és gyakorlatlapok SQL-blokkjain a lezárójeleket statikusan vizsgáltuk. A mentési pontos SQL-próba SQLite-ban 6, majd 4 értéket adott. Oracle 11g fordítási és futtatási teszt nem állt rendelkezésre.

---

[← Adatbázisok 2 · Oracle 11g](../README.md) · [Következő → Tananyagmutató](../TANANYAG/forrasmutato.md) · [Elakadtam](../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../GYAKORLAS/kozos-pelda.md)

## Mappák átrendezése és START

Az ismert nyolc- és ötrészes feladatlaphoz külön bejárás készült, a régebbi hét feladatsor számozott lapjai továbbra is elérhetők. A mappák átrendezése után a főoldalról mind a 334 Markdown-lap elérhető. A 3691 belső hivatkozás fájlcélját és fejezetcélját ellenőriztük. Az átszervezés a navigációt érinti; az Oracle-futtatásról a korábbi ellenőrzés ad tájékoztatást.
