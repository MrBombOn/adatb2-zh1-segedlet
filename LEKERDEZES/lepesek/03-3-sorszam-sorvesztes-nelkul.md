# 3. Sorszám sorvesztés nélkül

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
ROW_NUMBER() OVER (PARTITION BY <csoport> ORDER BY <ertek> DESC, <kulcs>)
```

Azonos csoporton belül indul újra a számláló. Az egyedi második kulcs holtversenynél dönt. Összeghez SUM(<ertek>) OVER (PARTITION BY <csoport>) használható.
