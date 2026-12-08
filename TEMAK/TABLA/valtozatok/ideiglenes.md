# Ideiglenes munkatábla élettartama

[Vissza a START döntési pontjához](../../../START/02-tabla.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

Válaszd külön a tábla definícióját és az aktuális munkamenet által betöltött sorokat. Döntsd el, hogy egy commit után is szükség van-e rájuk.

## Melyik szintaxist keresd?

**Ideiglenes tábla tárolási záradéka.**

```sql
ON COMMIT PRESERVE ROWS
```

A global temporary table ezen változatánál a saját session adatai commit után is megmaradnak a session végéig. ON COMMIT DELETE ROWS esetén a commit üríti a tranzakcióhoz tartozó adatokat. Egy másik session ugyanazt a definíciót látja, de saját adathalmazt használ.

## Milyen eredményt vársz?

A kapcsolat beszúr két sort és commitol. Ugyanott a választott opciótól függően 2 vagy 0 sor marad. B üresen indul akkor is, ha A még nyitva van.

[Alapfogalmak és helyőrzők](../README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „A köztes sorok csak a feldolgozás alatt éljenek.”

1. Válassz munkamenethez vagy tranzakcióhoz kötött élettartamot a feladat elvárt viselkedése alapján.
2. Ugyanabban a kapcsolatban commit előtt és után is számold meg a saját sorokat.
3. Új kapcsolatban is ellenőrizd a táblát. A definíció közös, az ideiglenes sorok a saját munkamenethez tartoznak.

---

[← TABLA · további változatok](README.md) · [Következő → 1 · A rajztól a működő idegen kulcsig](../peldak/kulcs.md) · [Elakadtam](../../HIBAKERESO/README.md)
