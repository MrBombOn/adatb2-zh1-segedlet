# Gyakorlat-20261208 (1) · Oszlopstatisztika, kollekció, XML/CLOB és paraméterátadás

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Oszloponként számolt COUNT(oszlop) kihagyja a NULL-t. A FIRST/NEXT és EXISTS törölt indexeknél is használható. CLOB-nál külön próba a hossz, részszöveg és keresési pozíció. IN OUT esetén figyeld meg a hívó változóját sikeres visszatérés után. [Kapcsolódó magyarázat](../../../TEMAK/FOGALMAK/behelyettesites.md#program)

- [00_sys.sql](00-sys-sql.md)
- [01_dependencies.sql](01-dependencies-sql.md)
- [02_dog_manager_col_stats.sql](02-dog-manager-col-stats-sql.md)
- [03_ty_vacc_type_l.tps](03-ty-vacc-type-l-tps.md)
- [04_collections.sql](04-collections-sql.md)
- [05_xml_clob_complex_bonus.sql](05-xml-clob-complex-bonus-sql.md)
- [06_reference_vs_value.sql](06-reference-vs-value-sql.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Nagy szövegben keress, vagy csak egy részét jelenítsd meg.”

1. Döntsd el, hogy a kimenet hossz, kezdőpozíció vagy maga a részszöveg. Ezek három különböző típusú kérés.
2. A DBMS_LOB.SUBSTR argumentumainál a kért hossz megelőzi az 1-től induló pozíciót. CLOB-nál karakterekben gondolkozz.
3. Az ABCDEF mintából a negyedik karaktertől kért kettő DE. Próbálj a szöveg végénél induló olvasást is.

## Hosszú szövegben pozíció, hossz vagy részlet kell?

~~~sql
WITH m AS (SELECT TO_CLOB('ABCDEF') AS szoveg FROM dual)
SELECT DBMS_LOB.GETLENGTH(szoveg) AS hossz,
       DBMS_LOB.INSTR(szoveg,'DE') AS pozicio,
       DBMS_LOB.SUBSTR(szoveg,2,4) AS reszlet FROM m;
~~~

6, 4 és DE az eredmény. A SUBSTR második argumentuma a hossz, a harmadik az egytől számozott kezdőpozíció. Az INSTR 0-t ad, ha nincs találat.

---

[← 03_dependencies.sql · olvasási útmutató](../11-gyakorlat-20261208-a-datumos-listazas-decemberi-csomagja/03-dependencies-sql.md) · [Következő → 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
