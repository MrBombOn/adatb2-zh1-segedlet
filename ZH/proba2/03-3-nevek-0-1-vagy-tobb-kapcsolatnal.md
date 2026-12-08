# 3. Nevek 0, 1 vagy több kapcsolatnál

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Az azonosító alapján ugyanazt a halmazt használd a számoláshoz és a nevek előállításához. Írd fel külön a három ág kívánt eredménytípusát. A több név rendezése a listán belül történik.

**Szintaktikai kapaszkodó**

```sql
COUNT(g.<pk>)
LISTAGG(<szoveg>, '<jel>') WITHIN GROUP (ORDER BY <rendezes>)
```

Ezek SELECT-listába illő külön kifejezések. A nem üres gyerekkulcsok számolása üres szülőnél 0. Az elválasztó lehet például '/' vagy '|'. A GROUP BY felsorolja az egy csoportot kijelölő oszlopokat. A HAVING az elkészült csoportokat szűri.

**Önellenőrzés.** Az egyetlen név után ne legyen elválasztó. Több névnél a rendezést eltérő beszúrási sorrenddel próbáld.

[Részletesen: Csoport és lista](../../LEKERDEZES/README.md#lepes-2) · [Értelmezési példa: „Csoportonként” és „minden sor mellett”](../../LEKERDEZES/PELDAK.md#pelda-2)
