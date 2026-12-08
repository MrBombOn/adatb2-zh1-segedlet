# 01_sys_grant.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (9) · Scheduler és dinamikus kurzorok

Hasonlítsd össze a natív REF CURSOR, az EXECUTE IMMEDIATE és a DBMS_SQL életciklusát. A DBMS_SQL.DEFINE_COLUMN az eredmény helyét és típusát készíti elő, a COLUMN_VALUE a FETCH után olvassa ki az adott oszlopot. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#dinamikus)

## Mit keress a saját példányodban?

Azonosítsd a deklarált típust vagy a hívott programegységet. Nézd meg a fájl előfeltételeit és a létrejövő objektumot a csomag többi fájljában.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az új felhasználó jelentkezzen be, és készítsen nézetet.”

1. Sorold fel az elvárt műveleteket. Belépéshez rendszerjog, idegen tábla olvasásához objektumjog lehet szükséges.
2. A rendszerjog neve után közvetlenül TO következik. Objektumjognál az ON után a konkrét objektum neve áll.
3. Az új felhasználóval próbáld a műveletet. A jogosultságot kiosztó admin sikeres SELECT-je ezt nem ellenőrzi.

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `GRANT` – jogok kiosztása.

---

[← 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Következő → 02_job.sql · olvasási útmutató](02-job-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
