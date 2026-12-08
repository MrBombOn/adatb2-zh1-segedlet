# 3. Belépési és objektumjog

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../PELDATAR/sema.md)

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

[← 2. Táblatér és tárhely](02-2-tablater-es-tarhely.md) · [Következő → 4. Kapcsolatváltás és próba](04-4-kapcsolatvaltas-es-proba.md) · [Elakadtam](../../HIBAKERESO.md) · [Gyakorlópélda](../../PELDATAR/sema.md)
