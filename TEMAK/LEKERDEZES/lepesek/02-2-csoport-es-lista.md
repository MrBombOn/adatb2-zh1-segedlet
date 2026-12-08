# 2. Csoport és lista

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/nezet.md)

```sql
COUNT(g.<pk>)
LISTAGG(<szoveg>, '<jel>') WITHIN GROUP (ORDER BY <rendezes>)
```

Ezek SELECT-listába illő külön kifejezések. A nem üres gyerekkulcsok számolása üres szülőnél 0. Az elválasztó lehet például '/' vagy '|'. A GROUP BY felsorolja az egy csoportot kijelölő oszlopokat. A HAVING az elkészült csoportokat szűri.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy sor csoportonként, a nevek felsorolva.”

1. Fogalmazd meg a csoport azonosságát. Két azonos nevű, külön kulcsú szülő esetén a név önmagában kevés lehet.
2. A darabszám és a rendezett lista a SELECT két külön eredménye. A lista elválasztója szövegérték, a rendezése oszlop vagy kifejezés.
3. Azonos nevű elemeknél tisztázd, hogy eseményeket vagy különböző elemeket kell számolni. Két eseményből a darab akkor is kettő lehet, ha mindkét címke azonos.

**Hasonló művelet korábbi lapon:** [PROBA2 / 3. Nevek 0, 1 vagy több kapcsolatnál](../../../GYAKORLAS/ZH/proba2/03-3-nevek-0-1-vagy-tobb-kapcsolatnal.md) · [ZH1 / 7. Összesítő nézet](../../../GYAKORLAS/ZH/zh1/07-7-osszesito-nezet.md).

---

[← 1. Kapcsolás](01-1-kapcsolas.md) · [Következő → 3. Sorszám sorvesztés nélkül](03-3-sorszam-sorvesztes-nelkul.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/nezet.md)
