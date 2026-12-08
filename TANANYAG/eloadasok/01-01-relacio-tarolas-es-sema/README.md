# 01. Reláció, tárolás és séma

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Különítsd el az adatbázist, az instance-t, a felhasználót, a táblateret és a táblát. A táblatér logikai tároló, az adatfájl fizikai állomány. Új tábla és új felhasználó létrehozása külön művelet. [Kapcsolódó magyarázat](../../../TEMAK/SEMA/README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Készíts külön munkaterületet a tábláknak.”

1. Válaszd ki a feladatban megnevezett adatbázist és a létrehozásra jogosult kapcsolatot.
2. Írd külön sorba a séma nevét és a bejelentkezési adatot. A CREATE USER után az előbbi kerül, az IDENTIFIED BY után az utóbbi.
3. Az új kapcsolat nevében futtasd a `SELECT USER FROM dual` próbát. Ha még a régi név jön vissza, másik ablakban vagy.

**Hasonló művelet korábbi lapon:** [ZH1 / 1. Saját séma](../../../GYAKORLAS/ZH/zh1/01-1-sajat-sema.md).

## Honnan tudom, melyik mező az azonosító?

~~~sql
SELECT c.table_name, c.constraint_name, k.column_name, k.position
FROM user_constraints c JOIN user_cons_columns k
  ON k.constraint_name = c.constraint_name
WHERE c.constraint_type = 'P'
ORDER BY c.table_name, k.position;
~~~

Minden kulcsoszlop külön sor. Azonos szabálynév több pozícióval összetett kulcsot jelöl. Üres sémában az üres eredmény helyes.

---

[← 00. Bevezetés és Oracle a gyakorlatban](../00-00-bevezetes-es-oracle-a-gyakorlatban/README.md) · [Következő → 02. SQL, modell és normalizálás](../02-02-sql-modell-es-normalizalas/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/SEMA/peldak/sema.md)
