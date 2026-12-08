# 02_dog_manager_col_stats.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261208 (1) · Oszlopstatisztika, kollekció, XML/CLOB és paraméterátadás

Oszloponként számolt COUNT(oszlop) kihagyja a NULL-t. A FIRST/NEXT és EXISTS törölt indexeknél is használható. CLOB-nál külön próba a hossz, részszöveg és keresési pozíció. IN OUT esetén figyeld meg a hívó változóját sikeres visszatérés után. [Kapcsolódó magyarázat](../../../TEMAK/FOGALMAK/behelyettesites.md#program)

## Mit keress a saját példányodban?

- **EXECUTE IMMEDIATE**. Írd fel a ténylegesen összeálló szöveg bind helyeit és a kimeneti változók sorrendjét.
- **WHEN OTHERS**. Figyeld meg, hogy a hibát a hívó megkapja-e, és mi szabadul fel a hibaágon.
- **DBMS_OUTPUT**. Futtatáskor az adott kapcsolat outputját figyeld. Külön vizsgáld a visszatérési értéket.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Minden oszlophoz külön statisztika kell.”

1. Az adatszótárból olvasott oszlopnevet párosítsd az oszlop típusával.
2. Az oszlop neve az összeálló SQL szerkezetéhez, a szűrő adatérték pedig a bindokhoz tartozik.
3. NULL, 4 és 9 esetén COUNT(oszlop) = 2, MIN = 4 és MAX = 9. A három kimenet sorrendjét külön ellenőrizd.

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `DBMS_OUTPUT.PUT_LINE` – kimeneti sor írása.
- `EXECUTE IMMEDIATE` – a futáskor összeállított utasítás végrehajtása.

---

[← 01_dependencies.sql · olvasási útmutató](01-dependencies-sql.md) · [Következő → 03_ty_vacc_type_l.tps · olvasási útmutató](03-ty-vacc-type-l-tps.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
