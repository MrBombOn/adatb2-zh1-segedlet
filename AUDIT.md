# Ellenőrzési állapot és korlátok
[Vissza](README.md)

- A fejezetek a feltöltött ZH1, ZH1 pót, ZH1 pótpót, ZH2 próba, ZH2, ZH2 pót, ZH3 próba és ingatlanos pót feladattípusait általánosítják. A forrásmegfeleltetés a [FORRAS-TERKEP.md](FORRAS-TERKEP.md) fájlban található.
- Nem töltöttünk fel eredeti feladatmegoldásokat, oktatói PDF-eket, privát leveleket vagy személyes adatokat. A példák mesterséges, kutatóállomásos adatmodellen készültek.
- Célverzió Oracle 11g R2; a példák statikus szintaxis- és logikai ellenőrzése nem helyettesíti a működő Oracle-példányon történő fordítást és futtatást. Külön ellenőrizendő az INSERT ALL két kapcsolódó táblára, az objektumlista dinamikus BULK COLLECT, a Scheduler jogok, a materializált nézet és a külön MongoDB-környezet. A futtatási teszteket a felhasználónak a saját gyakorlókörnyezetében kell elvégeznie.
- Egyes DDL-példák egyszer futtathatók. Más fejezet példáival keverve az adatok megváltozhatnak; a közös init utáni állapothoz kötött elvárt eredményeket külön, tiszta sémában ellenőrizd.
- Nem áll rendelkezésre hivatalos, tételes részpontozás vagy igazolt kettes ponthatár. Nincs 100%-os eredménygarancia.
- A hivatalos ZH-szabályzat tiltja a ZH alatti AI-használatot, a teljes kódblokkok egy az egyben bemásolását, a prompt jellegű keresést, a publikus repó ZH alatti módosítását. A dokumentum a saját, előzetes jegyzeteket engedélyezi, de az AI-val generált előzetes jegyzetek használatát nem tisztázza kifejezetten. A kézikönyv otthoni tanuláshoz készült; vizsgán használat előtt oktatói megerősítés szükséges.

## Lépésről lépésre kiegészítés
A 00–13. fejezetekhez külön számozott útmutató készült a `lepesek/` mappában. Ezek előzetes SELECT-eket, külön létrehozó egységeket, teszthívásokat, elvárt eredményeket és hiba esetén teendőket tartalmaznak. A teljes megoldások és variációk megmaradtak. A behelyettesítendő nevek és értékcsoportok külön diff-blokkban jelöltek, amelyet nem szabad futtatni. A piros megjelenítés a GitHub témájától és kódkiemelésétől függ; a szöveges címke szín nélkül is egyértelmű. A külön PL/SQL program egységeket (FUNCTION, PROCEDURE, TYPE BODY, PACKAGE BODY) egyben kell lefordítani; az összetett példák építőelemei külön tesztelhetők, de nem minden belső kódrész önálló utasítás. Oracle-példányon a lépéseket még nem futtattuk le. Az elvárt eredmények a tiszta kutatólabos init adataiból számolt ellenőrzési célok.

## Kétsebességes navigáció
136 számozott lépés: látható kód, behelyettesítési jelölés, várt eredmény; előző/következő ugrólink, lenyitható magyarázat, fogalomtár és hibakeresési út. A navigáció statikus Markdown, nincs SQL-futtatás vagy automatikus haladásmentés. Az elvárt eredmények továbbra is kézzel ellenőrizendők. A meglévő példák és magyarázatok megmaradtak, csak a megjelenítés és navigáció változott.
