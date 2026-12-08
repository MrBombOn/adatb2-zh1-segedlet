# 3. Nevek 0, 1 vagy több kapcsolatnál

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Az azonosító alapján ugyanazt a halmazt használd a számoláshoz és a nevek előállításához. Írd fel külön a három ág kívánt eredménytípusát. A több név rendezése a listán belül történik.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
COUNT(g.<pk>)
LISTAGG(<szoveg>, '<jel>') WITHIN GROUP (ORDER BY <rendezes>)
```

Ezek SELECT-listába illő külön kifejezések. A nem üres gyerekkulcsok számolása üres szülőnél 0. Az elválasztó lehet például '/' vagy '|'. A GROUP BY felsorolja az egy csoportot kijelölő oszlopokat. A HAVING az elkészült csoportokat szűri.

**Önellenőrzés.** Az egyetlen név után ne legyen elválasztó. Több névnél a rendezést eltérő beszúrási sorrenddel próbáld.

[Részletesen: Csoport és lista](../../../TEMAK/LEKERDEZES/README.md#lepes-2) · [Értelmezési példa: „Csoportonként” és „minden sor mellett”](../../../TEMAK/LEKERDEZES/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy sor csoportonként, a nevek felsorolva.”

1. Fogalmazd meg a csoport azonosságát. Két azonos nevű, külön kulcsú szülő esetén a név önmagában kevés lehet.
2. A darabszám és a rendezett lista a SELECT két külön eredménye. A lista elválasztója szövegérték, a rendezése oszlop vagy kifejezés.
3. Azonos nevű elemeknél tisztázd, hogy eseményeket vagy különböző elemeket kell számolni. Két eseményből a darab akkor is kettő lehet, ha mindkét címke azonos.

**Hasonló művelet korábbi lapon:** [ZH1 / 7. Összesítő nézet](../zh1/07-7-osszesito-nezet.md) · [ZH1-POTPOT / 4. Rendezett lista, kétféle bekerülési ok](../zh1-potpot/05-4-rendezett-lista-ketfele-bekerulesi-ok.md).

---

[← 2. Egy objektumot visszaadó függvény](02-2-egy-objektumot-visszaado-fuggveny.md) · [Következő → 4. Csomag és három művelet](04-4-csomag-es-harom-muvelet.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
