# 1. Kapcsolás

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/nezet.md)

```sql
LEFT JOIN <gyerek> g ON g.<fk> = s.<pk>
```

Az s a FROM-ban felvett szülő. Ha nincs gyerek, a szülő megmarad, g oszlopai NULL-ok. Egy szülő három gyerekkel három kapcsolt sort ad.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Azok is jelenjenek meg, akikhez semmi sem tartozik.”

1. A FROM oldalra kerüljön a megtartandó entitás. Az ON feltételben először csak a kulcskapcsolatot vizsgáld.
2. Adj hozzá egy szülőt gyermek nélkül. Döntsd el, hogy a gyermekre vonatkozó további szűrés az ON-ba vagy a WHERE-be való.
3. Összesítés előtt keresd meg ezt a sort. A gyermek kulcsa NULL legyen, így a COUNT(gyermek_kulcs) értéke később 0.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 6. Nulla darab, szövegszűrés és felső küszöb](../../../GYAKORLAS/ZH/zh1-pot/07-6-nulla-darab-szovegszures-es-felso-kuszob.md) · [ZH1-POTPOT / 6. Darabszám és feltételes pontozás](../../../GYAKORLAS/ZH/zh1-potpot/07-6-darabszam-es-felteteles-pontozas.md).

---

[← Kapcsolás, összesítés és rangsor](README.md) · [Következő → 2. Csoport és lista](02-2-csoport-es-lista.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/nezet.md)
