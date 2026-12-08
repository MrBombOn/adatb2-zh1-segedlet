# 1. Kapcsolás

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
LEFT JOIN <gyerek> g ON g.<fk> = s.<pk>
```

Az s a FROM-ban felvett szülő. Ha nincs gyerek, a szülő megmarad, g oszlopai NULL-ok. Egy szülő három gyerekkel három kapcsolt sort ad.
