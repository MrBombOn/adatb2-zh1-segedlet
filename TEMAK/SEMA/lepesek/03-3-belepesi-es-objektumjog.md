# 3. Belépési és objektumjog

[Vissza a START döntési pontjához](../../../START/01-sema.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../peldak/sema.md)

```sql
GRANT <jogok> TO <nev>;
```

A <jogok> helyén vesszővel elválasztott jognevek állnak. CREATE SESSION a belépésé, CREATE TABLE a tábláé, CREATE VIEW a nézeté. A TO után ugyanaz az új felhasználó áll. A jogokat az előírt objektumok alapján válaszd.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az új felhasználó jelentkezzen be, és készítsen nézetet.”

1. Sorold fel az elvárt műveleteket. Belépéshez rendszerjog, idegen tábla olvasásához objektumjog lehet szükséges.
2. A rendszerjog neve után közvetlenül TO következik. Objektumjognál az ON után a konkrét objektum neve áll.
3. Az új felhasználóval próbáld a műveletet. A jogosultságot kiosztó admin sikeres SELECT-je ezt nem ellenőrzi.

---

[← 2. Táblatér és tárhely](02-2-tablater-es-tarhely.md) · [Következő → 4. Kapcsolatváltás és próba](04-4-kapcsolatvaltas-es-proba.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/sema.md)
