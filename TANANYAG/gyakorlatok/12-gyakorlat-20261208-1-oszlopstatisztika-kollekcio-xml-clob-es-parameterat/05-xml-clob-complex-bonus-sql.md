# 05_xml_clob_complex_bonus.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261208 (1) · Oszlopstatisztika, kollekció, XML/CLOB és paraméterátadás

Oszloponként számolt COUNT(oszlop) kihagyja a NULL-t. A FIRST/NEXT és EXISTS törölt indexeknél is használható. CLOB-nál külön próba a hossz, részszöveg és keresési pozíció. IN OUT esetén figyeld meg a hívó változóját sikeres visszatérés után. [Kapcsolódó magyarázat](../../../TEMAK/FOGALMAK/behelyettesites.md#program)

## Mit keress a saját példányodban?

- **INSERT INTO**. Beszúrás előtt párosítsd az oszlopokat a VALUES rész értékeivel, és ellenőrizd a már létező szülőkulcsot.
- **BULK COLLECT**. Vesd össze a SELECT egy sorának típusát a gyűjtemény elemtípusával. Próbálj üres eredményt is.
- **DBMS_OUTPUT**. Futtatáskor az adott kapcsolat outputját figyeld. Külön vizsgáld a visszatérési értéket.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Nagy szövegben keress, vagy csak egy részét jelenítsd meg.”

1. Döntsd el, hogy a kimenet hossz, kezdőpozíció vagy maga a részszöveg. Ezek három különböző típusú kérés.
2. A DBMS_LOB.SUBSTR argumentumainál a kért hossz megelőzi az 1-től induló pozíciót. CLOB-nál karakterekben gondolkozz.
3. Az ABCDEF mintából a negyedik karaktertől kért kettő DE. Próbálj a szöveg végénél induló olvasást is.

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `BULK COLLECT` – az eredménysorok összegyűjtése.
- `DBMS_OUTPUT.PUT_LINE` – kimeneti sor írása.
- `INSERT INTO` – új sor felvétele.

---

[← 04_collections.sql · olvasási útmutató](04-collections-sql.md) · [Következő → 06_reference_vs_value.sql · olvasási útmutató](06-reference-vs-value-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
