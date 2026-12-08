# 4. Rendezett lista, kétféle bekerülési ok

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Kódonként egy sor kell. A neveket a listán belül rendezd. A csoport darabszámához kötött és a kódhoz kötött feltétel között a szöveg szerinti VAGY kapcsolatot vizsgáld.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
COUNT(g.<pk>)
LISTAGG(<szoveg>, '<jel>') WITHIN GROUP (ORDER BY <rendezes>)
```

Ezek SELECT-listába illő külön kifejezések. A nem üres gyerekkulcsok számolása üres szülőnél 0. Az elválasztó lehet például '/' vagy '|'. A GROUP BY felsorolja az egy csoportot kijelölő oszlopokat. A HAVING az elkészült csoportokat szűri.

**Önellenőrzés.** Próbálj különleges kódot egyetlen taggal és más kódot kettővel. Mindkét bekerülési ok működjön.

[Részletesen: Csoport és lista](../../../TEMAK/LEKERDEZES/README.md#lepes-2) · [Értelmezési példa: „Legalább”, „kevesebb mint”, „csak azok a csoportok”](../../../TEMAK/LEKERDEZES/PELDAK.md#pelda-3)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy sor csoportonként, a nevek felsorolva.”

1. Fogalmazd meg a csoport azonosságát. Két azonos nevű, külön kulcsú szülő esetén a név önmagában kevés lehet.
2. A darabszám és a rendezett lista a SELECT két külön eredménye. A lista elválasztója szövegérték, a rendezése oszlop vagy kifejezés.
3. Azonos nevű elemeknél tisztázd, hogy eseményeket vagy különböző elemeket kell számolni. Két eseményből a darab akkor is kettő lehet, ha mindkét címke azonos.

**Hasonló művelet korábbi lapon:** [PROBA2 / 3. Nevek 0, 1 vagy több kapcsolatnál](../proba2/03-3-nevek-0-1-vagy-tobb-kapcsolatnal.md) · [ZH1 / 7. Összesítő nézet](../zh1/07-7-osszesito-nezet.md).

---

[← 3. Adatok relatív dátumokkal](04-3-adatok-relativ-datumokkal.md) · [Következő → 5. Összesített teljesítmény alapján frissítés](06-5-osszesitett-teljesitmeny-alapjan-frissites.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
