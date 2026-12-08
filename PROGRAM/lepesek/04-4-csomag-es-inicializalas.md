# 4. Csomag és inicializálás

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
CREATE OR REPLACE PACKAGE <nev> AS
-- külön fordítási egység kezdete:
CREATE OR REPLACE PACKAGE BODY <nev> AS
```

A fejlécben szerepelnek a nyilvános alprogramok aláírásai. A megvalósítás a törzsbe kerül, ugyanazokkal a paraméternevekkel és típusokkal. Privát változó a törzs deklarációjába, az első használatkor végzendő értékadás a törzs legvégén lévő BEGIN részbe kerül.
