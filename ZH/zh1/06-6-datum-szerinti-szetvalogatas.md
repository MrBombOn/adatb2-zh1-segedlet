# 6. Dátum szerinti szétválogatás

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Készíts két üres célstruktúrát. Fogalmazd meg a féléves határnapot hónapokkal, majd döntsd el a határnap és a hiányzó dátum kezelését. A két cél oszlopait ugyanaz a forráslekérdezés látja el adatokkal.

**Szintaktikai kapaszkodó**

```sql
ADD_MONTHS(<datum>, <honapok>)
```

A negatív hónapszám visszafelé számol. A napi pontossághoz TRUNC használható. Az INSERT FIRST első igaz WHEN ága kapja a sort. Adj külön próbát a határ előtti, a határon levő és a határ utáni dátumhoz.

**Önellenőrzés.** Készíts egy határ előtti és egy határ utáni próbát. A két cél kulcshalmaza legyen diszjunkt. Ellenőrizd az egyenlő határ esetét is.

[Részletesen: Dátum alapján szétválogatás](../../ADAT/README.md#lepes-4) · [Értelmezési példa: „Félévnél régebbi” és „a mai nap”](../../ADAT/PELDAK.md#pelda-2)
