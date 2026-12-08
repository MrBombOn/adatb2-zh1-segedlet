# 3. Sorszám sorvesztés nélkül

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/nezet.md)

```sql
ROW_NUMBER() OVER (PARTITION BY <csoport> ORDER BY <ertek> DESC, <kulcs>)
```

Azonos csoporton belül indul újra a számláló. Az egyedi második kulcs holtversenynél dönt. Összeghez SUM(<ertek>) OVER (PARTITION BY <csoport>) használható.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Minden tétel mellett legyen meg a saját csoporton belüli helye.”

1. Külön jelöld a partíciókulcsot és a sorrendet. A sorrendbe csak olyan másodlagos kulcsot tegyél, amely a kért holtversenyt megőrzi vagy a kért módon feloldja.
2. Két azonos pontszámnál dönts, hogy külön sorszámot vagy azonos helyezést kér a mondat.
3. Indíts egy második csoportot. Az első sorszám ott ismét 1 legyen, az eredeti tételek darabszáma maradjon változatlan.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 5. Csoportösszeg és sorszám minden sor mellett](../../../GYAKORLAS/ZH/zh1-pot/06-5-csoportosszeg-es-sorszam-minden-sor-mellett.md).

---

[← 2. Csoport és lista](02-2-csoport-es-lista.md) · [Következő → 4. Rendezett első sor](04-4-rendezett-elso-sor.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/nezet.md)
