# Gyakorlat-20261129 (3) · Nézet és módosítás

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A nézet eredménye változhat az alaptábla adatainak módosításakor. Módosítás előtt és után ugyanazzal a lekérdezéssel olvasd ki ugyanazt a kulcsot. [Kapcsolódó magyarázat](../../../TEMAK/LEKERDEZES/README.md)

- [00_sys.sql](00-sys-sql.md)
- [01_dog_manager.sql](01-dog-manager-sql.md)
- [02_view.sql](02-view-sql.md)
- [03_dog_manager_update.sql](03-dog-manager-update-sql.md)
- [04_select_view.sql](04-select-view-sql.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „A lekérdezés legyen újra használható nézetként.”

1. Előbb külön futtasd a nézetbe szánt SELECT-et. Nevezd el a számított kimeneti oszlopokat.
2. Készítsd el a nézetet, majd a nézet nevéből indított olvasással próbáld. A végeredmény megjelenítési sorrendjét a használó lekérdezésben add meg.
3. Ugyanabban a munkamenetben változtass egy próbaalapsort és olvasd vissza a normál nézetet. A várt változásnak látszania kell.

## Hogyan választom ki a rendezett első sort 11g-ben?

~~~sql
WITH m (id, pont) AS (
  SELECT 1,9 FROM dual UNION ALL SELECT 2,14 FROM dual UNION ALL SELECT 3,14 FROM dual
)
SELECT id,pont FROM (SELECT id,pont FROM m ORDER BY pont DESC,id)
WHERE ROWNUM = 1;
~~~

A 2-es ID nyer. Az azonos pontú 3-as akkor is kellene, ha minden első helyezettet kérnek. Akkor DENSE_RANK() OVER (ORDER BY pont DESC) legyen a belső lekérdezésben, és a külsőben szűrj az 1-es rangra.

---

[← 004_dml_ddl_indulo.sql · olvasási útmutató](../02-gyakorlat-20261129-1-select-es-indulo-dml-ddl/004-dml-ddl-indulo-sql.md) · [Következő → 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/LEKERDEZES/peldak/nezet.md)
