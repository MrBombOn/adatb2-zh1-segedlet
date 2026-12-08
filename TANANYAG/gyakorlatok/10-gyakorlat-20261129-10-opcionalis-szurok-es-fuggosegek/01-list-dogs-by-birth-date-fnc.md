# 01_list_dogs_by_birth_date.fnc · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (10) · Opcionális szűrők és függőségek

Próbáld ki a név- és dátumszűrőt négy kombinációban: egyik sem, csak az első, csak a második, mindkettő. A kiadott példa két bindot a belső adatforrásban mindig szerepeltet. Így ugyanazt a két értéket adhatja át a USING listában. [Kapcsolódó magyarázat](../../../TEMAK/FOGALMAK/behelyettesites.md#halado)

## Mit keress a saját példányodban?

- **BULK COLLECT**. Vesd össze a SELECT egy sorának típusát a gyűjtemény elemtípusával. Próbálj üres eredményt is.
- **EXECUTE IMMEDIATE**. Írd fel a ténylegesen összeálló szöveg bind helyeit és a kimeneti változók sorrendjét.
- **WHEN OTHERS**. Figyeld meg, hogy a hibát a hívó megkapja-e, és mi szabadul fel a hibaágon.
- **DBMS_OUTPUT**. Futtatáskor az adott kapcsolat outputját figyeld. Külön vizsgáld a visszatérési értéket.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az értéket futáskor add át.”

1. Készíts két rövid listát. Az elsőben a bindhelyekhez tartozó bemenetek, a másodikban a SELECT oszlopaihoz tartozó célváltozók legyenek.
2. Paraméterként add át az értékeket. Oszlop- vagy táblanevet az ellenőrzött szerkezetből válassz, mivel értékbind erre nem alkalmas.
3. Próbálj üres eredményt és aposztrófot tartalmazó keresett szöveget. A sikeres és hibás futások után vizsgáld a kurzor lezárását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 4. Dinamikus lekérdezés két bemenettel](../../../GYAKORLAS/ZH/proba3/04-4-dinamikus-lekerdezes-ket-bemenettel.md).

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `EXECUTE IMMEDIATE` – a futáskor összeállított utasítás végrehajtása.
- `BULK COLLECT` – az eredménysorok összegyűjtése.
- `DBMS_OUTPUT.PUT_LINE` – kimeneti sor írása.

---

[← 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Következő → 02_test_list_dogs_by_birth_date.tst · olvasási útmutató](02-test-list-dogs-by-birth-date-tst.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
