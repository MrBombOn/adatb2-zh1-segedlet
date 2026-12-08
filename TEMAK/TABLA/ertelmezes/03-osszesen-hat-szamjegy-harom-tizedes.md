# „Összesen hat számjegy, három tizedes”

[Vissza a START döntési pontjához](../../../START/02-tabla.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

A teljes pontosságba a tizedesjegyek is beleszámítanak. A tizedesponttól balra így legfeljebb három számjegy fér.

**Oszlopdefinícióban használható adattípus.**

```sql
NUMBER(6,3)
```

**A kódrészlet olvasása.** A 123.456 elfér, az 1234.567 túl nagy. Egy további tizedesjegy esetén az Oracle kerekíthet. Ha kizárólag bizonyos kódok engedélyezettek, a mező hossza mellett értékkészletet is vizsgálj.

**Próbáld ki.** Egy karakter hosszúság és az A/B/C halmazba tartozás külön feltétel. A CHAR(1) önmagában más egykarakteres értéket is elfogad.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik táblában tároljam ezt az adatot?”

1. Írj két külön eseményt ugyanahhoz az eszközhöz. Jelöld, mely tulajdonság marad közös és melyik változik eseményenként.
2. Rendelj oszloptípust a tárolt jelentéshez. A `0012` kód szövegként megtartja a vezető nullákat.
3. Rajzolj be egy második eseménysort. A két eseménynek külön azonosítója, de ugyanaz az eszközhivatkozása lehet.

**Hasonló művelet korábbi lapon:** [ZH1 / 2. Két összefüggő tábla](../../../GYAKORLAS/ZH/zh1/02-2-ket-osszefuggo-tabla.md) · [ZH1-POT / 1. Szülő és eseménytábla](../../../GYAKORLAS/ZH/zh1-pot/02-1-szulo-es-esemenytabla.md).

---

[← „Kötelező”, „egyedi”, „pozitív”](02-kotelezo-egyedi-pozitiv.md) · [Következő → Táblatervezés · feladatmondatok példákkal](../PELDAK.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kulcs.md)
