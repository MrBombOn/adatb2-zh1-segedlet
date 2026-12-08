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

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Legyen a csomagban egy közös alapérték.”

1. A fejléc alapján írj fel egy megengedett külső hívást. A csak belülről használt változót a törzsben deklaráld.
2. Az inicializálás kerüljön arra az útra, amely egyszer fut a csomag példányosításakor. Minden normál művelet saját alprogramba kerüljön.
3. Hívd meg kétszer ugyanabban a kapcsolatban, majd új kapcsolatban is. A munkamenetek csomagállapota elkülönül.

**Hasonló művelet korábbi lapon:** [PROBA2 / 4. Csomag és három művelet](../proba2/04-4-csomag-es-harom-muvelet.md) · [ZH2-POT / 4. Költség, kategória és módosítás](../zh2-pot/04-4-koltseg-kategoria-es-modositas.md).
