# 5. Célzott módosítás

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../peldak/hozzaadas.md)

```sql
UPDATE <tabla> a SET <oszlop> = <kifejezes>
WHERE <feltetel>;
```

Bal oldalon a céloszlop neve áll, jobb oldalon az új érték. Kapcsolt sor meglétére EXISTS, összegküszöbhöz csoportosított forrás használható. Százalékos növelésnél 80 egység 10%-kal növelve 88. Ismételt futás újra módosít.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Azok értékét emeld, akiknek van kapcsolódó eseményük.”

1. Külön SELECT-ben listázd ki az érintett szülőkulcsokat és a tervezett új értékeket.
2. Számold ki egy soron kézzel: 120 tíz százalékkal növelve 132. Kétszeri növelés már más eredményt ad.
3. Próbálj két kapcsolódó eseményt egyetlen szülőhöz. A feltétel ettől teljesül, de a százalékot egy módosításkor egyszer alkalmazd.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 4. Kapcsolattól függő áremelés](../../../GYAKORLAS/ZH/zh1-pot/05-4-kapcsolattol-fuggo-aremeles.md) · [ZH1-POTPOT / 5. Összesített teljesítmény alapján frissítés](../../../GYAKORLAS/ZH/zh1-potpot/06-5-osszesitett-teljesitmeny-alapjan-frissites.md).

---

[← 4. Dátum alapján szétválogatás](04-4-datum-alapjan-szetvalogatas.md) · [Következő → Adatmódosítás és dátumok · feladatmondatok példákkal](../ertelmezes/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/hozzaadas.md)
