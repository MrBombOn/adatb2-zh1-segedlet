# 12. Natív dinamikus SQL és DBMS_SQL

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A fix eredményalak és változó érték gyakran kezelhető natív SQL-lel és binddal. Futás közben azonosítandó oszlopoknál a DBMS_SQL oszlopleírása és típushoz kötött kiolvasása kerül előtérbe. [Kapcsolódó magyarázat](../../../HALADO.md#dinamikus-sql)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az értéket futáskor add át.”

1. Készíts két rövid listát. Az elsőben a bindhelyekhez tartozó bemenetek, a másodikban a SELECT oszlopaihoz tartozó célváltozók legyenek.
2. Paraméterként add át az értékeket. Oszlop- vagy táblanevet az ellenőrzött szerkezetből válassz, mivel értékbind erre nem alkalmas.
3. Próbálj üres eredményt és aposztrófot tartalmazó keresett szöveget. A sikeres és hibás futások után vizsgáld a kurzor lezárását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 4. Dinamikus lekérdezés két bemenettel](../../../ZH/proba3/04-4-dinamikus-lekerdezes-ket-bemenettel.md).
