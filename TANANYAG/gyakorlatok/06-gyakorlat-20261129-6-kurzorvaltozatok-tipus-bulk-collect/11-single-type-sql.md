# 11_single_type.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (6) · Kurzorváltozatok, típus, BULK COLLECT

A 04 jelű eljárás közvetlen FOR lekérdezéssel jár be, az 05 nevesített kurzoros FOR-ral, a 06 kézzel nyit és olvas. Hasonlítsd össze, ki zárja a kurzort. Az objektumlistás változatban a sor helyett példány kerül a gyűjteménybe. [Kapcsolódó magyarázat](../../../TEMAK/TIPUS/README.md)

## Mit keress a saját példányodban?

- **DBMS_OUTPUT**. Futtatáskor az adott kapcsolat outputját figyeld. Külön vizsgáld a visszatérési értéket.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Kevesebb bemenetből állíts elő teljes objektumot.”

1. Két oszlopba írd a konstruktor bemeneteit és a létrejövő attribútumokat. Minden attribútumhoz jelöld az adatforrást.
2. A típus deklarációjában és törzsében egyeztesd az aláírást. Az attribútumra SELF.<mező> alakban hivatkozhatsz.
3. Egy példányon ellenőrizd külön a bemenetből másolt és az alapértékkel beállított mezőt.

**Hasonló művelet korábbi lapon:** [PROBA2 / 1. Típus és paraméter nélküli konstruktor](../../../GYAKORLAS/ZH/proba2/01-1-tipus-es-parameter-nelkuli-konstruktor.md) · [ZH2 / 1. Objektum, rövid konstruktor és listatípus](../../../GYAKORLAS/ZH/zh2/01-1-objektum-rovid-konstruktor-es-listatipus.md).

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `DBMS_OUTPUT.PUT_LINE` – kimeneti sor írása.

---

[← 10_concat.sql · olvasási útmutató](10-concat-sql.md) · [Következő → 12_assoc_array.sql · olvasási útmutató](12-assoc-array-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
