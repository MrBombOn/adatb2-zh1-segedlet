# „Hozd létre, és ebben dolgozz tovább”

[Vissza a START döntési pontjához](../../../START/01-sema.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

A mondat két műveletet kér. Az első a felhasználó létrehozása a szükséges jogú kapcsolatból. A második egy új bejelentkezés a megadott adatbázishoz. Egy már nyitott SQL Window továbbra is a saját kapcsolatát használja.

```sql
SELECT USER FROM dual;
```

**A kódrészlet olvasása.** A USER a bejelentkezett felhasználó neve. A dual egyetlen sort ad, ezért az eredmény könnyen leolvasható. Ha MUHELY a gyakorlatban választott név, akkor ezt várd az új ablakban.

**Próbáld ki.** Az adminablakban sikerül a létrehozás, de az új táblát még ugyanott hozod létre. Az új kapcsolat USER_TABLES listájából ezért hiányzik a tábla.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Készíts külön munkaterületet a tábláknak.”

1. Válaszd ki a feladatban megnevezett adatbázist és a létrehozásra jogosult kapcsolatot.
2. Írd külön sorba a séma nevét és a bejelentkezési adatot. A CREATE USER után az előbbi kerül, az IDENTIFIED BY után az utóbbi.
3. Az új kapcsolat nevében futtasd a `SELECT USER FROM dual` próbát. Ha még a régi név jön vissza, másik ablakban vagy.

**Hasonló művelet korábbi lapon:** [ZH1 / 1. Saját séma](../../../GYAKORLAS/ZH/zh1/01-1-sajat-sema.md).

---

[← Séma és jogosultság · feladatmondatok példákkal](README.md) · [Következő → „Add meg a megfelelő jogokat”](02-add-meg-a-megfelelo-jogokat.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/sema.md)
