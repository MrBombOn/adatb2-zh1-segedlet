# 5. Csoportösszeg és sorszám minden sor mellett

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Két analitikus kifejezést tervezz. Mindkettő ugyanazon kategóriánál indul újra. Csak a sorszám igényli az ár szerinti sorrendet.

**Szintaktikai kapaszkodó**

```sql
ROW_NUMBER() OVER (PARTITION BY <csoport> ORDER BY <ertek> DESC, <kulcs>)
```

Azonos csoporton belül indul újra a számláló. Az egyedi második kulcs holtversenynél dönt. Összeghez SUM(<ertek>) OVER (PARTITION BY <csoport>) használható.

**Önellenőrzés.** Ha az egyik csoportban 8 és 12 az ár, mindkét sor mellett 20 az összeg. A nagyobb ár sorszáma legyen 1.

[Részletesen: Sorszám sorvesztés nélkül](../../LEKERDEZES/README.md#lepes-3) · [Értelmezési példa: „Csoportonként” és „minden sor mellett”](../../LEKERDEZES/PELDAK.md#pelda-2)
