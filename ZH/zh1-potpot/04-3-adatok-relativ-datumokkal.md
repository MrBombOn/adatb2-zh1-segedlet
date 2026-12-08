# 3. Adatok relatív dátumokkal

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Tervezd meg a pár nélküli szülőt már az adatok összeállításánál. A dátumot a futtatás napjából számítsd. Egy naptári hónap hossza változik.

**Szintaktikai kapaszkodó**

```sql
ADD_MONTHS(<datum>, <honapok>)
```

A negatív hónapszám visszafelé számol. A napi pontossághoz TRUNC használható. Az INSERT FIRST első igaz WHEN ága kapja a sort. Adj külön próbát a határ előtti, a határon levő és a határ utáni dátumhoz.

**Önellenőrzés.** Ellenőrizd az éjfélt, a hónapeltolást és a pár nélküli sor meglétét.

[Részletesen: Dátum alapján szétválogatás](../../ADAT/README.md#lepes-4) · [Értelmezési példa: „Félévnél régebbi” és „a mai nap”](../../ADAT/PELDAK.md#pelda-2)
