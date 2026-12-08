# 1. Felhasználó létrehozása

[Vissza a START döntési pontjához](../../../START/01-sema.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../peldak/sema.md)

```sql
CREATE USER <nev> IDENTIFIED BY <jelszo>;
```

A <nev> a feladatban kért sémanév. A <jelszo> a hozzá tartozó jelszó. A két helyre külön érték kerül. Egyszerű, idézőjel nélküli névre saját példa a MUHELY. A jelszó kis- és nagybetűi számítanak.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Készíts külön munkaterületet a tábláknak.”

1. Válaszd ki a feladatban megnevezett adatbázist és a létrehozásra jogosult kapcsolatot.
2. Írd külön sorba a séma nevét és a bejelentkezési adatot. A CREATE USER után az előbbi kerül, az IDENTIFIED BY után az utóbbi.
3. Az új kapcsolat nevében futtasd a `SELECT USER FROM dual` próbát. Ha még a régi név jön vissza, másik ablakban vagy.

**Hasonló művelet korábbi lapon:** [ZH1 / 1. Saját séma](../../../GYAKORLAS/ZH/zh1/01-1-sajat-sema.md).

---

[← Séma és belépés](README.md) · [Következő → 2. Táblatér és tárhely](02-2-tablater-es-tarhely.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/sema.md)
