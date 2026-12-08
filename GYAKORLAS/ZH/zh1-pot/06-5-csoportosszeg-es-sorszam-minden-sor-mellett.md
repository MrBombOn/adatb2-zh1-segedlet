# 5. Csoportösszeg és sorszám minden sor mellett

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Két analitikus kifejezést tervezz. Mindkettő ugyanazon kategóriánál indul újra. Csak a sorszám igényli az ár szerinti sorrendet.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/LEKERDEZES/peldak/nezet.md)

```sql
ROW_NUMBER() OVER (PARTITION BY <csoport> ORDER BY <ertek> DESC, <kulcs>)
```

Azonos csoporton belül indul újra a számláló. Az egyedi második kulcs holtversenynél dönt. Összeghez SUM(<ertek>) OVER (PARTITION BY <csoport>) használható.

**Önellenőrzés.** Ha az egyik csoportban 8 és 12 az ár, mindkét sor mellett 20 az összeg. A nagyobb ár sorszáma legyen 1.

[Részletesen: Sorszám sorvesztés nélkül](../../../TEMAK/LEKERDEZES/README.md#lepes-3) · [Értelmezési példa: „Csoportonként” és „minden sor mellett”](../../../TEMAK/LEKERDEZES/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Minden tétel mellett legyen meg a saját csoporton belüli helye.”

1. Külön jelöld a partíciókulcsot és a sorrendet. A sorrendbe csak olyan másodlagos kulcsot tegyél, amely a kért holtversenyt megőrzi vagy a kért módon feloldja.
2. Két azonos pontszámnál dönts, hogy külön sorszámot vagy azonos helyezést kér a mondat.
3. Indíts egy második csoportot. Az első sorszám ott ismét 1 legyen, az eredeti tételek darabszáma maradjon változatlan.

---

[← 4. Kapcsolattól függő áremelés](05-4-kapcsolattol-fuggo-aremeles.md) · [Következő → 6. Nulla darab, szövegszűrés és felső küszöb](07-6-nulla-darab-szovegszures-es-felso-kuszob.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/LEKERDEZES/peldak/nezet.md)
