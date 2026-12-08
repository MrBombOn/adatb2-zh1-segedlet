# 4. Rendezett lista, kétféle bekerülési ok

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Kódonként egy sor kell. A neveket a listán belül rendezd. A csoport darabszámához kötött és a kódhoz kötött feltétel között a szöveg szerinti VAGY kapcsolatot vizsgáld.

**Szintaktikai kapaszkodó**

```sql
COUNT(g.<pk>)
LISTAGG(<szoveg>, '<jel>') WITHIN GROUP (ORDER BY <rendezes>)
```

Ezek SELECT-listába illő külön kifejezések. A nem üres gyerekkulcsok számolása üres szülőnél 0. Az elválasztó lehet például '/' vagy '|'. A GROUP BY felsorolja az egy csoportot kijelölő oszlopokat. A HAVING az elkészült csoportokat szűri.

**Önellenőrzés.** Próbálj különleges kódot egyetlen taggal és más kódot kettővel. Mindkét bekerülési ok működjön.

[Részletesen: Csoport és lista](../../LEKERDEZES/README.md#lepes-2) · [Értelmezési példa: „Legalább”, „kevesebb mint”, „csak azok a csoportok”](../../LEKERDEZES/PELDAK.md#pelda-3)
