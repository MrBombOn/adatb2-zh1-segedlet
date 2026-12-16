# Lépésről lépésre – külön kódblokkok és ellenőrzőpontok

[Vissza a feladatszöveg-keresőbe](../README.md) · [Behelyettesítési útmutató](BEHELYETTESITES.md) · [Hibakeresés](../12-hibakereses.md)

**[Közös léptető – gyors vagy magyarázatos út](START.md)** · [Fogalomtár](FOGALMAK.md) · [Elakadtam](ELAKADTAM.md)

## Használat
1. Keresd ki a feladat jellemző magyar mondatrészét a főoldalon.
2. Nyisd meg az adott témakört, vagy az alábbi számozott lépéseket.
3. Minden számozott résznél nézd meg a **Hol** mezőt: PowerShell, SQL Window (egy SELECT) vagy Command Window → Editor. F8 a szokásos futtatás, Ctrl+S a mentés.
4. A piros diff-blokkban a cserélendő példabeli nevek és értékek vannak, alatta a jelentésük. A diff-blokk csak magyarázat, nem futtatandó SQL! A szín témától függhet; a „Mit kell behelyettesíteni” felirat akkor is egyértelmű. Az SQL-kód külön blokkban maradt.
5. Ellenőrizd a várt eredményt. Hiba esetén ne haladj tovább. A hosszú CREATE OR REPLACE egységet egyben kell fordítani, nem soronként.

## Közös adatbázis
A példák fiktív kutatóállomásos adatmodellen futnak. A 01. fejezet szerint hozd létre a KUTATOLAB sémát. A 02. fejezet táblalétrehozása és az [init.sql](../gyakorlas/init.sql) teljes DDL része egymás alternatívái: ne futtasd mindkettőt. Ha a 02. fejezetet már megcsináltad, csak az init adatfeltöltő INSERT részét és COMMIT-ját futtasd. Az elvárt értékek tiszta alapadatokból számoltak, nem igazolt Oracle-futtatások.

| Témakör | Külön lépések | Teljes szintaxis |
|---|---|---|
| Több követelmény egy feladatban | [00. lépések](00.md) | [00-kombinaciok.md](../00-kombinaciok.md) |
| Séma, belépés, újrafuttatás | [01. lépések](01.md) | [01-kornyezet.md](../01-kornyezet.md) |
| Táblák, adattípus, PK/FK/UNIQUE/CHECK | [02. lépések](02.md) | [02-tablak.md](../02-tablak.md) |
| Sequence, trigger, INSERT, UPDATE, CTAS, MERGE | [03. lépések](03.md) | [03-dml.md](../03-dml.md) |
| SELECT, JOIN, GROUP BY, HAVING, VIEW, analitika | [04. lépések](04.md) | [04-lekerdezes.md](../04-lekerdezes.md) |
| Eljárás, függvény, SELECT INTO, kivételek | [05. lépések](05.md) | [05-plsql.md](../05-plsql.md) |
| Kurzor, asszociatív tömb, CASE | [06. lépések](06.md) | [06-kurzor.md](../06-kurzor.md) |
| Objektumtípus, konstruktor, típuslista | [07. lépések](07.md) | [07-tipusok.md](../07-tipusok.md) |
| Package, globális változó | [08. lépések](08.md) | [08-package.md](../08-package.md) |
| Zárolás, tranzakció, hibanapló | [09. lépések](09.md) | [09-tranzakcio.md](../09-tranzakcio.md) |
| Dinamikus SQL, bindok, REF CURSOR | [10. lépések](10.md) | [10-dinamikus.md](../10-dinamikus.md) |
| Scheduler, trigger, index, ideiglenes tábla | [11. lépések](11.md) | [11-objektumok.md](../11-objektumok.md) |
| ORA/PLS, INVALID, ellenőrzés | [12. lépések](12.md) | [12-hibakereses.md](../12-hibakereses.md) |
| XML, MongoDB | [13. lépések](13.md) | [13-kiegeszito.md](../13-kiegeszito.md) |

**Szabályzat:** otthoni felkészülés; az AI-val készült anyag vizsgán való használatát előzetesen tisztázni kell az oktatóval. ZH közben nincs AI és nincs repómódosítás.
