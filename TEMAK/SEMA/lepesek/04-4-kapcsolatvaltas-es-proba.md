# 4. Kapcsolatváltás és próba

[Vissza a START döntési pontjához](../../../START/01-sema.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

```sql
SELECT USER FROM dual;
```

Nyiss új kapcsolatot az új névvel és jelszóval, ugyanahhoz az adatbázishoz. File → New → SQL Window, írd be a lekérdezést, majd Execute vagy F8. Az egyetlen eredménysorban az új névnek kell állnia. A nyitva maradt adminablak továbbra is az admin nevében fut.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „A továbbiakat a létrehozott sémában végezd.”

1. Nyiss új kapcsolatot és ellenőrizd a szolgáltatást, majd az aktív ablak felhasználóját.
2. Nyisd meg a saját táblák listáját. A USER_TABLES az aktuális felhasználóra vonatkozik.
3. Ha az új ablakban hiányzik a tábla, nézd meg, melyik kapcsolatból futott a létrehozó utasítás.

---

[← 3. Belépési és objektumjog](03-3-belepesi-es-objektumjog.md) · [Következő → 5. Ismételhető előkészítés](05-5-ismetelheto-elokeszites.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/sema.md)
