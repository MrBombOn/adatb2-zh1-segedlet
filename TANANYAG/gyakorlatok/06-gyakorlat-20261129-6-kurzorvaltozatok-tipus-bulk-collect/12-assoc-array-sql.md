# 12_assoc_array.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (6) · Kurzorváltozatok, típus, BULK COLLECT

A 04 jelű eljárás közvetlen FOR lekérdezéssel jár be, az 05 nevesített kurzoros FOR-ral, a 06 kézzel nyit és olvas. Hasonlítsd össze, ki zárja a kurzort. Az objektumlistás változatban a sor helyett példány kerül a gyűjteménybe. [Kapcsolódó magyarázat](../../../TEMAK/TIPUS/README.md)

## Mit keress a saját példányodban?

- **DBMS_OUTPUT**. Futtatáskor az adott kapcsolat outputját figyeld. Külön vizsgáld a visszatérési értéket.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Kulcsként szöveget használj.”

1. Írd fel külön a tömb kulcsának és értékének típusát. Számkulcs szöveggé alakításához gondoskodj következetes formáról.
2. Töltsd fel két nem szomszédos kulccsal és járd be FIRST, majd NEXT segítségével.
3. Az utolsó kulcs után a NEXT eredménye NULL. A kimenetben két elem között egy elválasztónak kell állnia.

**Hasonló művelet korábbi lapon:** [ZH2-POT / 3. Asszociatív tömb és OUT szöveg](../../../GYAKORLAS/ZH/zh2-pot/03-3-asszociativ-tomb-es-out-szoveg.md).

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `DBMS_OUTPUT.PUT_LINE` – kimeneti sor írása.

---

[← 11_single_type.sql · olvasási útmutató](11-single-type-sql.md) · [Következő → Gyakorlat-20261129 (7) · Dinamikus műveletek, %ROWTYPE és zárolás](../07-gyakorlat-20261129-7-dinamikus-muveletek-rowtype-es-zarolas/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
