# 6. Nulla darab, szövegszűrés és felső küszöb

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Először kapcsold a gyerekeket a szülőhöz. A címben keresett karaktert a szülőn szűrd. A darabszámra vonatkozó szűréshez már a csoport eredményét használd.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
LEFT JOIN <gyerek> g ON g.<fk> = s.<pk>
```

Az s a FROM-ban felvett szülő. Ha nincs gyerek, a szülő megmarad, g oszlopai NULL-ok. Egy szülő három gyerekkel három kapcsolt sort ad.

**Önellenőrzés.** Tesztelj megfelelő című szülőt nulla, kettő és három kapcsolattal. A szigorú felső korlát egyenlőség esetén kizár.

[Részletesen: Kapcsolás](../../../TEMAK/LEKERDEZES/README.md#lepes-1) · [Értelmezési példa: „Legalább”, „kevesebb mint”, „csak azok a csoportok”](../../../TEMAK/LEKERDEZES/PELDAK.md#pelda-3)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Azok is jelenjenek meg, akikhez semmi sem tartozik.”

1. A FROM oldalra kerüljön a megtartandó entitás. Az ON feltételben először csak a kulcskapcsolatot vizsgáld.
2. Adj hozzá egy szülőt gyermek nélkül. Döntsd el, hogy a gyermekre vonatkozó további szűrés az ON-ba vagy a WHERE-be való.
3. Összesítés előtt keresd meg ezt a sort. A gyermek kulcsa NULL legyen, így a COUNT(gyermek_kulcs) értéke később 0.

**Hasonló művelet korábbi lapon:** [ZH1-POTPOT / 6. Darabszám és feltételes pontozás](../zh1-potpot/07-6-darabszam-es-felteteles-pontozas.md).

---

[← 5. Csoportösszeg és sorszám minden sor mellett](06-5-csoportosszeg-es-sorszam-minden-sor-mellett.md) · [Következő → ZH1 pótpót · összetett SQL](../zh1-potpot.md) · összetett SQL](../zh1-potpot/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
