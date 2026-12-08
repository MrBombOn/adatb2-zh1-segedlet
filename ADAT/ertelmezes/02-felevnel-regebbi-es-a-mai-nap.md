# „Félévnél régebbi” és „a mai nap”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Döntsd el, hogy időponttal vagy naptári nappal kell számolni. Naptári hónapok eltolásánál számolj hónapban. A határ pontos napjára a két szigorú egyenlőtlenség egyike sem igaz.

```sql
ADD_MONTHS(<viszonyitasi_nap>, -6)
```

**A kódrészlet olvasása.** Ha a viszonyítás december 8. éjfél, a határ június 8. éjfél. Június 7. korábbi, június 9. későbbi. Június 8. délben már eltér az éjféli időponttól. A TRUNC elhagyása tehát számíthat.

**Próbáld ki.** Az ELSE ág a NULL dátumokat is elkaphatja. Gondold végig, szerepelhet-e ilyen adat, és az eredeti feladat szerint hova tartozik.
