# 4. Öt-öt kapcsolódó sor

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Először papíron jelöld ki az öt szülőkulcsot. A gyermekekbe ezekből válassz. Úgy tervezz adatot, hogy legyen ismétlődő hivatkozás és üresen maradó szülő is a későbbi teszthez.

**Szintaktikai kapaszkodó**

```sql
INTO <tabla> (<oszlopok>) VALUES (<ertekek>)
```

Az INSERT ALL után minden új sorhoz egy INTO ág kerül. A végén SELECT 1 FROM dual szolgáltat egyetlen forrássort. Az n-edik érték az n-edik megadott oszlopba jut. Szöveg egyszeres idézőjelben, szám idézőjel nélkül áll.

**Önellenőrzés.** Számold meg külön a két táblát. A gyerek hivatkozása egy létező szülő azonosítójával egyezzen.

[Részletesen: Egyszerre több sor](../../ADAT/README.md#lepes-1) · [Értelmezési példa: „Egyszerre több sort” és „ha már megvan”](../../ADAT/PELDAK.md#pelda-1)
