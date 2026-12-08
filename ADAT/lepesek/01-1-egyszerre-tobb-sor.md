# 1. Egyszerre több sor

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
INTO <tabla> (<oszlopok>) VALUES (<ertekek>)
```

Az INSERT ALL után minden új sorhoz egy INTO ág kerül. A végén SELECT 1 FROM dual szolgáltat egyetlen forrássort. Az n-edik érték az n-edik megadott oszlopba jut. Szöveg egyszeres idézőjelben, szám idézőjel nélkül áll.
