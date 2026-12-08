# Minden első helyezett egy csoportban

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

A feladat több nyertest is megenged. Különítsd el az egyetlen győztest és az azonos értéken végző összes győztest.

## Melyik szintaxist keresd?

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../GYAKORLAS/kozos-pelda.md)

```sql
DENSE_RANK() OVER (PARTITION BY <csoport> ORDER BY <pont> DESC)
```

A rangsort egy belső lekérdezésben képezd, a rangra egy külső szinten szűrj. Az érték szerinti holtversenyt felbontaná, ha egyedi kulcsot is betennél a rangképzés ORDER BY részébe. Az eredmény megjelenítési sorrendjét külön szabályozhatod.

## Milyen eredményt vársz?

Pontok: 9, 9, 7. A rangok 1, 1, 2. Első helyre két sort várj. Ha a követelmény egyetlen nyertest kér, akkor kell előre meghatározott döntetlenfeloldás.

[Alapfogalmak és helyőrzők](../README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Minden tétel mellett legyen meg a saját csoporton belüli helye.”

1. Külön jelöld a partíciókulcsot és a sorrendet. A sorrendbe csak olyan másodlagos kulcsot tegyél, amely a kért holtversenyt megőrzi vagy a kért módon feloldja.
2. Két azonos pontszámnál dönts, hogy külön sorszámot vagy azonos helyezést kér a mondat.
3. Indíts egy második csoportot. Az első sorszám ott ismét 1 legyen, az eredeti tételek darabszáma maradjon változatlan.

---

[← LEKERDEZES · további változatok](README.md) · [Következő → Csak azok, akikhez egyetlen megfelelő esemény sem tartozik](nincs-kapcsolat.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
