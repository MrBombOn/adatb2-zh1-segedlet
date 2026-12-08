# 01. Reláció, tárolás és séma

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Különítsd el az adatbázist, az instance-t, a felhasználót, a táblateret és a táblát. A táblatér logikai tároló, az adatfájl fizikai állomány. Új tábla és új felhasználó létrehozása külön művelet. [Kapcsolódó magyarázat](../../../SEMA/README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Készíts külön munkaterületet a tábláknak.”

1. Válaszd ki a feladatban megnevezett adatbázist és a létrehozásra jogosult kapcsolatot.
2. Írd külön sorba a séma nevét és a bejelentkezési adatot. A CREATE USER után az előbbi kerül, az IDENTIFIED BY után az utóbbi.
3. Az új kapcsolat nevében futtasd a `SELECT USER FROM dual` próbát. Ha még a régi név jön vissza, másik ablakban vagy.

**Hasonló művelet korábbi lapon:** [ZH1 / 1. Saját séma](../../../ZH/zh1/01-1-sajat-sema.md).
