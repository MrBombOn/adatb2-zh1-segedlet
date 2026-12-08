# „Tároljuk” és „egy elemhez több esemény tartozhat”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

A mező helyét úgy döntsd el, hogy megkérdezed, változhat-e az értéke két esemény között. Egy műszer gyári száma a műszeré. A mérés dátuma minden méréskor más lehet, ezért az esemény sorához tartozik.

```sql
FOREIGN KEY (<esemeny_szulo_id>) REFERENCES <torzs>(<id>)
```

**A kódrészlet olvasása.** A bal oldali oszlopból sok sor mutathat ugyanarra a jobb oldali kulcsra. A mérés táblájának saját elsődleges kulcsa külön azonosítja a méréseket.

**Próbáld ki.** Két mérést képzelj el ugyanazzal a műszerrel. Mindkét sor megférjen egymás mellett, és a műszer nevét csak egy helyen kelljen átírni.
