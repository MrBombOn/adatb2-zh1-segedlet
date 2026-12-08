# „Minden szülő, akkor is, ha nulla”

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Válassz két mintaszülőt. A-hoz két gyermek tartozik, B-hez egy sem. Először nézd meg a kapcsolás eredményét összesítés nélkül. A kétszer jelenik meg, B egyszer, üres gyermekmezőkkel.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/nezet.md)

```sql
COUNT(g.<kulcs>)
```

**A kódrészlet olvasása.** A GROUP BY után A száma 2, B száma 0. A COUNT(*) B mellett 1-et adna, mert maga a kapcsolt eredménysor létezik. A jobb oldali oszlopra tett WHERE feltétel B-t ki is szűrheti.

**Próbáld ki.** Ha csak a jóváhagyott gyermekeket számolod, teszteld azt a szülőt is, amelyiknek van gyermeke, de egyik sem jóváhagyott.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Azok is jelenjenek meg, akikhez semmi sem tartozik.”

1. A FROM oldalra kerüljön a megtartandó entitás. Az ON feltételben először csak a kulcskapcsolatot vizsgáld.
2. Adj hozzá egy szülőt gyermek nélkül. Döntsd el, hogy a gyermekre vonatkozó további szűrés az ON-ba vagy a WHERE-be való.
3. Összesítés előtt keresd meg ezt a sort. A gyermek kulcsa NULL legyen, így a COUNT(gyermek_kulcs) értéke később 0.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 6. Nulla darab, szövegszűrés és felső küszöb](../../../GYAKORLAS/ZH/zh1-pot/07-6-nulla-darab-szovegszures-es-felso-kuszob.md) · [ZH1-POTPOT / 6. Darabszám és feltételes pontozás](../../../GYAKORLAS/ZH/zh1-potpot/07-6-darabszam-es-felteteles-pontozas.md).

---

[← Lekérdezések értelmezése · feladatmondatok példákkal](README.md) · [Következő → „Csoportonként” és „minden sor mellett”](02-csoportonkent-es-minden-sor-mellett.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/nezet.md)
