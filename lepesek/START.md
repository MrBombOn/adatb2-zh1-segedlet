# Közös léptető – egy útvonal minden feladathoz

[Vissza a főoldalra](../README.md) · [Fogalomtár](FOGALMAK.md) · [Elakadtam](ELAKADTAM.md)

## 1. Minden feladat előtt ugyanaz a döntési sor
1. Olvasd el a teljes kérdést. A [feladatszöveg-keresőben](../README.md) keresd a jellemző magyar igét és követelményt.
2. Döntsd el, mit kell létrehozni, milyen bemenetből milyen kimenetet várnak. Jelöld a kötelező neveket, adattípusokat, határértékeket, kért szövegeket és a tiltott megoldásokat.
3. Ellenőrizd a kapcsolatot és a már meglévő objektumokat. Ne futtass vakon törlést. A feladat szerinti séma legyen aktív.
4. Nyisd meg az adott témakör lépéseit. A **Hol**, kód, piros cserélendő értékek és **Ellenőrzés** mező alapján dolgozz.
5. Ha sikerült, kattints az **ÉRTEM, SIKERÜLT** linkre. Ha fogalom nem világos, kattints a kulcsszóra; ha a behelyettesítés nem világos, nyisd le a magyarázatot. Ha hiba vagy más eredmény van, kattints a **HIBÁT KAPTAM** linkre, javíts és térj vissza.
6. A teljes megoldás a kapcsolt fejezetben van; az összetett PL/SQL egységet egyben fordítsd, majd külön hívd meg.
7. Ellenőrizd a VALID státuszt, a tényleges adatot, a nulla/egy/több eredményt és a hibás bemenetet, ha releváns. Mentsd el saját SQL fájlodat.

## 2. Melyik sorrendet válasszam?
A közös előfeltétel a kapcsolat, majd az alaptáblák és adatok. Ha a feladat kész initet ad, ne építsd újra a táblákat feleslegesen. A nézet, függvény, tömb, package és dinamikus SQL lépések a követelmény szerint választhatók; nem mindet kell végigfuttatni.

| Sorrend | Mikor? | Ugrás |
|---|---|---|
| A | Kapcsolat és séma, ha szükséges | [01](01.md) |
| B | Táblák és megszorítások, ha nincsenek készen | [02](02.md) |
| C | Automatikus ID, adatok és módosítás | [03](03.md) |
| D | Lekérdezés, JOIN, nézet, csoportosítás | [04](04.md) |
| E | Eljárás, függvény, SELECT INTO | [05](05.md) |
| F | Kurzor, tömb és bejárás | [06](06.md) |
| G | Objektumtípus és lista | [07](07.md) |
| H | Csomag | [08](08.md) |
| I | Zárolás, naplózás | [09](09.md) |
| J | Dinamikus SQL | [10](10.md) |
| K | Scheduler, triggerek és egyéb objektumok | [11](11.md) |
| L | Ellenőrzés minden feladatnál | [12](12.md) |
| M | XML / MongoDB, ha előírt | [13](13.md) |
| Több követelmény | Összetett feladat bontása | [00](00.md) |

## 3. Milyen segítségre van szükséged?
- [Nem értem, milyen parancs kell](../README.md)
- [Nem értem, mit kell behelyettesíteni](BEHELYETTESITES.md)
- [Nem értem a parancs jelentését](FOGALMAK.md)
- [Hibaüzenetet kaptam / más eredmény jött](ELAKADTAM.md)
- [Már létezik az objektum vagy újra kell futtatni](../UJRAFUTTATAS.md)

## 4. Saját ellenőrzőpont
A GitHub Markdown statikus: a link nem futtat SQL-t, nem méri az eredményt, nem menti automatikusan a haladásodat. A lenyitható magyarázatok és ugrólinkek helyben működő dokumentációt adnak. A valódi Oracle-eredményt te ellenőrzöd; a következő linket csak utána használd. A szín mellett szöveges címke is mutatja, mit kell változtatni. A példák új, fiktív gyakorlóadatokon alapulnak, a teljes ismeretlen vizsgafeladatsorra nincs eredménygarancia.

## Tábla létezik vagy törölni kell
[ORA-00955 – Table created után](ELAKADTAM.md#ora-00955) · [Táblatörlési léptető: DROP, DELETE, TRUNCATE, CASCADE](TABLATORLES.md).
