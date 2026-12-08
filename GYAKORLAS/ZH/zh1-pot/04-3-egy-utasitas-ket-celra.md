# 3. Egy utasítás két célra

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A szülőhöz és az eseményhez külön INTO ág tartozik. Az aktuális nap éjféli értéke TRUNC(SYSDATE). A lejárathoz számolj jövőbeli napot.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
INTO <tabla> (<oszlopok>) VALUES (<ertekek>)
```

Az INSERT ALL után minden új sorhoz egy INTO ág kerül. A végén SELECT 1 FROM dual szolgáltat egyetlen forrássort. Az n-edik érték az n-edik megadott oszlopba jut. Szöveg egyszeres idézőjelben, szám idézőjel nélkül áll.

**Önellenőrzés.** Mindkét táblában legyen elég sor. Jelenítsd meg a dátumot időrésszel együtt, és ellenőrizd a lejárat sorrendjét.

[Részletesen: Egyszerre több sor](../../../TEMAK/ADAT/README.md#lepes-1) · [Értelmezési példa: „Félévnél régebbi” és „a mai nap”](../../../TEMAK/ADAT/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Több rekord egy utasításban.”

1. Rajzolj egy sort minden tervezett INTO ághoz. Balra írd az oszloplistát, jobbra az értékeket ugyanabban a sorrendben.
2. A referált kulcsok már létezzenek, vagy az egyetlen utasítás után álljon elő konzisztens kapcsolatrendszer.
3. Próbáld két új sorral. Ha a forráslekérdezés két sort ad, minden feltétel nélküli ág mindkét forrássorra lefut.

**Hasonló művelet korábbi lapon:** [ZH1 / 4. Öt-öt kapcsolódó sor](../zh1/04-4-ot-ot-kapcsolodo-sor.md).

---

[← 2. Kulcs, egyediség és névhossz](03-2-kulcs-egyediseg-es-nevhossz.md) · [Következő → 4. Kapcsolattól függő áremelés](05-4-kapcsolattol-fuggo-aremeles.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
