# Adatmódosítás és dátumok · feladatmondatok példákkal

[Szintaxis és lépések](README.md) · [Minden témakör](../FELISMERES.md)

- [„Egyszerre több sort” és „ha már megvan”](#pelda-1)
- [„Félévnél régebbi” és „a mai nap”](#pelda-2)
- [„Növeld valamennyivel” és „legyen az új érték”](#pelda-3)

<a id="pelda-1"></a>

## „Egyszerre több sort” és „ha már megvan”

Az első kitétel az SQL-utasítások számára, a második az újrafuttatás eredményére vonatkozik. Írj fel két kulcslistát, mielőtt utasítást választasz.

```sql
WHEN NOT MATCHED THEN INSERT (<celoszlopok>) VALUES (<forrasertekek>)
```

**A kódrészlet olvasása.** Ha a cél kulcsai 3 és 8, a forrásé 8 és 11, egy új sor várható. A második futáskor már nulla. Az egyezés alapja az üzletileg helyes kulcs. Két különböző tétel neve lehet azonos.

**Próbáld ki.** Az egyező kulcsú, de eltérő leírású régi sort is vizsgáld meg. Ha csak beszúrást kértek, a leírás őrizze meg a régi értékét.

<a id="pelda-2"></a>

## „Félévnél régebbi” és „a mai nap”

Döntsd el, hogy időponttal vagy naptári nappal kell számolni. Naptári hónapok eltolásánál számolj hónapban. A határ pontos napjára a két szigorú egyenlőtlenség egyike sem igaz.

```sql
ADD_MONTHS(<viszonyitasi_nap>, -6)
```

**A kódrészlet olvasása.** Ha a viszonyítás december 8. éjfél, a határ június 8. éjfél. Június 7. korábbi, június 9. későbbi. Június 8. délben már eltér az éjféli időponttól. A TRUNC elhagyása tehát számíthat.

**Próbáld ki.** Az ELSE ág a NULL dátumokat is elkaphatja. Gondold végig, szerepelhet-e ilyen adat, és az eredeti feladat szerint hova tartozik.

<a id="pelda-3"></a>

## „Növeld valamennyivel” és „legyen az új érték”

Az egyik megfogalmazás a régi értékhez ad, a másik egy kiszámított értékkel felülír. A módosítás előtt egy SELECT eredményében tedd egymás mellé a régi és a tervezett új értéket.

```sql
<regi_ertek> * (1 + <szazalek> / 100)
```

**A kódrészlet olvasása.** Ha a régi érték 200 és az emelés 15%, az új 230. Ha a feladat három mérés összegének kétszeresére állítást kér, a 4, 5, 6 adatsorból 30 jön ki, bármekkora volt a korábbi érték.

**Próbáld ki.** A jogosult sorok kiválasztását külön próbáld. A kétszer kapcsolódó szülőhöz egyetlen új értékre van szükség.
