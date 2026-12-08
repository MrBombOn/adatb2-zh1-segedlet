# Gyakorlás az összpótra

[Visszatérő feladatok](visszatero.md) · [Igazolt összetett változatok](igazolt-valtozatok.md) · [További határesetek](tovabbi-valtozatok.md) · [Feladatlapok feladatszám szerint](ZH/README.md)

[START · ismert feladatsorok és elágazások](../START/README.md) · [Témakereső](../TEMAK/README.md)

[Témamappák](../README.md) · [Feladatok sorszám szerint](ZH/README.md) · [Környezet](../TEMAK/SEMA/kliens.md) · [Feladatfelismerés](../START/feladatmondatok.md)

## Nulláról, saját adatokkal

Használj feláldozható gyakorlósémát. A következő feladatokat egy eszközkölcsönző témában oldd meg. Adj magadnak három különböző méretű adattípust és két összekapcsolt táblát. Írd fel előre, hány sor és milyen érték várt. Minden feladat után tedd félre az előző próbálkozást, és kezdd újra üres fájlban.

1. **SQL, 45–60 perc.** Legyen egy raktáreszköz kölcsönzés nélkül, egy egy kölcsönzéssel és egy több kölcsönzéssel. Próbálj hibás FK-t és negatív díjat. Készíts eszközönként darabszámot és kategóriánként díjösszeget. Ugyanezt számold ki úgy is, hogy az összeg minden eszköz sorában megjelenjen. Készíts üres célmásolatot, majd töltsd fel ugyanazzal a művelettel kétszer. Ellenőrizd, hogy másodszor nem nőtt a darabszám. [SQL](../TEMAK/FOGALMAK/sql.md)
2. **PL/SQL, 60–75 perc.** Adj vissza egy eszköz rövid leíró objektumát, majd listázd típussal az adott csoport eszközeit. Próbáld ki a saját és az alapértelmezett konstruktort. Készíts egy mintaeljárást, amely a neveket OUT paraméterbe fűzi, és egy másikat, amely kiírja az elemeket. Szervezd az egyiket csomagba privát alapértékkel. Futtasd 0, 1, több eredménnyel és hiányzó szülővel. Csak a tesztben használj nem egyedi feltételt a túl sok sor kivétel kipróbálásához. [PL/SQL](../TEMAK/PROGRAM/plsql.md)
3. **Haladó, 60–75 perc.** Külön adathalmazban az eszközökhöz hozz létre automatikus azonosítót előre választott kezdőértéktől. Hozz létre egy saját hibakódot negatív díjra. Két külön kapcsolatban próbáld ki a zárolást és a feloldást. Bindolt típusértékre dinamikusan listázz, majd tesztelj nulla találatot és szándékosan hibás oszlopnevet. Kapcsolt, lejárt kölcsönzésekből képezz státuszfrissítést. Az eljárásból kézzel indítható letiltott jobot hozz létre, és hasonlítsd össze a futás előtti és utáni sorokat. [Haladó](../TEMAK/HALADO/attekintes.md)

### Ellenőrzési napló

Minden próbánál írd fel: forrás feladata, felismerő szó, választott utasítás, várt eredmény, kapott eredmény, első hiba, javítás. Két jó különböző teszt után magyarázd el egy mondatban, miért helyes. Harmadik próbán cseréld a határértéket vagy a kapcsolás irányát.

## Korábbi ZH-k

A csomagban szereplő eredeti PDF-eket és kezdőfájlokat a saját Moodle-példányodból használd. A fókuszok a gyakorlási sorrendet adják. A percszámok az önálló edzéshez javasolt idők.

