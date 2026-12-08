# „Csoportonként” és „minden sor mellett”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Egy csoportban a mért értékek 4, 6 és 10. Csoportonkénti összegnél egy eredménysor kell 20-szal. Minden mérés mellett szereplő csoportösszegnél három sor kell, mindegyiken 20-szal.

```sql
SUM(<ertek>) OVER (PARTITION BY <csoport>)
```

**A kódrészlet olvasása.** Az OVER megtartja a bemeneti sorokat. A PARTITION BY megadja, melyik sorokból képezzen közös összeget. Sorszámhoz a csoporton belüli rendezés iránya és holtversenye is számít.

**Próbáld ki.** Számold meg a kimeneti sorokat is. Az összeg mindkét változatban lehet helyes, miközben az eredmény szerkezete hibás.
