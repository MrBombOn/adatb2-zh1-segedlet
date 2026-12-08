# „Félévnél régebbi” és „a mai nap”

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Döntsd el, hogy időponttal vagy naptári nappal kell számolni. Naptári hónapok eltolásánál számolj hónapban. A határ pontos napjára a két szigorú egyenlőtlenség egyike sem igaz.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/hozzaadas.md)

```sql
ADD_MONTHS(<viszonyitasi_nap>, -6)
```

**A kódrészlet olvasása.** Ha a viszonyítás december 8. éjfél, a határ június 8. éjfél. Június 7. korábbi, június 9. későbbi. Június 8. délben már eltér az éjféli időponttól. A TRUNC elhagyása tehát számíthat.

**Próbáld ki.** Az ELSE ág a NULL dátumokat is elkaphatja. Gondold végig, szerepelhet-e ilyen adat, és az eredeti feladat szerint hova tartozik.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy adott nap előtt vagy után.”

1. Írd fel az időegységet. Egy nap kezdete, egy pontos időpillanat és egy naptári hónap eltérő határ.
2. Rajzolj három pontot: közvetlenül a határ előtt, pontosan rajta, közvetlenül utána. Rendelj mindegyikhez célágat.
3. Ha minden bemenő sornak egy célba kell kerülnie, vesd össze a forrás darabszámát a célágak együttes növekményével.

**Hasonló művelet korábbi lapon:** [ZH1 / 6. Dátum szerinti szétválogatás](../../../GYAKORLAS/ZH/zh1/06-6-datum-szerinti-szetvalogatas.md) · [ZH1-POTPOT / 3. Adatok relatív dátumokkal](../../../GYAKORLAS/ZH/zh1-potpot/04-3-adatok-relativ-datumokkal.md).

---

[← „Egyszerre több sort” és „ha már megvan”](01-egyszerre-tobb-sort-es-ha-mar-megvan.md) · [Következő → „Növeld valamennyivel” és „legyen az új érték”](03-noveld-valamennyivel-es-legyen-az-uj-ertek.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/hozzaadas.md)
