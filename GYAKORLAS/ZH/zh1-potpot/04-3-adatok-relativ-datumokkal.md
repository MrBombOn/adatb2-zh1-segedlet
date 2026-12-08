# 3. Adatok relatív dátumokkal

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Tervezd meg a pár nélküli szülőt már az adatok összeállításánál. A dátumot a futtatás napjából számítsd. Egy naptári hónap hossza változik.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
ADD_MONTHS(<datum>, <honapok>)
```

A negatív hónapszám visszafelé számol. A napi pontossághoz TRUNC használható. Az INSERT FIRST első igaz WHEN ága kapja a sort. Adj külön próbát a határ előtti, a határon levő és a határ utáni dátumhoz.

**Önellenőrzés.** Ellenőrizd az éjfélt, a hónapeltolást és a pár nélküli sor meglétét.

[Részletesen: Dátum alapján szétválogatás](../../../TEMAK/ADAT/README.md#lepes-4) · [Értelmezési példa: „Félévnél régebbi” és „a mai nap”](../../../TEMAK/ADAT/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy adott nap előtt vagy után.”

1. Írd fel az időegységet. Egy nap kezdete, egy pontos időpillanat és egy naptári hónap eltérő határ.
2. Rajzolj három pontot: közvetlenül a határ előtt, pontosan rajta, közvetlenül utána. Rendelj mindegyikhez célágat.
3. Ha minden bemenő sornak egy célba kell kerülnie, vesd össze a forrás darabszámát a célágak együttes növekményével.

**Hasonló művelet korábbi lapon:** [ZH1 / 6. Dátum szerinti szétválogatás](../zh1/06-6-datum-szerinti-szetvalogatas.md).

---

[← 2. Megszorítások utólag](03-2-megszoritasok-utolag.md) · [Következő → 4. Rendezett lista, kétféle bekerülési ok](05-4-rendezett-lista-ketfele-bekerulesi-ok.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
