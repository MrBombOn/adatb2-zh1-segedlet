# Törölt indexű gyűjtemény biztonságos bejárása

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

A lista elemszáma és a legnagyobb index eltérhet. Bejárás előtt ellenőrizd, hogy inicializált-e a gyűjtemény.

## Melyik szintaxist keresd?

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/objektum.md)

```sql
k := <lista>.NEXT(k);
```

Az első létező indexet FIRST adja. Az elem kiolvasása után NEXT-tel lépj tovább. A menet a NULL indexnél ér véget. Üres, de inicializált listánál a kezdő FIRST is NULL.

## Milyen eredményt vársz?

1, 2, 3, 4 indexből töröld a másodikat a gondolatkísérletben. COUNT = 3, LAST = 4. A várt sorrend 1, 3, 4. Az 1..COUNT ciklus hibás helyre lépne és a 4-et kihagyná.

[Alapfogalmak és helyőrzők](../README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy vagy több rekordot objektumlistában adj vissza.”

1. Határozd meg egyetlen elem típusát. Egy forrássor kerüljön egy megfelelő típusú listaelembe.
2. Üres eredményre külön írd fel, inicializált üres listát, NULL-t vagy jelzőelemet kérnek-e. A lista darabszáma ezt megkülönbözteti.
3. Próbálj két különböző mezőértékű rekordot. Ellenőrizd a lista hosszát, majd mindkét elem mezőit is.

**Hasonló művelet korábbi lapon:** [ZH2 / 2. Dolgozóhoz tartozó objektumlista](../../../GYAKORLAS/ZH/zh2/02-2-dolgozohoz-tartozo-objektumlista.md) · [ZH2-POT / 2. Hiányzó szülő és üres lista](../../../GYAKORLAS/ZH/zh2-pot/02-2-hianyzo-szulo-es-ures-lista.md).

---

[← TIPUS · további változatok](README.md) · [Következő → HALADO · további változatok](../../HALADO/valtozatok/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/objektum.md)
