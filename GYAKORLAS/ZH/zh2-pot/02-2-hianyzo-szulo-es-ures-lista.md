# 2. Hiányzó szülő és üres lista

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Elsőként vizsgáld a szülő létezését. Egy érvényes szülőhöz tartozhat nulla esemény. Hiányzó szülőnél a feladat jelzőelemet kér, amit a rövid konstruktorból képezhetsz.

**Szintaktikai kapaszkodó**

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
CREATE TYPE <lista> AS TABLE OF <elemtipus>;
/
```

A lista önálló SQL-típus. A SELECT-listában egyetlen megfelelő típusú objektumot képezz minden sorból. BULK COLLECT INTO <lista_valtozo> az összes példányt betölti. Üres gyűjtemény, NULL objektum és egyetlen jelzőelem három különböző eredmény.

**Önellenőrzés.** Három próba kell: ismeretlen kulcs, ismert kulcs esemény nélkül, ismert kulcs több eseménnyel. Vizsgáld a lista hosszát és tartalmát is.

[Részletesen: Objektumok listája](../../../TEMAK/TIPUS/README.md#lepes-2) · [Értelmezési példa: „Listát adjon vissza” és „pontosan egy jelzőelem”](../../../TEMAK/TIPUS/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy vagy több rekordot objektumlistában adj vissza.”

1. Határozd meg egyetlen elem típusát. Egy forrássor kerüljön egy megfelelő típusú listaelembe.
2. Üres eredményre külön írd fel, inicializált üres listát, NULL-t vagy jelzőelemet kérnek-e. A lista darabszáma ezt megkülönbözteti.
3. Próbálj két különböző mezőértékű rekordot. Ellenőrizd a lista hosszát, majd mindkét elem mezőit is.

**Hasonló művelet korábbi lapon:** [ZH2 / 2. Dolgozóhoz tartozó objektumlista](../zh2/02-2-dolgozohoz-tartozo-objektumlista.md).

---

[← 1. Kétparaméteres konstruktor](01-1-ketparameteres-konstruktor.md) · [Következő → 3. Asszociatív tömb és OUT szöveg](03-3-asszociativ-tomb-es-out-szoveg.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
