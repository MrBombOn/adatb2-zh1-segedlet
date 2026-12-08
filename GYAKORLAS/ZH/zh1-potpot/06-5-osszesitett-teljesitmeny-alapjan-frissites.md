# 5. Összesített teljesítmény alapján frissítés

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Előbb külön lekérdezésben kapj kulcsonként egy távolságösszeget. Az összeg szabja meg a jogosultságot és az új összeg alapját. Ugyanahhoz a szülőhöz rendeld vissza az eredményt.

**Szintaktikai kapaszkodó**

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../../TEMAK/LEKERDEZES/peldak/nezet.md)

```sql
UPDATE <tabla> a SET <oszlop> = <kifejezes>
WHERE <feltetel>;
```

Bal oldalon a céloszlop neve áll, jobb oldalon az új érték. Kapcsolt sor meglétére EXISTS, összegküszöbhöz csoportosított forrás használható. Százalékos növelésnél 80 egység 10%-kal növelve 88. Ismételt futás újra módosít.

**Önellenőrzés.** Mérj a küszöb alatt, pontosan rajta és felette. A határ alatti szülő korábbi értéke maradjon meg.

[Részletesen: Célzott módosítás](../../../TEMAK/ADAT/README.md#lepes-5) · [Értelmezési példa: „Növeld valamennyivel” és „legyen az új érték”](../../../TEMAK/ADAT/PELDAK.md#pelda-3)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Azok értékét emeld, akiknek van kapcsolódó eseményük.”

1. Külön SELECT-ben listázd ki az érintett szülőkulcsokat és a tervezett új értékeket.
2. Számold ki egy soron kézzel: 120 tíz százalékkal növelve 132. Kétszeri növelés már más eredményt ad.
3. Próbálj két kapcsolódó eseményt egyetlen szülőhöz. A feltétel ettől teljesül, de a százalékot egy módosításkor egyszer alkalmazd.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 4. Kapcsolattól függő áremelés](../zh1-pot/05-4-kapcsolattol-fuggo-aremeles.md).

---

[← 4. Rendezett lista, kétféle bekerülési ok](05-4-rendezett-lista-ketfele-bekerulesi-ok.md) · [Következő → 6. Darabszám és feltételes pontozás](07-6-darabszam-es-felteteles-pontozas.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/LEKERDEZES/peldak/nezet.md)
