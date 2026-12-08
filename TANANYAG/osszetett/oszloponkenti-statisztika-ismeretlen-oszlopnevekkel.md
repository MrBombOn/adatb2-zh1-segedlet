# Oszloponkénti statisztika ismeretlen oszlopnevekkel

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)



A sor bejárásához és az oszlopnév bejárásához eltérő adatforrás kell. Itt először a USER_TAB_COLUMNS sorain haladsz végig. Egy ilyen sor megmondja, melyik adatmezőről kell statisztikát képezni. A következő lekérdezés már a tényleges adattáblát olvassa.

- A táblanév szűrőként az adatszótárban szöveges **érték**. Az elkészülő statisztikai lekérdezés FROM részében **azonosító**. Az utóbbi helyre egy értékbind nem használható.
- A COUNT, MIN, MAX három kimenet, ezért három megfelelő célváltozót tervezz ugyanabban a sorrendben. Szám és dátum összehasonlításánál az eredeti adattípus szerinti sorrend kell. Szöveggé alakítást a megjelenítéshez végezz meghatározott formátummal.
- Saját próbaadat: három sorban az értékek NULL, 7 és 12. A várt darab 2, minimum 7, maximum 12. Minden sor NULL esetén a darab 0, a szélsőértékek NULL-ok. Egy nem támogatott adattípus hibáját az érintett oszloppal együtt azonosítsd.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „A statisztika a tábla mezőivel változzon.”

1. Először az oszlopok listáját olvasd ki az adatszótárból.
2. Ezután egy kiválasztott oszlopon ellenőrizd külön a darabszámot és a két szélsőértéket.
3. Csupa NULL esetén a darab 0, a szélsőértékek NULL-ok. Egy nem támogatott típus hibáját az érintett oszloppal együtt azonosítsd.

---

[← Opcionális keresőfeltételek és objektumlista](opcionalis-keresofeltetelek-es-objektumlista.md) · [Következő → Gyűjtemény törléssel és XML/CLOB feldolgozással](gyujtemeny-torlessel-es-xml-clob-feldolgozassal.md) · [Elakadtam](../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../GYAKORLAS/kozos-pelda.md)
