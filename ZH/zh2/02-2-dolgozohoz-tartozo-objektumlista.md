# 2. Dolgozóhoz tartozó objektumlista

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A szűrés a dolgozóhoz tartozó részvételekre vonatkozik. A projekt nevét a kapcsolt táblából éred el. Minden részvételhez egy objektum kell a tényleges óradíjjal.

**Szintaktikai kapaszkodó**

```sql
CREATE TYPE <lista> AS TABLE OF <elemtipus>
```

A lista önálló SQL-típus. A SELECT-listában egyetlen megfelelő típusú objektumot képezz minden sorból. BULK COLLECT INTO <lista_valtozo> az összes példányt betölti. Üres gyűjtemény, NULL objektum és egyetlen jelzőelem három különböző eredmény.

**Önellenőrzés.** Ugyanahhoz a projekthez tartozó két külön részvételből két listaelem legyen. A díjak különbözhetnek.

[Részletesen: Objektumok listája](../../TIPUS/README.md#lepes-2) · [Értelmezési példa: „Listát adjon vissza” és „pontosan egy jelzőelem”](../../TIPUS/PELDAK.md#pelda-2)
