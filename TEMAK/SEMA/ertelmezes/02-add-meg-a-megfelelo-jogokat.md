# „Add meg a megfelelő jogokat”

[Vissza a START döntési pontjához](../../../START/01-sema.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Olvasd végig a későbbi feladatokat is. A belépés, táblalétrehozás és nézetlétrehozás három külön képesség. A tárhelykorlát szintén külön kérdés.

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../peldak/sema.md)

```sql
GRANT <rendszerjog> TO <felhasznalo>;
```

**A kódrészlet olvasása.** A TO után a kedvezményezett neve áll. Ha a következő lépés nézet létrehozása saját táblák felett, a keresett jog CREATE VIEW. Táblához CREATE TABLE és a kijelölt táblatéren megfelelő kvóta kell.

**Próbáld ki.** Sikeres bejelentkezés után is kaphatsz tárhelyhibát az első beszúrásnál. ORA-01950 esetén az üzenetben szereplő táblateret és a felhasználó kvótáját vizsgáld.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az új felhasználó jelentkezzen be, és készítsen nézetet.”

1. Sorold fel az elvárt műveleteket. Belépéshez rendszerjog, idegen tábla olvasásához objektumjog lehet szükséges.
2. A rendszerjog neve után közvetlenül TO következik. Objektumjognál az ON után a konkrét objektum neve áll.
3. Az új felhasználóval próbáld a műveletet. A jogosultságot kiosztó admin sikeres SELECT-je ezt nem ellenőrzi.

---

[← „Hozd létre, és ebben dolgozz tovább”](01-hozd-letre-es-ebben-dolgozz-tovabb.md) · [Következő → „Ha már létezik” vagy „bármennyiszer futtatható”](03-ha-mar-letezik-vagy-barmennyiszer-futtathato.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/sema.md)
