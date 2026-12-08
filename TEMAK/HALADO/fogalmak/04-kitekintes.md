# Kitekintés

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../../FOGALMAK/HALADO/README.md)

- **Speciális nézetek és táblák.** A materialized view tárolja az eredményt és frissítési szabálya lehet, például `BUILD IMMEDIATE REFRESH COMPLETE ON DEMAND`. A global temporary table definíciója állandó, adatai munkamenethez kötöttek. `ON COMMIT DELETE ROWS` a tranzakció végén ürít, `ON COMMIT PRESERVE ROWS` a session végéig tart. A külső tábla `ORGANIZATION EXTERNAL`, `TYPE ORACLE_LOADER`, `DEFAULT DIRECTORY`, `LOCATION` elemekkel szerveroldali fájlt olvas. Ehhez adatbázis DIRECTORY és megfelelő hozzáférés kell.
- **XML és NoSQL.** `XMLTYPE` XML-t ábrázol, `XMLTABLE` ismétlődő csomópontokból készít SQL-sorokat a `PASSING` és `COLUMNS` részekkel. A CLOB szöveges tároló. A 13. előadást a tantárgyleírás kitekintésként jelöli, a decemberi gyakorlatban XML/CLOB bónusz is szerepel. A dokumentum-, kulcs–érték-, oszlopcsalád- és gráf-adatbázis eltérő hozzáférési mintákra készül. A tanulásban az igazolt ZH-típusok után vedd elő.
- **Függőségek.** A `USER_DEPENDENCIES` megmutatja, mire támaszkodik egy objektum. Ha módosul a függőség, ellenőrizd a `USER_OBJECTS.STATUS` és `USER_ERRORS` értékeit, majd a függőségi sorrendben fordíts.

[Oracle 11gR2 PL/SQL Language Reference](https://docs.oracle.com/cd/E11882_01/appdev.112/e25519/toc.htm) · [Oracle 11gR2 DBMS_SCHEDULER](https://docs.oracle.com/cd/E11882_01/appdev.112/e40758/d_sched.htm)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Meddig marad meg az eredmény?”

1. Különítsd el a nézet definícióját, az ideiglenes táblában tárolt adatot és a materializált eredményt.
2. Válassz egyetlen próbasort, és írd fel, commit vagy frissítés után milyen változást vársz.
3. Nyiss külön kapcsolatot, és vizsgáld meg külön az objektum láthatóságát és a benne elérhető sorokat.

---

[← Ütemezés](03-utemezes.md) · [Következő → Oracle 11g példatár · csillagászati megfigyelések](../../../GYAKORLAS/kozos-pelda.md) · [Elakadtam](../../HIBAKERESO/README.md)
