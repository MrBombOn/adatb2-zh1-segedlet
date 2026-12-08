# 1. Saját séma

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Határozd meg a feladatból az új felhasználó nevét. Az adminisztrátori kapcsolat hozza létre és adja meg a későbbi feladatokhoz szükséges jogokat. Ezután külön ablakban lépj be az új névvel.

**Szintaktikai kapaszkodó**

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../../TEMAK/SEMA/peldak/sema.md)

```sql
CREATE USER <nev> IDENTIFIED BY <jelszo>;
```

A <nev> a feladatban kért sémanév. A <jelszo> a hozzá tartozó jelszó. A két helyre külön érték kerül. Egyszerű, idézőjel nélküli névre saját példa a MUHELY. A jelszó kis- és nagybetűi számítanak.

**Önellenőrzés.** Egyetlen eredménysorban olvasd vissza a kapcsolat felhasználóját. Ha még az admin neve látható, válts kapcsolatot a táblák létrehozása előtt.

[Részletesen: Felhasználó létrehozása](../../../TEMAK/SEMA/README.md#lepes-1) · [Értelmezési példa: „Hozd létre, és ebben dolgozz tovább”](../../../TEMAK/SEMA/PELDAK.md#pelda-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Készíts külön munkaterületet a tábláknak.”

1. Válaszd ki a feladatban megnevezett adatbázist és a létrehozásra jogosult kapcsolatot.
2. Írd külön sorba a séma nevét és a bejelentkezési adatot. A CREATE USER után az előbbi kerül, az IDENTIFIED BY után az utóbbi.
3. Az új kapcsolat nevében futtasd a `SELECT USER FROM dual` próbát. Ha még a régi név jön vissza, másik ablakban vagy.

---

[← ZH1 · alap SQL](README.md) · [Következő → 2. Két összefüggő tábla](02-2-ket-osszefuggo-tabla.md) · [Következő → 2. Két összefüggő tábla](02-2-ket-osszefuggo-tabla.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/SEMA/peldak/sema.md)
