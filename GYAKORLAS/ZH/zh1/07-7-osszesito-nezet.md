# 7. Összesítő nézet

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A kimenet egy sora egy szülőt jelent. Külön kifejezés adja a darabszámot és külön a rendezett szöveglistát. Mondd ki, mely szülők jelenhetnek meg. A lekérdezést a nézetbe foglalás előtt futtasd le.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/LEKERDEZES/peldak/nezet.md)

```sql
COUNT(g.<pk>)
LISTAGG(<szoveg>, '<jel>') WITHIN GROUP (ORDER BY <rendezes>)
```

Ezek SELECT-listába illő külön kifejezések. A nem üres gyerekkulcsok számolása üres szülőnél 0. Az elválasztó lehet például '/' vagy '|'. A GROUP BY felsorolja az egy csoportot kijelölő oszlopokat. A HAVING az elkészült csoportokat szűri.

**Önellenőrzés.** Két kapcsolt név esetén két elemet és pontosan egy elválasztót várj. Egy pár nélküli szülőt is próbálj ki.

[Részletesen: Csoport és lista](../../../TEMAK/LEKERDEZES/README.md#lepes-2) · [Értelmezési példa: „Legalább”, „kevesebb mint”, „csak azok a csoportok”](../../../TEMAK/LEKERDEZES/PELDAK.md#pelda-3)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy sor csoportonként, a nevek felsorolva.”

1. Fogalmazd meg a csoport azonosságát. Két azonos nevű, külön kulcsú szülő esetén a név önmagában kevés lehet.
2. A darabszám és a rendezett lista a SELECT két külön eredménye. A lista elválasztója szövegérték, a rendezése oszlop vagy kifejezés.
3. Azonos nevű elemeknél tisztázd, hogy eseményeket vagy különböző elemeket kell számolni. Két eseményből a darab akkor is kettő lehet, ha mindkét címke azonos.

**Hasonló művelet korábbi lapon:** [PROBA2 / 3. Nevek 0, 1 vagy több kapcsolatnál](../proba2/03-3-nevek-0-1-vagy-tobb-kapcsolatnal.md) · [ZH1-POTPOT / 4. Rendezett lista, kétféle bekerülési ok](../zh1-potpot/05-4-rendezett-lista-ketfele-bekerulesi-ok.md).

---

[← 6. Dátum szerinti szétválogatás](06-6-datum-szerinti-szetvalogatas.md) · [Következő → 8. Utolsó megfelelő szülő az összes gyerekével](08-8-utolso-megfelelo-szulo-az-osszes-gyerekevel.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/LEKERDEZES/peldak/nezet.md)
