# 2. Dolgozóhoz tartozó objektumlista

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A szűrés a dolgozóhoz tartozó részvételekre vonatkozik. A projekt nevét a kapcsolt táblából éred el. Minden részvételhez egy objektum kell a tényleges óradíjjal.

**Szintaktikai kapaszkodó**

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../../TEMAK/TIPUS/peldak/objektum.md)

```sql
CREATE TYPE <lista> AS TABLE OF <elemtipus>;
/
```

A lista önálló SQL-típus. A SELECT-listában egyetlen megfelelő típusú objektumot képezz minden sorból. BULK COLLECT INTO <lista_valtozo> az összes példányt betölti. Üres gyűjtemény, NULL objektum és egyetlen jelzőelem három különböző eredmény.

**Önellenőrzés.** Ugyanahhoz a projekthez tartozó két külön részvételből két listaelem legyen. A díjak különbözhetnek.

[Részletesen: Objektumok listája](../../../TEMAK/TIPUS/README.md#lepes-2) · [Értelmezési példa: „Listát adjon vissza” és „pontosan egy jelzőelem”](../../../TEMAK/TIPUS/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy vagy több rekordot objektumlistában adj vissza.”

1. Határozd meg egyetlen elem típusát. Egy forrássor kerüljön egy megfelelő típusú listaelembe.
2. Üres eredményre külön írd fel, inicializált üres listát, NULL-t vagy jelzőelemet kérnek-e. A lista darabszáma ezt megkülönbözteti.
3. Próbálj két különböző mezőértékű rekordot. Ellenőrizd a lista hosszát, majd mindkét elem mezőit is.

**Hasonló művelet korábbi lapon:** [ZH2-POT / 2. Hiányzó szülő és üres lista](../zh2-pot/02-2-hianyzo-szulo-es-ures-lista.md).

---

[← 1. Objektum, rövid konstruktor és listatípus](01-1-objektum-rovid-konstruktor-es-listatipus.md) · [Következő → 3. Projektfejléc és kurzoros névsor](03-3-projektfejlec-es-kurzoros-nevsor.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/TIPUS/peldak/objektum.md)
