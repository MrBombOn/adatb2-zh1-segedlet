# „Egyszerre több sort” és „ha már megvan”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Az első kitétel az SQL-utasítások számára, a második az újrafuttatás eredményére vonatkozik. Írj fel két kulcslistát, mielőtt utasítást választasz.

```sql
WHEN NOT MATCHED THEN INSERT (<celoszlopok>) VALUES (<forrasertekek>)
```

**A kódrészlet olvasása.** Ha a cél kulcsai 3 és 8, a forrásé 8 és 11, egy új sor várható. A második futáskor már nulla. Az egyezés alapja az üzletileg helyes kulcs. Két különböző tétel neve lehet azonos.

**Próbáld ki.** Az egyező kulcsú, de eltérő leírású régi sort is vizsgáld meg. Ha csak beszúrást kértek, a leírás őrizze meg a régi értékét.
