# Gyakorlat-20261129 (1) · SELECT és induló DML/DDL

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Olvasd szét az adatdefiníciót és az adatváltoztatást. UPDATE előtt azonos feltételű SELECT mutassa meg a célkulcsokat. DDL-t ne tegyél visszagörgetésre épülő DML-próba közepére. [Kapcsolódó magyarázat](../../../ADAT/PELDAK.md)

- [001_sys.sql](001-sys-sql.md)
- [002_dog_manager.sql](002-dog-manager-sql.md)
- [003_selects.sql](003-selects-sql.md)
- [004_dml_ddl_indulo.sql](004-dml-ddl-indulo-sql.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik adat teljesíti az összetett feltételt?”

1. Bontsd a feltételt külön elemi kérdésekre, és írd fel, AND vagy OR köti-e össze őket.
2. Válassz olyan bemenetet, amelynél csak az első kérdés igaz, majd olyat, amelynél csak a második. Így látható, szükség van-e zárójelre.
3. Küszöbnél teszteld a pontos egyenlőséget, hiányzó adatnál pedig a NULL esetét. A WHERE csak igaz eredménynél tartja meg a sort.
