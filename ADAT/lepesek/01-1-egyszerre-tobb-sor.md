# 1. Egyszerre több sor

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
INTO <tabla> (<oszlopok>) VALUES (<ertekek>)
```

Az INSERT ALL után minden új sorhoz egy INTO ág kerül. A végén SELECT 1 FROM dual szolgáltat egyetlen forrássort. Az n-edik érték az n-edik megadott oszlopba jut. Szöveg egyszeres idézőjelben, szám idézőjel nélkül áll.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Több rekord egy utasításban.”

1. Rajzolj egy sort minden tervezett INTO ághoz. Balra írd az oszloplistát, jobbra az értékeket ugyanabban a sorrendben.
2. A referált kulcsok már létezzenek, vagy az egyetlen utasítás után álljon elő konzisztens kapcsolatrendszer.
3. Próbáld két új sorral. Ha a forráslekérdezés két sort ad, minden feltétel nélküli ág mindkét forrássorra lefut.

**Hasonló művelet korábbi lapon:** [ZH1 / 4. Öt-öt kapcsolódó sor](../../ZH/zh1/04-4-ot-ot-kapcsolodo-sor.md) · [ZH1-POT / 3. Egy utasítás két célra](../../ZH/zh1-pot/04-3-egy-utasitas-ket-celra.md).
