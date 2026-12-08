# „Összesen hat számjegy, három tizedes”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

A teljes pontosságba a tizedesjegyek is beleszámítanak. A tizedesponttól balra így legfeljebb három számjegy fér.

```sql
NUMBER(6,3)
```

**A kódrészlet olvasása.** A 123.456 elfér, az 1234.567 túl nagy. Egy további tizedesjegy esetén az Oracle kerekíthet. Ha kizárólag bizonyos kódok engedélyezettek, a mező hossza mellett értékkészletet is vizsgálj.

**Próbáld ki.** Egy karakter hosszúság és az A/B/C halmazba tartozás külön feltétel. A CHAR(1) önmagában más egykarakteres értéket is elfogad.
