# Gyakorlat-20261129 (6) · Kurzorváltozatok, típus, BULK COLLECT

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A 04 jelű eljárás közvetlen FOR lekérdezéssel jár be, az 05 nevesített kurzoros FOR-ral, a 06 kézzel nyit és olvas. Hasonlítsd össze, ki zárja a kurzort. Az objektumlistás változatban a sor helyett példány kerül a gyűjteménybe. [Kapcsolódó magyarázat](../../../TEMAK/TIPUS/README.md)

- [00_sys.sql](00-sys-sql.md)
- [00_type_grant.sql](00-type-grant-sql.md)
- [01_get_last_modification.fnc](01-get-last-modification-fnc.md)
- [02_get_last_modification_v2.fnc](02-get-last-modification-v2-fnc.md)
- [03_for_loop.sql](03-for-loop-sql.md)
- [04_print_all_dogs.prc](04-print-all-dogs-prc.md)
- [05_print_all_dogs.prc](05-print-all-dogs-prc.md)
- [06_print_all_dogs.prc](06-print-all-dogs-prc.md)
- [07_ty_vacc_type.typ](07-ty-vacc-type-typ.md)
- [08_ty_vacc_type_l.tps](08-ty-vacc-type-l-tps.md)
- [09_bulk_collect.sql](09-bulk-collect-sql.md)
- [10_concat.sql](10-concat-sql.md)
- [11_single_type.sql](11-single-type-sql.md)
- [12_assoc_array.sql](12-assoc-array-sql.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy vagy több rekordot objektumlistában adj vissza.”

1. Határozd meg egyetlen elem típusát. Egy forrássor kerüljön egy megfelelő típusú listaelembe.
2. Üres eredményre külön írd fel, inicializált üres listát, NULL-t vagy jelzőelemet kérnek-e. A lista darabszáma ezt megkülönbözteti.
3. Próbálj két különböző mezőértékű rekordot. Ellenőrizd a lista hosszát, majd mindkét elem mezőit is.

**Hasonló művelet korábbi lapon:** [ZH2 / 2. Dolgozóhoz tartozó objektumlista](../../../GYAKORLAS/ZH/zh2/02-2-dolgozohoz-tartozo-objektumlista.md) · [ZH2-POT / 2. Hiányzó szülő és üres lista](../../../GYAKORLAS/ZH/zh2-pot/02-2-hianyzo-szulo-es-ures-lista.md).

## Sok találatot egyetlen PL/SQL-gyűjteménybe kérek

~~~sql
DECLARE
  TYPE szamlista IS TABLE OF NUMBER;
  t szamlista;
BEGIN
  SELECT LEVEL BULK COLLECT INTO t FROM dual CONNECT BY LEVEL <= 3;
  DBMS_OUTPUT.PUT_LINE(t.COUNT);
END;
/
~~~

Az elemszám 3. Többsoros SELECT INTO helyett a BULK COLLECT tölti fel a listát. Üres eredménykor az elemszám 0.

---

[← 09_dbms_output.sql · olvasási útmutató](../05-gyakorlat-20261129-5-eljaras-elozmeny-csomag-es-output/09-dbms-output-sql.md) · [Következő → 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/PROGRAM/peldak/kurzor.md)
