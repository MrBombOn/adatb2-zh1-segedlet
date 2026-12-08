# „Legalább”, „kevesebb mint”, „csak azok a csoportok”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

A sor tulajdonságát a csoportképzés előtt, az elkészült csoport méretét utána lehet szűrni. A névben szereplő betű sorjellemző. A kapcsolódó sorok darabszáma csoportjellemző.

```sql
HAVING COUNT(<kulcs>) < <hatar>
```

**A kódrészlet olvasása.** Ha a határ 3, a 2 bekerül, a 3 kiesik. Legalább 3 esetén a 3 is bekerül. Ha a 0 is értelmes csoport, a kapcsolás módját még a HAVING megírása előtt döntsd el.

**Próbáld ki.** Próbálj 0, 2 és 3 találatot. Ha a nulla eltűnik, először a JOIN-t vizsgáld meg.
