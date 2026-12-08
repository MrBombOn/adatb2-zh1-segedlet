# 01_sys_grant_to_dog_manager.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (8) · Kulcsgenerálás, naplózás és kivételek

Kövesd az eseményláncot a beszúrástól a triggeren keresztül a naplóig. Kísérletként írd fel, rollback után melyik változás maradhat meg, ha a napló autonóm tranzakcióban készült. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#hibak)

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

[← 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Következő → 02_dog_seq.sql · olvasási útmutató](02-dog-seq-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
