# 4. Kapcsolattól függő áremelés

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Az emelendő adat a szülőben van. Egy hozzá tartozó esemény már elég a feltételhez. Az eredeti értékből számold az újat.

**Szintaktikai kapaszkodó**

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
UPDATE <tabla> a SET <oszlop> = <kifejezes>
WHERE <feltetel>;
```

Bal oldalon a céloszlop neve áll, jobb oldalon az új érték. Kapcsolt sor meglétére EXISTS, összegküszöbhöz csoportosított forrás használható. Százalékos növelésnél 80 egység 10%-kal növelve 88. Ismételt futás újra módosít.

**Önellenőrzés.** Két kapcsolt esemény mellett is csak egyszer emelkedjen az ár. A kapcsolattal nem rendelkező sor őrizze meg az értékét.

[Részletesen: Célzott módosítás](../../../TEMAK/ADAT/README.md#lepes-5) · [Értelmezési példa: „Növeld valamennyivel” és „legyen az új érték”](../../../TEMAK/ADAT/PELDAK.md#pelda-3)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Azok értékét emeld, akiknek van kapcsolódó eseményük.”

1. Külön SELECT-ben listázd ki az érintett szülőkulcsokat és a tervezett új értékeket.
2. Számold ki egy soron kézzel: 120 tíz százalékkal növelve 132. Kétszeri növelés már más eredményt ad.
3. Próbálj két kapcsolódó eseményt egyetlen szülőhöz. A feltétel ettől teljesül, de a százalékot egy módosításkor egyszer alkalmazd.

**Hasonló művelet korábbi lapon:** [ZH1-POTPOT / 5. Összesített teljesítmény alapján frissítés](../zh1-potpot/06-5-osszesitett-teljesitmeny-alapjan-frissites.md).

---

[← 3. Egy utasítás két célra](04-3-egy-utasitas-ket-celra.md) · [Következő → 5. Csoportösszeg és sorszám minden sor mellett](06-5-csoportosszeg-es-sorszam-minden-sor-mellett.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
