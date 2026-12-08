# 2. Egy objektumot visszaadó függvény

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Egy azonosító egy találatát alakítsd objektummá. A hiányzó sorhoz a feladat külön példányt rendel, a túl sok sor ága más eredményt kíván.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/TIPUS/peldak/objektum.md)

```sql
SELECT <oszlop> INTO <valtozo> FROM <tabla> WHERE <feltetel>;
```

A változót előzetesen deklaráld. Egy találatnál megkapja az értéket. Nulla találat NO_DATA_FOUND, több találat TOO_MANY_ROWS. A csoportosítás nélküli COUNT(*) üres halmazon is egy sort ad.

**Önellenőrzés.** Meglévő és hiányzó kulccsal is hívd meg. Elsődleges kulcson a többtalálatos ág normál adatokkal nem idézhető elő.

[Részletesen: Egy sor és kivételek](../../../TEMAK/PROGRAM/README.md#lepes-1) · [Értelmezési példa: „Nincs találat” és „nincs kapcsolt sora”](../../../TEMAK/PROGRAM/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy azonosítóhoz egy adatot kérj le.”

1. Döntsd el, hogy a szűrő valóban egyedi-e. Az eredmény oszlopaihoz azonos sorrendű, típushelyes célváltozókat készíts.
2. Rajzold fel az egy, nulla és több eredmény útját. A hiányzó sor más eset, mint az egyetlen sorban tárolt NULL.
3. Egy egyedi kulcs hiányával a hiányágat tesztelheted. Többsoros kivételhez csak olyan gyakorlólekérdezést válassz, mely tényleg több sort adhat.

---

[← 1. Típus és paraméter nélküli konstruktor](01-1-tipus-es-parameter-nelkuli-konstruktor.md) · [Következő → 3. Nevek 0, 1 vagy több kapcsolatnál](03-3-nevek-0-1-vagy-tobb-kapcsolatnal.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/TIPUS/peldak/objektum.md)
