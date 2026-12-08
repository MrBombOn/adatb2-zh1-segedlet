# 4. Óradíjkezelő csomag

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Külön aláírás kell a díjlekéréshez, a feltételes díjkorrekcióhoz és a dolgozó projektjeinek kiírásához. Az alapdíjat a csomag indulásakor állítsd be. A kiírás ágát a részvételek darabszáma választja ki.

**Szintaktikai kapaszkodó**

```sql
CREATE OR REPLACE PACKAGE <nev> AS
-- külön fordítási egység kezdete:
CREATE OR REPLACE PACKAGE BODY <nev> AS
```

A fejlécben szerepelnek a nyilvános alprogramok aláírásai. A megvalósítás a törzsbe kerül, ugyanazokkal a paraméternevekkel és típusokkal. Privát változó a törzs deklarációjába, az első használatkor végzendő értékadás a törzs legvégén lévő BEGIN részbe kerül.

**Önellenőrzés.** Próbálj küszöb alatti és feletti díjat, illetve 0, 1 és több részvételt. Gondold végig, mikor ismétlődhet ugyanaz a projektnév.

[Részletesen: Csomag és inicializálás](../../PROGRAM/README.md#lepes-4) · [Értelmezési példa: „Privát”, „csomagszintű”, „inicializáláskor”](../../PROGRAM/PELDAK.md#pelda-4)
