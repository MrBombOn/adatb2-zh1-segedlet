# Táblatervezés · feladatmondatok példákkal

[Szintaxis és lépések](README.md) · [Minden témakör](../FELISMERES.md)

- [„Tároljuk” és „egy elemhez több esemény tartozhat”](#pelda-1)
- [„Kötelező”, „egyedi”, „pozitív”](#pelda-2)
- [„Összesen hat számjegy, három tizedes”](#pelda-3)

<a id="pelda-1"></a>

## „Tároljuk” és „egy elemhez több esemény tartozhat”

A mező helyét úgy döntsd el, hogy megkérdezed, változhat-e az értéke két esemény között. Egy műszer gyári száma a műszeré. A mérés dátuma minden méréskor más lehet, ezért az esemény sorához tartozik.

```sql
FOREIGN KEY (<esemeny_szulo_id>) REFERENCES <torzs>(<id>)
```

**A kódrészlet olvasása.** A bal oldali oszlopból sok sor mutathat ugyanarra a jobb oldali kulcsra. A mérés táblájának saját elsődleges kulcsa külön azonosítja a méréseket.

**Próbáld ki.** Két mérést képzelj el ugyanazzal a műszerrel. Mindkét sor megférjen egymás mellett, és a műszer nevét csak egy helyen kelljen átírni.

<a id="pelda-2"></a>

## „Kötelező”, „egyedi”, „pozitív”

Mindhárom feltételt külön próbáld ki. A kötelezőség a hiányt zárja ki. Az egyediség az ismétlődő megadott értéket tiltja. A pozitivitás az érték tartományát korlátozza.

```sql
CHECK (<meret> > 0)
```

**A kódrészlet olvasása.** Az 1 átmegy, a 0 és a −1 elbukik. A NULL esetén az összehasonlítás eredménye ismeretlen, amit a CHECK átenged. Ha értéket is kötelező megadni, NOT NULL-ra is szükség van.

**Próbáld ki.** Egy telefonszámnál a kezdő nulla és a pluszjel is jelentést hordozhat. Ilyen mezőhöz a szöveges típus megőrzi az eredeti alakot.

<a id="pelda-3"></a>

## „Összesen hat számjegy, három tizedes”

A teljes pontosságba a tizedesjegyek is beleszámítanak. A tizedesponttól balra így legfeljebb három számjegy fér.

```sql
NUMBER(6,3)
```

**A kódrészlet olvasása.** A 123.456 elfér, az 1234.567 túl nagy. Egy további tizedesjegy esetén az Oracle kerekíthet. Ha kizárólag bizonyos kódok engedélyezettek, a mező hossza mellett értékkészletet is vizsgálj.

**Próbáld ki.** Egy karakter hosszúság és az A/B/C halmazba tartozás külön feltétel. A CHAR(1) önmagában más egykarakteres értéket is elfogad.
