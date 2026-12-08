# Gyakorlat-20261129 (5) · Eljárás, előzmény, csomag és output

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Kövesd végig a módosított kulcsot az eredeti és a történeti táblában. A tesztfájlban különítsd el a hívás paramétereit és a megfigyelt kimenetet. [Kapcsolódó magyarázat](../../../TEMAK/PROGRAM/README.md)

- [00_sys.sql](00-sys-sql.md)
- [01_dog_manager.sql](01-dog-manager-sql.md)
- [02_add_vacc_type.prc](02-add-vacc-type-prc.md)
- [03_add_vacc_type_test.tst](03-add-vacc-type-test-tst.md)
- [04_dog_owner_hist.sql](04-dog-owner-hist-sql.md)
- [05_change_owner.prc](05-change-owner-prc.md)
- [06_pkg_my_package.pck](06-pkg-my-package-pck.md)
- [07_pkg_my_package_test.tst](07-pkg-my-package-test-tst.md)
- [08_all_dog_details.prc](08-all-dog-details-prc.md)
- [09_dbms_output.sql](09-dbms-output-sql.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Adja vissza az értéket, vagy írja ki?”

1. A függvény deklarált visszatérési típusát, az eljárás OUT paraméterét és a konzolos üzenetet jelöld három külön kimenetként.
2. OUT paraméterhez írható hívói változót adj. Kiírásnál nyisd meg a megfelelő kapcsolat outputját.
3. A hívás után olvasd vissza az eredményt onnan, ahová a feladat kéri. A megjelent üzenet önmagában nem igazolja, hogy az OUT érték beállt.

## Melyik változóban kapom meg az eredményt?

~~~sql
DECLARE
  PROCEDURE novel(p_alap IN NUMBER, p_dupla OUT NUMBER, p_osszeg IN OUT NUMBER) IS
  BEGIN
    p_dupla := 2*p_alap;
    p_osszeg := p_osszeg + p_dupla;
  END;
  d NUMBER;
  s NUMBER := 10;
BEGIN
  novel(3,d,s);
  DBMS_OUTPUT.PUT_LINE(d || ' / ' || s);
END;
/
~~~

6 / 16 jelenik meg. Az OUT és IN OUT helyére írható változót adj. Az IN OUT induló értékét a hívó állítja be.

---

[← 02_get_prev_date.fnc · olvasási útmutató](../04-gyakorlat-20261129-4-fuggvenyek-es-visszateresi-utak/02-get-prev-date-fnc.md) · [Következő → 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
