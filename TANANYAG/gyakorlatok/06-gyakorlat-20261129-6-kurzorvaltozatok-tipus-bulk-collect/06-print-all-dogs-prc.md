# 06_print_all_dogs.prc · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (6) · Kurzorváltozatok, típus, BULK COLLECT

A 04 jelű eljárás közvetlen FOR lekérdezéssel jár be, az 05 nevesített kurzoros FOR-ral, a 06 kézzel nyit és olvas. Hasonlítsd össze, ki zárja a kurzort. Az objektumlistás változatban a sor helyett példány kerül a gyűjteménybe. [Kapcsolódó magyarázat](../../../TEMAK/TIPUS/README.md)

## Mit keress a saját példányodban?

- **CURSOR**. Ellenőrizd, ki nyitja és zárja a kurzort. Nulla találatnál számold meg a feldolgozásokat.
- **DBMS_OUTPUT**. Futtatáskor az adott kapcsolat outputját figyeld. Külön vizsgáld a visszatérési értéket.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egyesével dolgozd fel a találatokat.”

1. Először nézd meg a kurzor SELECT-jét két sorral. A felhasznált mezőknek legyen egyértelmű nevük.
2. Kézi FETCH esetén az olvasás után rögtön ellenőrizd a %NOTFOUND értékét. Kurzoros FOR-nál a ciklus végzi az olvasást.
3. Két találatból két feldolgozást várj. Ha az utolsó sor ismétlődik, nézd meg, hol van a kilépés a feldolgozáshoz képest.

**Hasonló művelet korábbi lapon:** [ZH2 / 3. Projektfejléc és kurzoros névsor](../../../GYAKORLAS/ZH/zh2/03-3-projektfejlec-es-kurzoros-nevsor.md).

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `DBMS_OUTPUT.PUT_LINE` – kimeneti sor írása.
- `FETCH` – a következő sor kiolvasása.

---

[← 05_print_all_dogs.prc · olvasási útmutató](05-print-all-dogs-prc.md) · [Következő → 07_ty_vacc_type.typ · olvasási útmutató](07-ty-vacc-type-typ.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
