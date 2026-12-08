# „Minden szülő, akkor is, ha nulla”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Válassz két mintaszülőt. A-hoz két gyermek tartozik, B-hez egy sem. Először nézd meg a kapcsolás eredményét összesítés nélkül. A kétszer jelenik meg, B egyszer, üres gyermekmezőkkel.

```sql
COUNT(g.<kulcs>)
```

**A kódrészlet olvasása.** A GROUP BY után A száma 2, B száma 0. A COUNT(*) B mellett 1-et adna, mert maga a kapcsolt eredménysor létezik. A jobb oldali oszlopra tett WHERE feltétel B-t ki is szűrheti.

**Próbáld ki.** Ha csak a jóváhagyott gyermekeket számolod, teszteld azt a szülőt is, amelyiknek van gyermeke, de egyik sem jóváhagyott.
