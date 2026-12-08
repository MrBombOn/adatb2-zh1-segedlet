# 4. Öt-öt kapcsolódó sor

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Először papíron jelöld ki az öt szülőkulcsot. A gyermekekbe ezekből válassz. Úgy tervezz adatot, hogy legyen ismétlődő hivatkozás és üresen maradó szülő is a későbbi teszthez.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
INTO <tabla> (<oszlopok>) VALUES (<ertekek>)
```

Az INSERT ALL után minden új sorhoz egy INTO ág kerül. A végén SELECT 1 FROM dual szolgáltat egyetlen forrássort. Az n-edik érték az n-edik megadott oszlopba jut. Szöveg egyszeres idézőjelben, szám idézőjel nélkül áll.

**Önellenőrzés.** Számold meg külön a két táblát. A gyerek hivatkozása egy létező szülő azonosítójával egyezzen.

[Részletesen: Egyszerre több sor](../../../TEMAK/ADAT/README.md#lepes-1) · [Értelmezési példa: „Egyszerre több sort” és „ha már megvan”](../../../TEMAK/ADAT/PELDAK.md#pelda-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Több rekord egy utasításban.”

1. Rajzolj egy sort minden tervezett INTO ághoz. Balra írd az oszloplistát, jobbra az értékeket ugyanabban a sorrendben.
2. A referált kulcsok már létezzenek, vagy az egyetlen utasítás után álljon elő konzisztens kapcsolatrendszer.
3. Próbáld két új sorral. Ha a forráslekérdezés két sort ad, minden feltétel nélküli ág mindkét forrássorra lefut.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 3. Egy utasítás két célra](../zh1-pot/04-3-egy-utasitas-ket-celra.md).

---

[← 3. Névvel ellátott megszorítások](03-3-nevvel-ellatott-megszoritasok.md) · [Következő → 5. Üres másolat és ismételhető feltöltés](05-5-ures-masolat-es-ismetelheto-feltoltes.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
