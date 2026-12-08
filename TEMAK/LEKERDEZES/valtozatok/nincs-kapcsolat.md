# Csak azok, akikhez egyetlen megfelelő esemény sem tartozik

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

A „nincs mérés” és a „nincs hibás mérés” két külön halmaz. Az utóbbihoz a gyermek eseménytípusát is a létezésvizsgálat belsejében ellenőrizd.

## Melyik szintaxist keresd?

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../GYAKORLAS/kozos-pelda.md)

```sql
NOT EXISTS (<kapcsolt_lekerdezes>)
```

A belső keresés az aktuális szülő kulcsára hivatkozzon. Kapcsolat nélkül az egész tábla eseményeiről döntene. A NOT IN változatnál a belső eredmény NULL értéke ismeretlenné teheti a feltételt.

## Milyen eredményt vársz?

A-nak csak jó eseménye van, B-nek hibás is, C-nek semmilyen. A „nincs hibás” feltételhez A és C tartozik.

[Alapfogalmak és helyőrzők](../README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Nincs piros jelzésű eseménye.”

1. Írd fel az aktuális szülőhöz tartozó események kulcsait.
2. Csak a tiltott állapotú eseményeket keresd meg a belső lekérdezésben.
3. Piros nélküli és teljesen üres szülő is bekerül. Egy piros esemény már kizárja a szülőt.

---

[← Minden első helyezett egy csoportban](holtverseny.md) · [Következő → Két független gyermeklista összesítése](ket-ag.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
