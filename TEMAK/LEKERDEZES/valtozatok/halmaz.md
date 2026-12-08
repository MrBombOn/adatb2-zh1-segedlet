# Mindkettőben szereplő vagy csak az elsőben lévő kulcsok

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

Mindkét listából ugyanazt az üzleti azonosítót válaszd ki. Ha mellé a megjegyzést is kijelölöd, már a kulcs és a megjegyzés együtt számít egyezésnek.

## Melyik szintaxist keresd?

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../TABLA/peldak/kulcs.md)

```sql
<elso_select> MINUS <masodik_select>
```

MINUS az elsőben maradó különböző sorokhoz, INTERSECT a közösekhez. A két oldalon az oszlopszám és az adattípuscsoport illeszkedjen. Az eredmény rendezését a végén add meg.

## Milyen eredményt vársz?

A bemenet 2, 2, 5 és 5, 7. A különbség az első irányban egyetlen 2, fordítva egyetlen 7. A metszet 5.

[Alapfogalmak és helyőrzők](../README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az egyik listában van, a másikban nincs.”

1. Mindkét oldalon ugyanazt az üzleti azonosítót és azonos számú, kompatibilis oszlopot válassz.
2. A két oldal sorrendjét a kérdés iránya dönti el. A MINUS a bal oldal különböző, jobb oldalon hiányzó sorait adja.
3. A 4, 4, 9 és a 9, 12 listákból balról jobbra csak 4 várható. A duplikált előfordulás egyszer jelenik meg.

---

[← Két független gyermeklista összesítése](ket-ag.md) · [Következő → ADAT · további változatok](../../ADAT/valtozatok/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../TABLA/peldak/kulcs.md)
