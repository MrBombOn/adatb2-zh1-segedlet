# Gyakorlat-20261129 (1) · SELECT és induló DML/DDL

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Olvasd szét az adatdefiníciót és az adatváltoztatást. UPDATE előtt azonos feltételű SELECT mutassa meg a célkulcsokat. DDL-t ne tegyél visszagörgetésre épülő DML-próba közepére. [Kapcsolódó magyarázat](../../../TEMAK/ADAT/PELDAK.md)

- [001_sys.sql](001-sys-sql.md)
- [002_dog_manager.sql](002-dog-manager-sql.md)
- [003_selects.sql](003-selects-sql.md)
- [004_dml_ddl_indulo.sql](004-dml-ddl-indulo-sql.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik adat teljesíti az összetett feltételt?”

1. Bontsd a feltételt külön elemi kérdésekre, és írd fel, AND vagy OR köti-e össze őket.
2. Válassz olyan bemenetet, amelynél csak az első kérdés igaz, majd olyat, amelynél csak a második. Így látható, szükség van-e zárójelre.
3. Küszöbnél teszteld a pontos egyenlőséget, hiányzó adatnál pedig a NULL esetét. A WHERE csak igaz eredménynél tartja meg a sort.

## Csoportot vagy egyedi sort kell szűrnöm?

~~~sql
WITH mintak (kod,n) AS (
  SELECT 'A',2 FROM dual UNION ALL SELECT 'A',5 FROM dual
  UNION ALL SELECT 'B',0 FROM dual
)
SELECT kod, COUNT(*) AS db, SUM(n) AS osszeg,
       LISTAGG(TO_CHAR(n), ', ') WITHIN GROUP (ORDER BY n) AS lista
FROM mintak WHERE n > 0 GROUP BY kod HAVING COUNT(*) >= 2;
~~~

A WHERE után két A sor marad, a HAVING megőrzi a két tagú csoportot. Az eredmény A, 2, 7 és a „2, 5” lista. Ha a 0 értéknek is részt kell vennie, először a WHERE feltételt vizsgáld felül.

---

[← 005_selects.sql · olvasási útmutató](../01-gyakorlat-20261129-alapmodell-es-beszuras/005-selects-sql.md) · [Következő → 001_sys.sql · olvasási útmutató](001-sys-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
