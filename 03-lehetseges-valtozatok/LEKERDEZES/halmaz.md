# Mindkettőben szereplő vagy csak az elsőben lévő kulcsok

[Kezdőlap](../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

Mindkét listából ugyanazt az üzleti azonosítót válaszd ki. Ha mellé a megjegyzést is kijelölöd, már a kulcs és a megjegyzés együtt számít egyezésnek.

## Melyik szintaxist keresd?

```sql
<elso_select> MINUS <masodik_select>
```

MINUS az elsőben maradó különböző sorokhoz, INTERSECT a közösekhez. A két oldalon az oszlopszám és az adattípuscsoport illeszkedjen. Az eredmény rendezését a végén add meg.

## Milyen eredményt vársz?

A bemenet 2, 2, 5 és 5, 7. A különbség az első irányban egyetlen 2, fordítva egyetlen 7. A metszet 5.

[Alapfogalmak és helyőrzők](../../LEKERDEZES/README.md)
