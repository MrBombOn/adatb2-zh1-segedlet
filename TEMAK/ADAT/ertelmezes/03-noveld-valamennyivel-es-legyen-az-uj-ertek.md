# „Növeld valamennyivel” és „legyen az új érték”

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Az egyik megfogalmazás a régi értékhez ad, a másik egy kiszámított értékkel felülír. A módosítás előtt egy SELECT eredményében tedd egymás mellé a régi és a tervezett új értéket.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/hozzaadas.md)

```sql
<regi_ertek> * (1 + <szazalek> / 100)
```

**A kódrészlet olvasása.** Ha a régi érték 200 és az emelés 15%, az új 230. Ha a feladat három mérés összegének kétszeresére állítást kér, a 4, 5, 6 adatsorból 30 jön ki, bármekkora volt a korábbi érték.

**Próbáld ki.** A jogosult sorok kiválasztását külön próbáld. A kétszer kapcsolódó szülőhöz egyetlen új értékre van szükség.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Azok értékét emeld, akiknek van kapcsolódó eseményük.”

1. Külön SELECT-ben listázd ki az érintett szülőkulcsokat és a tervezett új értékeket.
2. Számold ki egy soron kézzel: 120 tíz százalékkal növelve 132. Kétszeri növelés már más eredményt ad.
3. Próbálj két kapcsolódó eseményt egyetlen szülőhöz. A feltétel ettől teljesül, de a százalékot egy módosításkor egyszer alkalmazd.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 4. Kapcsolattól függő áremelés](../../../GYAKORLAS/ZH/zh1-pot/05-4-kapcsolattol-fuggo-aremeles.md) · [ZH1-POTPOT / 5. Összesített teljesítmény alapján frissítés](../../../GYAKORLAS/ZH/zh1-potpot/06-5-osszesitett-teljesitmeny-alapjan-frissites.md).

---

[← „Félévnél régebbi” és „a mai nap”](02-felevnel-regebbi-es-a-mai-nap.md) · [Következő → Adatmódosítás és dátumok · feladatmondatok példákkal](../PELDAK.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/hozzaadas.md)
