# 1. Egy sor és kivételek

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
SELECT <oszlop> INTO <valtozo> FROM <tabla> WHERE <feltetel>;
```

A változót előzetesen deklaráld. Egy találatnál megkapja az értéket. Nulla találat NO_DATA_FOUND, több találat TOO_MANY_ROWS. A csoportosítás nélküli COUNT(*) üres halmazon is egy sort ad.
