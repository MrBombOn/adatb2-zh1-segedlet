# „Legalább”, „kevesebb mint”, „csak azok a csoportok”

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

A sor tulajdonságát a csoportképzés előtt, az elkészült csoport méretét utána lehet szűrni. A névben szereplő betű sorjellemző. A kapcsolódó sorok darabszáma csoportjellemző.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/nezet.md)

```sql
HAVING COUNT(<kulcs>) < <hatar>
```

**A kódrészlet olvasása.** Ha a határ 3, a 2 bekerül, a 3 kiesik. Legalább 3 esetén a 3 is bekerül. Ha a 0 is értelmes csoport, a kapcsolás módját még a HAVING megírása előtt döntsd el.

**Próbáld ki.** Próbálj 0, 2 és 3 találatot. Ha a nulla eltűnik, először a JOIN-t vizsgáld meg.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy sor csoportonként, a nevek felsorolva.”

1. Fogalmazd meg a csoport azonosságát. Két azonos nevű, külön kulcsú szülő esetén a név önmagában kevés lehet.
2. A darabszám és a rendezett lista a SELECT két külön eredménye. A lista elválasztója szövegérték, a rendezése oszlop vagy kifejezés.
3. Azonos nevű elemeknél tisztázd, hogy eseményeket vagy különböző elemeket kell számolni. Két eseményből a darab akkor is kettő lehet, ha mindkét címke azonos.

**Hasonló művelet korábbi lapon:** [PROBA2 / 3. Nevek 0, 1 vagy több kapcsolatnál](../../../GYAKORLAS/ZH/proba2/03-3-nevek-0-1-vagy-tobb-kapcsolatnal.md) · [ZH1 / 7. Összesítő nézet](../../../GYAKORLAS/ZH/zh1/07-7-osszesito-nezet.md).

---

[← „Csoportonként” és „minden sor mellett”](02-csoportonkent-es-minden-sor-mellett.md) · [Következő → „A legutolsóhoz tartozó összes adat”](04-a-legutolsohoz-tartozo-osszes-adat.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/nezet.md)
