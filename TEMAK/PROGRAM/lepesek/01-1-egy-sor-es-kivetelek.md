# 1. Egy sor és kivételek

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/kurzor.md)

```sql
SELECT <oszlop> INTO <valtozo> FROM <tabla> WHERE <feltetel>;
```

A változót előzetesen deklaráld. Egy találatnál megkapja az értéket. Nulla találat NO_DATA_FOUND, több találat TOO_MANY_ROWS. A csoportosítás nélküli COUNT(*) üres halmazon is egy sort ad.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy azonosítóhoz egy adatot kérj le.”

1. Döntsd el, hogy a szűrő valóban egyedi-e. Az eredmény oszlopaihoz azonos sorrendű, típushelyes célváltozókat készíts.
2. Rajzold fel az egy, nulla és több eredmény útját. A hiányzó sor más eset, mint az egyetlen sorban tárolt NULL.
3. Egy egyedi kulcs hiányával a hiányágat tesztelheted. Többsoros kivételhez csak olyan gyakorlólekérdezést válassz, mely tényleg több sort adhat.

**Hasonló művelet korábbi lapon:** [PROBA2 / 2. Egy objektumot visszaadó függvény](../../../GYAKORLAS/ZH/proba2/02-2-egy-objektumot-visszaado-fuggveny.md).

---

[← Függvény, eljárás, kurzor és csomag](README.md) · [Következő → 2. Háromféle kimenet](02-2-haromfele-kimenet.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kurzor.md)
