# 2. Hiányzó szülő és üres lista

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Elsőként vizsgáld a szülő létezését. Egy érvényes szülőhöz tartozhat nulla esemény. Hiányzó szülőnél a feladat jelzőelemet kér, amit a rövid konstruktorból képezhetsz.

**Szintaktikai kapaszkodó**

```sql
CREATE TYPE <lista> AS TABLE OF <elemtipus>
```

A lista önálló SQL-típus. A SELECT-listában egyetlen megfelelő típusú objektumot képezz minden sorból. BULK COLLECT INTO <lista_valtozo> az összes példányt betölti. Üres gyűjtemény, NULL objektum és egyetlen jelzőelem három különböző eredmény.

**Önellenőrzés.** Három próba kell: ismeretlen kulcs, ismert kulcs esemény nélkül, ismert kulcs több eseménnyel. Vizsgáld a lista hosszát és tartalmát is.

[Részletesen: Objektumok listája](../../TIPUS/README.md#lepes-2) · [Értelmezési példa: „Listát adjon vissza” és „pontosan egy jelzőelem”](../../TIPUS/PELDAK.md#pelda-2)
