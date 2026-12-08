# „Kötelező”, „egyedi”, „pozitív”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Mindhárom feltételt külön próbáld ki. A kötelezőség a hiányt zárja ki. Az egyediség az ismétlődő megadott értéket tiltja. A pozitivitás az érték tartományát korlátozza.

```sql
CHECK (<meret> > 0)
```

**A kódrészlet olvasása.** Az 1 átmegy, a 0 és a −1 elbukik. A NULL esetén az összehasonlítás eredménye ismeretlen, amit a CHECK átenged. Ha értéket is kötelező megadni, NOT NULL-ra is szükség van.

**Próbáld ki.** Egy telefonszámnál a kezdő nulla és a pluszjel is jelentést hordozhat. Ilyen mezőhöz a szöveges típus megőrzi az eredeti alakot.
