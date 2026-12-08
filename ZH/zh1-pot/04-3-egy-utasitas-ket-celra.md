# 3. Egy utasítás két célra

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A szülőhöz és az eseményhez külön INTO ág tartozik. Az aktuális nap éjféli értéke TRUNC(SYSDATE). A lejárathoz számolj jövőbeli napot.

**Szintaktikai kapaszkodó**

```sql
INTO <tabla> (<oszlopok>) VALUES (<ertekek>)
```

Az INSERT ALL után minden új sorhoz egy INTO ág kerül. A végén SELECT 1 FROM dual szolgáltat egyetlen forrássort. Az n-edik érték az n-edik megadott oszlopba jut. Szöveg egyszeres idézőjelben, szám idézőjel nélkül áll.

**Önellenőrzés.** Mindkét táblában legyen elég sor. Jelenítsd meg a dátumot időrésszel együtt, és ellenőrizd a lejárat sorrendjét.

[Részletesen: Egyszerre több sor](../../ADAT/README.md#lepes-1) · [Értelmezési példa: „Félévnél régebbi” és „a mai nap”](../../ADAT/PELDAK.md#pelda-2)
