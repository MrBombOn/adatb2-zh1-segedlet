# 04_dog_manager_dbms_sql.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (9) · Scheduler és dinamikus kurzorok

Hasonlítsd össze a natív REF CURSOR, az EXECUTE IMMEDIATE és a DBMS_SQL életciklusát. A DBMS_SQL.DEFINE_COLUMN az eredmény helyét és típusát készíti elő, a COLUMN_VALUE a FETCH után olvassa ki az adott oszlopot. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#dinamikus)

## Mit keress a saját példányodban?

- **CURSOR**. Ellenőrizd, ki nyitja és zárja a kurzort. Nulla találatnál számold meg a feldolgozásokat.
- **WHEN OTHERS**. Figyeld meg, hogy a hibát a hívó megkapja-e, és mi szabadul fel a hibaágon.
- **DBMS_OUTPUT**. Futtatáskor az adott kapcsolat outputját figyeld. Külön vizsgáld a visszatérési értéket.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az értéket futáskor add át.”

1. Készíts két rövid listát. Az elsőben a bindhelyekhez tartozó bemenetek, a másodikban a SELECT oszlopaihoz tartozó célváltozók legyenek.
2. Paraméterként add át az értékeket. Oszlop- vagy táblanevet az ellenőrzött szerkezetből válassz, mivel értékbind erre nem alkalmas.
3. Próbálj üres eredményt és aposztrófot tartalmazó keresett szöveget. A sikeres és hibás futások után vizsgáld a kurzor lezárását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 4. Dinamikus lekérdezés két bemenettel](../../../GYAKORLAS/ZH/proba3/04-4-dinamikus-lekerdezes-ket-bemenettel.md).

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `DBMS_SQL.PARSE` – a dinamikus utasítás elemzése.
- `DBMS_OUTPUT.PUT_LINE` – kimeneti sor írása.

---

[← 03_dog_manager_cursor.sql · olvasási útmutató](03-dog-manager-cursor-sql.md) · [Következő → 05_dog_manager_execute_immediate.sql · olvasási útmutató](05-dog-manager-execute-immediate-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
