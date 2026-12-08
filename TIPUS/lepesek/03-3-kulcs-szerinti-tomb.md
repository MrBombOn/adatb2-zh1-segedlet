# 3. Kulcs szerinti tömb

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
TYPE <nev> IS TABLE OF VARCHAR2(100) INDEX BY VARCHAR2(40);
```

A bal oldali típus a tárolt értéké, a jobb oldali a kulcsé. A tömböt tömb(kulcs) := érték alakban töltheted. FIRST adja az első kulcsot, NEXT(aktuális_kulcs) a következőt. A szöveges kulcsok közt ne számlálj egyesével.
