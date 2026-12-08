# 00. Bevezetés és Oracle a gyakorlatban

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A kliens kapcsolatot nyit, az adatbázis tárolja az objektumokat. A céges és technológiai bevezetés után a gyakorlásban azt ellenőrizd, mely adatbázisban és felhasználóval dolgozol. [Kapcsolódó magyarázat](../../../TEMAK/SEMA/kliens.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „A továbbiakat a létrehozott sémában végezd.”

1. Nyiss új kapcsolatot és ellenőrizd a szolgáltatást, majd az aktív ablak felhasználóját.
2. Nyisd meg a saját táblák listáját. A USER_TABLES az aktuális felhasználóra vonatkozik.
3. Ha az új ablakban hiányzik a tábla, nézd meg, melyik kapcsolatból futott a létrehozó utasítás.

## Melyik adatbázisban fut a parancsom?

~~~sql
SELECT USER AS nev, SYS_CONTEXT('USERENV','DB_NAME') AS adatbazis,
       SYS_CONTEXT('USERENV','CURRENT_SCHEMA') AS sema FROM dual;
~~~

Egy sort kapsz. A belépett felhasználó, az adatbázis és az aktuális séma három külön információ. Ugyanezt futtasd le kapcsolatváltás után is.

---

[← Előadások](../README.md) · [Következő → 01. Reláció, tárolás és séma](../01-01-relacio-tarolas-es-sema/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