- **ZH1, 25 perc.** Séma és jog, két tábla névadott megszorításokkal, több sor, üres CTAS, ismételhető MERGE, dátumos szétválogatás, nézet és legutolsó szülő. Ellenőrizd a kapcsolat nélküli szülőt, a határnapot és a második MERGE futást. [SQL](../TEMAK/FOGALMAK/sql.md)
- **ZH1 pót, 20 perc.** Névvel ellátott megszorítások, szöveghossz, többtáblás beszúrás, napra vágott dátum, százalékos UPDATE, analitikus két érték és csoportos darabszám. A nem kapcsolt sorok maradjanak meg, az alsó és felső küszöböknél írd fel, mi tartozik bele. [SQL](../TEMAK/FOGALMAK/sql.md)
- **ZH1 pótpót, 25 perc.** Újrafuttatható séma-előkészítés, fix kód és tizedes pontosság, utólagos constraint, dinamikus dátum, rendezett összefűzés, összegküszöbös módosítás, feltételes pontozás és nulla darab. Külön próbáld az egyenlő határértéket és a szállítás nélküli szülőnek megfelelő esetet. [SQL](../TEMAK/FOGALMAK/sql.md)
- **Próba ZH2, 35–45 perc.** Inicializálás után objektum és nullaparaméteres konstruktor. Objektumot visszaadó függvény, 0/1/több ág, rendezett összefűzés, csomaginicializálás, számítás, korrekció, kurzoros kiírás. Ellenőrizd az inicializált példányt és a NULL objektumot külön. [PL/SQL](../TEMAK/PROGRAM/plsql.md)
- **ZH2, 40–45 perc.** Inicializálás és táblák áttekintése, objektum és rövidített konstruktor, SQL-nested table és listát visszaadó függvény, konzolos hibák és explicit kurzoros FOR, csomag három külön egységgel. Egyenként fordíts, majd új munkamenetben is próbáld a csomag alapértékét. [PL/SQL](../TEMAK/PROGRAM/plsql.md)
- **ZH2 pót, 40–45 perc.** Objektumlista, hiányzó szülőnél egy jelzőobjektum, szövegindexű asszociatív tömb, OUT érték, csomag privát változóval, kurzoros összegzés, CASE, összefűzés, frissítés. Teszteld a létező szülő üres listáját a hiányzótól külön, továbbá a kategóriák és módosítás határait. [PL/SQL](../TEMAK/PROGRAM/plsql.md)
- **Próba ZH3, 35–45 perc.** A két Moodle-változat kibontott tartalma azonos. Az init után az azonosító-generálás készüljön el az eredeti insert előtt. Ellenőrizd a kezdőértékeket, a saját hibacsomagot, az érvénytelen adatot és a két sessiont. A dinamikus lekérdezésnél próbáld a kötött paramétereket és a kurzorzárást. Végül ellenőrizd a kézi job indítását és az érintett sort. Második körben használj tiszta gyakorlósémát. [Haladó](../TEMAK/HALADO/attekintes.md)

A tényleges ZH3, a ZH3 pót és az összpót eredeti feladatsora a feldolgozott csomagban nem szerepel. A ZH3-próba és a hozzá tartozó gyakorlatok támpontot adnak a felkészüléshez.

## 90 perces vegyes próba

- **0–8. perc.** Feladatok átolvasása, séma, kapcsolatok, függőségek. Jelöld a gyorsan önállóan elvégezhető feladatokat.
- **8–32. perc.** SQL blokk korábbi ZH1-változatból. A módosítás előtt ellenőrző SELECT és a végén legalább egy határeset.
- **32–58. perc.** PL/SQL blokk egy ZH2-változatból. Fordíts külön, hívj normál és hiányzó bemenettel.
- **58–80. perc.** Haladó blokk a ZH3-próba alapján. Az adminisztrációt és az adatfeltöltés sorrendjét készítsd elő a vegyes próba összeállításakor, külön sémákkal, hogy a témák függetlenül fussanak.
- **80–90. perc.** Fordítási állapot, várt kimenet, fájlok és csomagolás. Az éles ZH-n az aktuális instrukció határozza meg a formát.

Az első 90 perces kör után helyezd sorrendbe a hibákat pontvesztés és ismétlődés szerint. A következő napon írd újra a két leggyengébb mintát fejből. Utolsó körben gyakorolj a pontosan engedélyezett forrásokkal és az adott alkalom hálózati feltételeihez igazítva.

## Alkalmazás gyakorlás közben

Első körben nyitott segédlettel írd le a feladat kimenetét és egy határesetet. Második körben azonos logikát próbálj eltérő számokkal vagy kapcsolatokkal. Harmadik körben önállóan oldd meg üres fájlból, majd a várt eredménnyel hasonlítsd össze.

---

**Ellenőrzés a továbblépés előtt.** Válassz feladatsort, és haladj a számozott feladatok sorrendjében.

[← 9 · Lejárt tételek állapotváltása és kézi teszt](../TEMAK/HALADO/peldak/idozites.md) · [Következő → Korábbi feladatsorok](ZH/README.md) · [Elakadtam](../TEMAK/HIBAKERESO/README.md)
