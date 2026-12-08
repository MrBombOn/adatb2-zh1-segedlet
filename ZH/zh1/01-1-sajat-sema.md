# 1. Saját séma

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Határozd meg a feladatból az új felhasználó nevét. Az adminisztrátori kapcsolat hozza létre és adja meg a későbbi feladatokhoz szükséges jogokat. Ezután külön ablakban lépj be az új névvel.

**Szintaktikai kapaszkodó**

```sql
CREATE USER <nev> IDENTIFIED BY <jelszo>
```

A <nev> a feladatban kért sémanév. A <jelszo> a hozzá tartozó jelszó. A két helyre külön érték kerül. Egyszerű, idézőjel nélküli névre saját példa a MUHELY. A jelszó kis- és nagybetűi számítanak.

**Önellenőrzés.** Egyetlen eredménysorban olvasd vissza a kapcsolat felhasználóját. Ha még az admin neve látható, válts kapcsolatot a táblák létrehozása előtt.

[Részletesen: Felhasználó létrehozása](../../SEMA/README.md#lepes-1) · [Értelmezési példa: „Hozd létre, és ebben dolgozz tovább”](../../SEMA/PELDAK.md#pelda-1)
