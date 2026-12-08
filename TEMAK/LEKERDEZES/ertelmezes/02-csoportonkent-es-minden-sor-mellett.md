# „Csoportonként” és „minden sor mellett”

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Egy csoportban a mért értékek 4, 6 és 10. Csoportonkénti összegnél egy eredménysor kell 20-szal. Minden mérés mellett szereplő csoportösszegnél három sor kell, mindegyiken 20-szal.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/nezet.md)

```sql
SUM(<ertek>) OVER (PARTITION BY <csoport>)
```

**A kódrészlet olvasása.** Az OVER megtartja a bemeneti sorokat. A PARTITION BY megadja, melyik sorokból képezzen közös összeget. Sorszámhoz a csoporton belüli rendezés iránya és holtversenye is számít.

**Próbáld ki.** Számold meg a kimeneti sorokat is. Az összeg mindkét változatban lehet helyes, miközben az eredmény szerkezete hibás.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Minden tétel mellett legyen meg a saját csoporton belüli helye.”

1. Külön jelöld a partíciókulcsot és a sorrendet. A sorrendbe csak olyan másodlagos kulcsot tegyél, amely a kért holtversenyt megőrzi vagy a kért módon feloldja.
2. Két azonos pontszámnál dönts, hogy külön sorszámot vagy azonos helyezést kér a mondat.
3. Indíts egy második csoportot. Az első sorszám ott ismét 1 legyen, az eredeti tételek darabszáma maradjon változatlan.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 5. Csoportösszeg és sorszám minden sor mellett](../../../GYAKORLAS/ZH/zh1-pot/06-5-csoportosszeg-es-sorszam-minden-sor-mellett.md).

---

[← „Minden szülő, akkor is, ha nulla”](01-minden-szulo-akkor-is-ha-nulla.md) · [Következő → „Legalább”, „kevesebb mint”, „csak azok a csoportok”](03-legalabb-kevesebb-mint-csak-azok-a-csoportok.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/nezet.md)
