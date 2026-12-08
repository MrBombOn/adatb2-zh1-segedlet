# Gyakorlat-20261208 · A dátumos listázás decemberi csomagja

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Ugyanezt a feladattípust ellenőrizd nulla találattal is. A lista típusát és a benne tárolt objektum alakját a fordítás előtt kell létrehozni. Függőséget a USER_DEPENDENCIES nézetben vizsgálhatsz. [Kapcsolódó magyarázat](../../../TEMAK/TIPUS/PELDAK.md)

- [00_sys.sql](00-sys-sql.md)
- [01_list_dogs_by_birth_date.fnc](01-list-dogs-by-birth-date-fnc.md)
- [02_test_list_dogs_by_birth_date.tst](02-test-list-dogs-by-birth-date-tst.md)
- [03_dependencies.sql](03-dependencies-sql.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy vagy több rekordot objektumlistában adj vissza.”

1. Határozd meg egyetlen elem típusát. Egy forrássor kerüljön egy megfelelő típusú listaelembe.
2. Üres eredményre külön írd fel, inicializált üres listát, NULL-t vagy jelzőelemet kérnek-e. A lista darabszáma ezt megkülönbözteti.
3. Próbálj két különböző mezőértékű rekordot. Ellenőrizd a lista hosszát, majd mindkét elem mezőit is.

**Hasonló művelet korábbi lapon:** [ZH2 / 2. Dolgozóhoz tartozó objektumlista](../../../GYAKORLAS/ZH/zh2/02-2-dolgozohoz-tartozo-objektumlista.md) · [ZH2-POT / 2. Hiányzó szülő és üres lista](../../../GYAKORLAS/ZH/zh2-pot/02-2-hianyzo-szulo-es-ures-lista.md).

## Hogyan fogjam meg egy egész hónap utolsó másodpercét is?

~~~sql
WITH m(d) AS (
  SELECT DATE '2026-03-31' + 23/24 FROM dual UNION ALL
  SELECT DATE '2026-04-01' FROM dual
)
SELECT TO_CHAR(d,'YYYY-MM-DD HH24:MI') AS talalat FROM m
WHERE d >= DATE '2026-03-01' AND d < ADD_MONTHS(DATE '2026-03-01',1);
~~~

Egy sor, március 31. 23:00. A következő hónap kezdete kizáró felső határ. Ez működik akkor is, ha a naphoz idő tartozik.

---

[← 03_dependencies.sql · olvasási útmutató](../10-gyakorlat-20261129-10-opcionalis-szurok-es-fuggosegek/03-dependencies-sql.md) · [Következő → 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
