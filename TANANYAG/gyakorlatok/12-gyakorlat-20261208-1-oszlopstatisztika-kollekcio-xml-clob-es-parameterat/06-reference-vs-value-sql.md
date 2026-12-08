# 06_reference_vs_value.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261208 (1) · Oszlopstatisztika, kollekció, XML/CLOB és paraméterátadás

Oszloponként számolt COUNT(oszlop) kihagyja a NULL-t. A FIRST/NEXT és EXISTS törölt indexeknél is használható. CLOB-nál külön próba a hossz, részszöveg és keresési pozíció. IN OUT esetén figyeld meg a hívó változóját sikeres visszatérés után. [Kapcsolódó magyarázat](../../../BEHELYETTESITES.md#program)

## Mit keress a saját példányodban?

- **DBMS_OUTPUT**. Futtatáskor az adott kapcsolat outputját figyeld. Külön vizsgáld a visszatérési értéket.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.
