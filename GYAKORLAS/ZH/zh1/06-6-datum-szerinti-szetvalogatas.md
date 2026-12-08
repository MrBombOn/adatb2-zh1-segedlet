# 6. Dátum szerinti szétválogatás

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Készíts két üres célstruktúrát. Fogalmazd meg a féléves határnapot hónapokkal, majd döntsd el a határnap és a hiányzó dátum kezelését. A két cél oszlopait ugyanaz a forráslekérdezés látja el adatokkal.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
ADD_MONTHS(<datum>, <honapok>)
```

A negatív hónapszám visszafelé számol. A napi pontossághoz TRUNC használható. Az INSERT FIRST első igaz WHEN ága kapja a sort. Adj külön próbát a határ előtti, a határon levő és a határ utáni dátumhoz.

**Önellenőrzés.** Készíts egy határ előtti és egy határ utáni próbát. A két cél kulcshalmaza legyen diszjunkt. Ellenőrizd az egyenlő határ esetét is.

[Részletesen: Dátum alapján szétválogatás](../../../TEMAK/ADAT/README.md#lepes-4) · [Értelmezési példa: „Félévnél régebbi” és „a mai nap”](../../../TEMAK/ADAT/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy adott nap előtt vagy után.”

1. Írd fel az időegységet. Egy nap kezdete, egy pontos időpillanat és egy naptári hónap eltérő határ.
2. Rajzolj három pontot: közvetlenül a határ előtt, pontosan rajta, közvetlenül utána. Rendelj mindegyikhez célágat.
3. Ha minden bemenő sornak egy célba kell kerülnie, vesd össze a forrás darabszámát a célágak együttes növekményével.

**Hasonló művelet korábbi lapon:** [ZH1-POTPOT / 3. Adatok relatív dátumokkal](../zh1-potpot/04-3-adatok-relativ-datumokkal.md).

---

[← 5. Üres másolat és ismételhető feltöltés](05-5-ures-masolat-es-ismetelheto-feltoltes.md) · [Következő → 7. Összesítő nézet](07-7-osszesito-nezet.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
