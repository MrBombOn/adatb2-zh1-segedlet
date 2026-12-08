# 1. Egyszerre több sor

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/hozzaadas.md)

```sql
INTO <tabla> (<oszlopok>) VALUES (<ertekek>)
```

Az INSERT ALL után minden új sorhoz egy INTO ág kerül. A végén SELECT 1 FROM dual szolgáltat egyetlen forrássort. Az n-edik érték az n-edik megadott oszlopba jut. Szöveg egyszeres idézőjelben, szám idézőjel nélkül áll.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Több rekord egy utasításban.”

1. Rajzolj egy sort minden tervezett INTO ághoz. Balra írd az oszloplistát, jobbra az értékeket ugyanabban a sorrendben.
2. A referált kulcsok már létezzenek, vagy az egyetlen utasítás után álljon elő konzisztens kapcsolatrendszer.
3. Próbáld két új sorral. Ha a forráslekérdezés két sort ad, minden feltétel nélküli ág mindkét forrássorra lefut.

**Hasonló művelet korábbi lapon:** [ZH1 / 4. Öt-öt kapcsolódó sor](../../../GYAKORLAS/ZH/zh1/04-4-ot-ot-kapcsolodo-sor.md) · [ZH1-POT / 3. Egy utasítás két célra](../../../GYAKORLAS/ZH/zh1-pot/04-3-egy-utasitas-ket-celra.md).

---

[← Beszúrás, másolat és módosítás](README.md) · [Következő → 2. Üres másolat és egyeztetés](02-2-ures-masolat-es-egyeztetes.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/hozzaadas.md)
