# 6. Darabszám és feltételes pontozás

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A gyerekkulcsok darabszáma és a hosszú utak után járó pont két külön kifejezés. Pontozáshoz minden kapcsolt soron kérdezd meg, igaz-e a feltétel. A két rendezési szempont sorrendjét tartsd meg.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../kozos-pelda.md)

```sql
LEFT JOIN <gyerek> g ON g.<fk> = s.<pk>
```

Az s a FROM-ban felvett szülő. Ha nincs gyerek, a szülő megmarad, g oszlopai NULL-ok. Egy szülő három gyerekkel három kapcsolt sort ad.

**Önellenőrzés.** Két útnál, amelyekből egy hosszabb a küszöbnél, kettő a darab és egy a pont. Pár nélkül mindkét mutató nulla.

[Részletesen: Kapcsolás](../../../TEMAK/LEKERDEZES/README.md#lepes-1) · [Értelmezési példa: „Minden szülő, akkor is, ha nulla”](../../../TEMAK/LEKERDEZES/PELDAK.md#pelda-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Azok is jelenjenek meg, akikhez semmi sem tartozik.”

1. A FROM oldalra kerüljön a megtartandó entitás. Az ON feltételben először csak a kulcskapcsolatot vizsgáld.
2. Adj hozzá egy szülőt gyermek nélkül. Döntsd el, hogy a gyermekre vonatkozó további szűrés az ON-ba vagy a WHERE-be való.
3. Összesítés előtt keresd meg ezt a sort. A gyermek kulcsa NULL legyen, így a COUNT(gyermek_kulcs) értéke később 0.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 6. Nulla darab, szövegszűrés és felső küszöb](../zh1-pot/07-6-nulla-darab-szovegszures-es-felso-kuszob.md).

---

[← 5. Összesített teljesítmény alapján frissítés](06-5-osszesitett-teljesitmeny-alapjan-frissites.md) · [Következő → Próba ZH2 · objektumok és készlet](../proba2.md) · alap SQL](../zh1/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../kozos-pelda.md)
