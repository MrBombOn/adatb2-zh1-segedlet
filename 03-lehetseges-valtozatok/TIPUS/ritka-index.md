# Törölt indexű gyűjtemény biztonságos bejárása

[Kezdőlap](../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

A lista elemszáma és a legnagyobb index eltérhet. Bejárás előtt ellenőrizd, hogy inicializált-e a gyűjtemény.

## Melyik szintaxist keresd?

```sql
k := <lista>.NEXT(k);
```

Az első létező indexet FIRST adja. Az elem kiolvasása után NEXT-tel lépj tovább. A menet a NULL indexnél ér véget. Üres, de inicializált listánál a kezdő FIRST is NULL.

## Milyen eredményt vársz?

1, 2, 3, 4 indexből töröld a másodikat a gondolatkísérletben. COUNT = 3, LAST = 4. A várt sorrend 1, 3, 4. Az 1..COUNT ciklus hibás helyre lépne és a 4-et kihagyná.

[Alapfogalmak és helyőrzők](../../TIPUS/README.md)
