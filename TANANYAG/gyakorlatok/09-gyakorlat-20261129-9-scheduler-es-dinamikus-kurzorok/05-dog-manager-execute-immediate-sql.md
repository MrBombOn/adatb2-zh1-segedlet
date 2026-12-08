# 05_dog_manager_execute_immediate.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (9) · Scheduler és dinamikus kurzorok

Hasonlítsd össze a natív REF CURSOR, az EXECUTE IMMEDIATE és a DBMS_SQL életciklusát. A DBMS_SQL.DEFINE_COLUMN az eredmény helyét és típusát készíti elő, a COLUMN_VALUE a FETCH után olvassa ki az adott oszlopot. [Kapcsolódó magyarázat](../../../ZH/zh3-levezetes.md#dinamikus)

## Mit keress a saját példányodban?

- **BULK COLLECT**. Vesd össze a SELECT egy sorának típusát a gyűjtemény elemtípusával. Próbálj üres eredményt is.
- **EXECUTE IMMEDIATE**. Írd fel a ténylegesen összeálló szöveg bind helyeit és a kimeneti változók sorrendjét.
- **WHEN OTHERS**. Figyeld meg, hogy a hibát a hívó megkapja-e, és mi szabadul fel a hibaágon.
- **DBMS_OUTPUT**. Futtatáskor az adott kapcsolat outputját figyeld. Külön vizsgáld a visszatérési értéket.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.
