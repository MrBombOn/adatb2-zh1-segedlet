# Ideiglenes munkatábla élettartama

[Kezdőlap](../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

Válaszd külön a tábla definícióját és az aktuális munkamenet által betöltött sorokat. Döntsd el, hogy egy commit után is szükség van-e rájuk.

## Melyik szintaxist keresd?

```sql
ON COMMIT PRESERVE ROWS
```

A global temporary table ezen változatánál a saját session adatai commit után is megmaradnak a session végéig. ON COMMIT DELETE ROWS esetén a commit üríti a tranzakcióhoz tartozó adatokat. Egy másik session ugyanazt a definíciót látja, de saját adathalmazt használ.

## Milyen eredményt vársz?

A kapcsolat beszúr két sort és commitol. Ugyanott a választott opciótól függően 2 vagy 0 sor marad. B üresen indul akkor is, ha A még nyitva van.

[Alapfogalmak és helyőrzők](../../TABLA/README.md)
