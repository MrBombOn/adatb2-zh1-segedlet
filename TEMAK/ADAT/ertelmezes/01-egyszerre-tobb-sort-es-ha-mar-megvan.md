# „Egyszerre több sort” és „ha már megvan”

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Az első kitétel az SQL-utasítások számára, a második az újrafuttatás eredményére vonatkozik. Írj fel két kulcslistát, mielőtt utasítást választasz.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/hozzaadas.md)

```sql
WHEN NOT MATCHED THEN INSERT (<celoszlopok>) VALUES (<forrasertekek>)
```

**A kódrészlet olvasása.** Ha a cél kulcsai 3 és 8, a forrásé 8 és 11, egy új sor várható. A második futáskor már nulla. Az egyezés alapja az üzletileg helyes kulcs. Két különböző tétel neve lehet azonos.

**Próbáld ki.** Az egyező kulcsú, de eltérő leírású régi sort is vizsgáld meg. Ha csak beszúrást kértek, a leírás őrizze meg a régi értékét.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Csak azokat vedd át, amelyek még hiányoznak.”

1. Kulcsokkal számolj: ha a forrás 2 és 3, a cél 2, pontosan a 3-as szúrandó be.
2. Az ON feltételbe az azonosság üzleti kulcsát tedd. A leírás vagy más változó adat egyeztetési feltétellé tétele téves új sort eredményezhet.
3. Másodszorra azonos bemenettel nulla új sort várj. A már meglévő 2-es egy nem kulcs mezője is maradjon meg, ha kizárólag beszúrást kértek.

**Hasonló művelet korábbi lapon:** [ZH1 / 5. Üres másolat és ismételhető feltöltés](../../../GYAKORLAS/ZH/zh1/05-5-ures-masolat-es-ismetelheto-feltoltes.md).

---

[← Adatmódosítás és dátumok · feladatmondatok példákkal](README.md) · [Következő → „Félévnél régebbi” és „a mai nap”](02-felevnel-regebbi-es-a-mai-nap.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/hozzaadas.md)
