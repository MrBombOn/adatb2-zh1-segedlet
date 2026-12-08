# Dinamikus SQL

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../../FOGALMAK/HALADO/README.md)

Statikus SQL-t válassz, ha fordításkor ismert a szerkezet és a feladat ezt megengedi. Egy ismert alakú dinamikus sorhoz `EXECUTE IMMEDIATE v_sql INTO v_ertek USING p_ertek;`. DML-hez `EXECUTE IMMEDIATE v_sql USING p_ertek;`. A SQL-sztring végére ne tegyél pontosvesszőt egyetlen SQL utasításnál. Táblanevet és oszlopnevet nem lehet értékbinddal megadni. A megengedett azonosítókat előre meghatározott listából válaszd.

**Több sor ismert oszlopokkal.** Deklarálj `SYS_REFCURSOR` változót és a select-listához illeszkedő változókat. Egy személyre szabható műveletsorrend:

A megnyitás alakja `OPEN <kurzor> FOR <sql_szöveg> USING <értékek>;`. Egy sor olvasása `FETCH <kurzor> INTO <változók>;`. A kilépési feltételt közvetlenül a beolvasás után ellenőrizd.

Kivételágban `IF v_cur%ISOPEN THEN CLOSE v_cur; END IF;`, majd a feladat szerinti hibajelzés vagy `RAISE;`. A FETCH utáni kilépés a feldolgozás előtt legyen. Dinamikus SQL-ben az értékbindok sorrendje a helyőrzők megjelenési sorrendjét követi. Kis, ismert alakú eredményhez használható még az `EXECUTE IMMEDIATE ... BULK COLLECT INTO ... USING ...`.

**Változó oszlopszerkezet.** `DBMS_SQL.OPEN_CURSOR` → `PARSE` → `BIND_VARIABLE` → szükség esetén `DESCRIBE_COLUMNS` → `DEFINE_COLUMN` → `EXECUTE` → amíg `FETCH_ROWS > 0`, `COLUMN_VALUE` → `CLOSE_CURSOR`. A `DEFINE_COLUMN` és `COLUMN_VALUE` típusát egyeztesd. Kivételnél csak a megnyitott kurzort zárd, majd add tovább a hibát. Tesztbe tegyél aposztrófot tartalmazó bindértéket, nulla, egy és több találatot.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az értéket futáskor add át.”

1. Készíts két rövid listát. Az elsőben a bindhelyekhez tartozó bemenetek, a másodikban a SELECT oszlopaihoz tartozó célváltozók legyenek.
2. Paraméterként add át az értékeket. Oszlop- vagy táblanevet az ellenőrzött szerkezetből válassz, mivel értékbind erre nem alkalmas.
3. Próbálj üres eredményt és aposztrófot tartalmazó keresett szöveget. A sikeres és hibás futások után vizsgáld a kurzor lezárását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 4. Dinamikus lekérdezés két bemenettel](../../../GYAKORLAS/ZH/proba3/04-4-dinamikus-lekerdezes-ket-bemenettel.md).

---

[← Triggerek és zárolás](01-triggerek-es-zarolas.md) · [Következő → Ütemezés](03-utemezes.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kereso.md)
