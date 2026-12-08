# 001_sys.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (1) · SELECT és induló DML/DDL

Olvasd szét az adatdefiníciót és az adatváltoztatást. UPDATE előtt azonos feltételű SELECT mutassa meg a célkulcsokat. DDL-t ne tegyél visszagörgetésre épülő DML-próba közepére. [Kapcsolódó magyarázat](../../../ADAT/PELDAK.md)

## Mit keress a saját példányodban?

- **CREATE USER**. Az előkészítéshez ellenőrizd a kapcsolatot és a létrehozandó séma nevét.
- **CREATE TABLE**. A tábladefinícióban különítsd el az azonosítót, az üzleti mezőket és a szülőre mutató hivatkozásokat.
- **EXECUTE IMMEDIATE**. Írd fel a ténylegesen összeálló szöveg bind helyeit és a kimeneti változók sorrendjét.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.
