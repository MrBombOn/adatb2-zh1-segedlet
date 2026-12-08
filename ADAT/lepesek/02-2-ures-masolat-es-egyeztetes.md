# 2. Üres másolat és egyeztetés

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
CREATE TABLE <cel> AS SELECT * FROM <forras> WHERE 1 = 0
```

A csillag minden oszlopot kiválaszt. A mindig hamis feltétel miatt a cél üres lesz. PK és FK külön figyelmet igényel. A másolat létrehozása egyszeri DDL.
