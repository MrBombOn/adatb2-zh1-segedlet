# „Kötelező”, „egyedi”, „pozitív”

[Vissza a START döntési pontjához](../../../START/02-tabla.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Mindhárom feltételt külön próbáld ki. A kötelezőség a hiányt zárja ki. Az egyediség az ismétlődő megadott értéket tiltja. A pozitivitás az érték tartományát korlátozza.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/kulcs.md)

```sql
CHECK (<meret> > 0)
```

**A kódrészlet olvasása.** Az 1 átmegy, a 0 és a −1 elbukik. A NULL esetén az összehasonlítás eredménye ismeretlen, amit a CHECK átenged. Ha értéket is kötelező megadni, NOT NULL-ra is szükség van.

**Próbáld ki.** Egy telefonszámnál a kezdő nulla és a pluszjel is jelentést hordozhat. Ilyen mezőhöz a szöveges típus megőrzi az eredeti alakot.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Csak megengedett érték legyen, minden szabálynak legyen neve.”

1. Írj minden szabályhoz egy adatot, amely átlépné. A duplikált azonosító és a hiányzó szülő két külön próba.
2. A saját megszorításnevet a CONSTRAINT után írd, majd a kulcsot vagy a feltételt a szabály típusához illeszd.
3. Idegen kulcsnál előbb legyen hivatkozható szülőkulcs. Próbálj érvényes szülőt, majd ugyanabban a gyermekmezőben egy nem létező kulcsot.

**Hasonló művelet korábbi lapon:** [ZH1 / 3. Névvel ellátott megszorítások](../../../GYAKORLAS/ZH/zh1/03-3-nevvel-ellatott-megszoritasok.md) · [ZH1-POT / 2. Kulcs, egyediség és névhossz](../../../GYAKORLAS/ZH/zh1-pot/03-2-kulcs-egyediseg-es-nevhossz.md).

---

[← „Tároljuk” és „egy elemhez több esemény tartozhat”](01-taroljuk-es-egy-elemhez-tobb-esemeny-tartozhat.md) · [Következő → „Összesen hat számjegy, három tizedes”](03-osszesen-hat-szamjegy-harom-tizedes.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kulcs.md)
