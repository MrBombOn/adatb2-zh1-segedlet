# 4. Dátum alapján szétválogatás

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/hozzaadas.md)

```sql
ADD_MONTHS(<datum>, <honapok>)
```

A negatív hónapszám visszafelé számol. A napi pontossághoz TRUNC használható. Az INSERT FIRST első igaz WHEN ága kapja a sort. Adj külön próbát a határ előtti, a határon levő és a határ utáni dátumhoz.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy adott nap előtt vagy után.”

1. Írd fel az időegységet. Egy nap kezdete, egy pontos időpillanat és egy naptári hónap eltérő határ.
2. Rajzolj három pontot: közvetlenül a határ előtt, pontosan rajta, közvetlenül utána. Rendelj mindegyikhez célágat.
3. Ha minden bemenő sornak egy célba kell kerülnie, vesd össze a forrás darabszámát a célágak együttes növekményével.

**Hasonló művelet korábbi lapon:** [ZH1 / 6. Dátum szerinti szétválogatás](../../../GYAKORLAS/ZH/zh1/06-6-datum-szerinti-szetvalogatas.md) · [ZH1-POTPOT / 3. Adatok relatív dátumokkal](../../../GYAKORLAS/ZH/zh1-potpot/04-3-adatok-relativ-datumokkal.md).

---

[← 3. Csak hiányzó kulcs](03-3-csak-hianyzo-kulcs.md) · [Következő → 5. Célzott módosítás](05-5-celzott-modositas.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/hozzaadas.md)
