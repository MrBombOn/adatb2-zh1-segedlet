# 10_concat.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (6) · Kurzorváltozatok, típus, BULK COLLECT

A 04 jelű eljárás közvetlen FOR lekérdezéssel jár be, az 05 nevesített kurzoros FOR-ral, a 06 kézzel nyit és olvas. Hasonlítsd össze, ki zárja a kurzort. Az objektumlistás változatban a sor helyett példány kerül a gyűjteménybe. [Kapcsolódó magyarázat](../../../TEMAK/TIPUS/README.md)

## Mit keress a saját példányodban?

- **BULK COLLECT**. Vesd össze a SELECT egy sorának típusát a gyűjtemény elemtípusával. Próbálj üres eredményt is.
- **DBMS_OUTPUT**. Futtatáskor az adott kapcsolat outputját figyeld. Külön vizsgáld a visszatérési értéket.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Egy sor csoportonként, a nevek felsorolva.”

1. Fogalmazd meg a csoport azonosságát. Két azonos nevű, külön kulcsú szülő esetén a név önmagában kevés lehet.
2. A darabszám és a rendezett lista a SELECT két külön eredménye. A lista elválasztója szövegérték, a rendezése oszlop vagy kifejezés.
3. Azonos nevű elemeknél tisztázd, hogy eseményeket vagy különböző elemeket kell számolni. Két eseményből a darab akkor is kettő lehet, ha mindkét címke azonos.

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `BULK COLLECT` – az eredménysorok összegyűjtése.
- `DBMS_OUTPUT.PUT_LINE` – kimeneti sor írása.

---

[← 09_bulk_collect.sql · olvasási útmutató](09-bulk-collect-sql.md) · [Következő → 11_single_type.sql · olvasási útmutató](11-single-type-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
