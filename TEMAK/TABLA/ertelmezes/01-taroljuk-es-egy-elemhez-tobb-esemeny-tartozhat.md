# „Tároljuk” és „egy elemhez több esemény tartozhat”

[Vissza a START döntési pontjához](../../../START/02-tabla.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

A mező helyét úgy döntsd el, hogy megkérdezed, változhat-e az értéke két esemény között. Egy műszer gyári száma a műszeré. A mérés dátuma minden méréskor más lehet, ezért az esemény sorához tartozik.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/kulcs.md)

```sql
FOREIGN KEY (<esemeny_szulo_id>) REFERENCES <torzs>(<id>)
```

**A kódrészlet olvasása.** A bal oldali oszlopból sok sor mutathat ugyanarra a jobb oldali kulcsra. A mérés táblájának saját elsődleges kulcsa külön azonosítja a méréseket.

**Próbáld ki.** Két mérést képzelj el ugyanazzal a műszerrel. Mindkét sor megférjen egymás mellett, és a műszer nevét csak egy helyen kelljen átírni.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik táblában tároljam ezt az adatot?”

1. Írj két külön eseményt ugyanahhoz az eszközhöz. Jelöld, mely tulajdonság marad közös és melyik változik eseményenként.
2. Rendelj oszloptípust a tárolt jelentéshez. A `0012` kód szövegként megtartja a vezető nullákat.
3. Rajzolj be egy második eseménysort. A két eseménynek külön azonosítója, de ugyanaz az eszközhivatkozása lehet.

**Hasonló művelet korábbi lapon:** [ZH1 / 2. Két összefüggő tábla](../../../GYAKORLAS/ZH/zh1/02-2-ket-osszefuggo-tabla.md) · [ZH1-POT / 1. Szülő és eseménytábla](../../../GYAKORLAS/ZH/zh1-pot/02-1-szulo-es-esemenytabla.md).

---

[← Táblatervezés · feladatmondatok példákkal](README.md) · [Következő → „Kötelező”, „egyedi”, „pozitív”](02-kotelezo-egyedi-pozitiv.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kulcs.md)
