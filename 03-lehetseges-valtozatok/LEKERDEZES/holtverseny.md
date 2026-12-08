# Minden első helyezett egy csoportban

[Kezdőlap](../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

A feladat több nyertest is megenged. Különítsd el az egyetlen győztest és az azonos értéken végző összes győztest.

## Melyik szintaxist keresd?

```sql
DENSE_RANK() OVER (PARTITION BY <csoport> ORDER BY <pont> DESC)
```

A rangsort egy belső lekérdezésben képezd, a rangra egy külső szinten szűrj. Az érték szerinti holtversenyt felbontaná, ha egyedi kulcsot is betennél a rangképzés ORDER BY részébe. Az eredmény megjelenítési sorrendjét külön szabályozhatod.

## Milyen eredményt vársz?

Pontok: 9, 9, 7. A rangok 1, 1, 2. Első helyre két sort várj. Ha a követelmény egyetlen nyertest kér, akkor kell előre meghatározott döntetlenfeloldás.

[Alapfogalmak és helyőrzők](../../LEKERDEZES/README.md)
