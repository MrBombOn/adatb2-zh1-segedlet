# 7. Összesítő nézet

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A kimenet egy sora egy szülőt jelent. Külön kifejezés adja a darabszámot és külön a rendezett szöveglistát. Mondd ki, mely szülők jelenhetnek meg. A lekérdezést a nézetbe foglalás előtt futtasd le.

**Szintaktikai kapaszkodó**

```sql
COUNT(g.<pk>)
LISTAGG(<szoveg>, '<jel>') WITHIN GROUP (ORDER BY <rendezes>)
```

Ezek SELECT-listába illő külön kifejezések. A nem üres gyerekkulcsok számolása üres szülőnél 0. Az elválasztó lehet például '/' vagy '|'. A GROUP BY felsorolja az egy csoportot kijelölő oszlopokat. A HAVING az elkészült csoportokat szűri.

**Önellenőrzés.** Két kapcsolt név esetén két elemet és pontosan egy elválasztót várj. Egy pár nélküli szülőt is próbálj ki.

[Részletesen: Csoport és lista](../../LEKERDEZES/README.md#lepes-2) · [Értelmezési példa: „Legalább”, „kevesebb mint”, „csak azok a csoportok”](../../LEKERDEZES/PELDAK.md#pelda-3)
