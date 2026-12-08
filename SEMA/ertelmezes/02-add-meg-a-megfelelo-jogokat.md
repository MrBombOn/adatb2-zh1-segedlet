# „Add meg a megfelelő jogokat”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Olvasd végig a későbbi feladatokat is. A belépés, táblalétrehozás és nézetlétrehozás három külön képesség. A tárhelykorlát szintén külön kérdés.

```sql
GRANT <rendszerjog> TO <felhasznalo>
```

**A kódrészlet olvasása.** A TO után a kedvezményezett neve áll. Ha a következő lépés nézet létrehozása saját táblák felett, a keresett jog CREATE VIEW. Táblához CREATE TABLE és a kijelölt táblatéren megfelelő kvóta kell.

**Próbáld ki.** Sikeres bejelentkezés után is kaphatsz tárhelyhibát az első beszúrásnál. ORA-01950 esetén az üzenetben szereplő táblateret és a felhasználó kvótáját vizsgáld.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az új felhasználó jelentkezzen be, és készítsen nézetet.”

1. Sorold fel az elvárt műveleteket. Belépéshez rendszerjog, idegen tábla olvasásához objektumjog lehet szükséges.
2. A rendszerjog neve után közvetlenül TO következik. Objektumjognál az ON után a konkrét objektum neve áll.
3. Az új felhasználóval próbáld a műveletet. A jogosultságot kiosztó admin sikeres SELECT-je ezt nem ellenőrzi.
