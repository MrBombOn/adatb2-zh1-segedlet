# „Növeld valamennyivel” és „legyen az új érték”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Az egyik megfogalmazás a régi értékhez ad, a másik egy kiszámított értékkel felülír. A módosítás előtt egy SELECT eredményében tedd egymás mellé a régi és a tervezett új értéket.

```sql
<regi_ertek> * (1 + <szazalek> / 100)
```

**A kódrészlet olvasása.** Ha a régi érték 200 és az emelés 15%, az új 230. Ha a feladat három mérés összegének kétszeresére állítást kér, a 4, 5, 6 adatsorból 30 jön ki, bármekkora volt a korábbi érték.

**Próbáld ki.** A jogosult sorok kiválasztását külön próbáld. A kétszer kapcsolódó szülőhöz egyetlen új értékre van szükség.
