# Séma és belépés

[Behelyettesítési példák adattípus és szintaktikai hely szerint](../BEHELYETTESITES.md)

[Kezdőlap](../README.md) · [Feladatmondatok](../FELISMERES.md) · [Korábbi feladatsorok](../ZH/README.md)

**Ha ilyesmit olvasol:** Hozz létre egy sémát; a további munkát abban végezd.

Adminisztrátori kapcsolatban nyiss SQL Window-t. Először ellenőrizd az ablak felhasználóját. A létrehozás és az új felhasználóval való belépés két külön lépés.

[Feladatmondatok részletes levezetése és próbák](PELDAK.md)

## Ugrás a szükséges lépéshez

- [Felhasználó létrehozása](#lepes-1)
- [Táblatér és tárhely](#lepes-2)
- [Belépési és objektumjog](#lepes-3)
- [Kapcsolatváltás és próba](#lepes-4)
- [Ismételhető előkészítés](#lepes-5)

<a id="lepes-1"></a>

## 1. Felhasználó létrehozása

```sql
CREATE USER <nev> IDENTIFIED BY <jelszo>
```

A <nev> a feladatban kért sémanév. A <jelszo> a hozzá tartozó jelszó. A két helyre külön érték kerül. Egyszerű, idézőjel nélküli névre saját példa a MUHELY. A jelszó kis- és nagybetűi számítanak.

<a id="lepes-2"></a>

## 2. Táblatér és tárhely

```sql
DEFAULT TABLESPACE <tablater>
QUOTA <meret> ON <tablater>
```

A CREATE USER végéhez kapcsolható részek. A táblatér már létező tároló neve. A méret például 10M. Ha a laborgép táblatere USERS, a név helyére USERS kerül. Táblatérhibánál ellenőrizd a környezetben megadott nevet.

<a id="lepes-3"></a>

## 3. Belépési és objektumjog

```sql
GRANT <jogok> TO <nev>
```

A <jogok> helyén vesszővel elválasztott jognevek állnak. CREATE SESSION a belépésé, CREATE TABLE a tábláé, CREATE VIEW a nézeté. A TO után ugyanaz az új felhasználó áll. A jogokat az előírt objektumok alapján válaszd.

<a id="lepes-4"></a>

## 4. Kapcsolatváltás és próba

```sql
SELECT USER FROM dual
```

Nyiss új kapcsolatot az új névvel és jelszóval, ugyanahhoz az adatbázishoz. File → New → SQL Window, írd be a lekérdezést, majd Execute vagy F8. Az egyetlen eredménysorban az új névnek kell állnia. A nyitva maradt adminablak továbbra is az admin nevében fut.

<a id="lepes-5"></a>

## 5. Ismételhető előkészítés

```sql
PRAGMA EXCEPTION_INIT(<kivetel>, -1918);
```

Csak külön kért törlésnél, eldobható gyakorlósémában használd. Admin kapcsolatban ellenőrizd a célnevet. A hiányzó felhasználó hibáját nevesített kivételhez lehet kötni. Egyéb hiba állítsa meg a folyamatot. A DROP USER ... CASCADE a séma objektumait is törli.
