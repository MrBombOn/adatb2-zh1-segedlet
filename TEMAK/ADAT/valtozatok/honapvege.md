# Teljes hónap, időponttal tárolt dátumok

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

Az utolsó napon délután is lehet esemény. A zárónap éjféli időpontjánál végződő BETWEEN ezeket elhagyja.

## Melyik szintaxist keresd?

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../GYAKORLAS/kozos-pelda.md)

```sql
<nap> >= <kezdet> AND <nap> < ADD_MONTHS(<kezdet>, 1)
```

A kezdet legyen a hónap első napja éjfélkor. A következő hónap első pillanata kizáró felső határ. Ha konkrét intervallumot adnak, az eredeti szöveg inkluzív vagy exkluzív határa alapján válassz operátort.

## Milyen eredményt vársz?

Április 30. 23:59:59 még bekerül, május 1. 00:00:00 már a következő hónapé. A NULL időpontot külön kezeld, ha a feladat azt is kéri.

[Alapfogalmak és helyőrzők](../README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy adott nap előtt vagy után.”

1. Írd fel az időegységet. Egy nap kezdete, egy pontos időpillanat és egy naptári hónap eltérő határ.
2. Rajzolj három pontot: közvetlenül a határ előtt, pontosan rajta, közvetlenül utána. Rendelj mindegyikhez célágat.
3. Ha minden bemenő sornak egy célba kell kerülnie, vesd össze a forrás darabszámát a célágak együttes növekményével.

**Hasonló művelet korábbi lapon:** [ZH1 / 6. Dátum szerinti szétválogatás](../../../GYAKORLAS/ZH/zh1/06-6-datum-szerinti-szetvalogatas.md) · [ZH1-POTPOT / 3. Adatok relatív dátumokkal](../../../GYAKORLAS/ZH/zh1-potpot/04-3-adatok-relativ-datumokkal.md).

---

[← ADAT · további változatok](README.md) · [Következő → Csak az utolsó lépés visszavonása](savepoint.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
