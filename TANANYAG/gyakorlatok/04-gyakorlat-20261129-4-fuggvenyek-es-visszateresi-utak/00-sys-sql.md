# 00_sys.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (4) · Függvények és visszatérési utak

Dátum mínusz szám napokkal tol vissza. A darabszám szerinti elágazást és a SELECT INTO kivételágait külön vizsgáld 0, 1, több eredmény mellett. [Kapcsolódó magyarázat](../../../PROGRAM/PELDAK.md)

## Mit keress a saját példányodban?

- **CREATE USER**. Az előkészítéshez ellenőrizd a kapcsolatot és a létrehozandó séma nevét.
- **CREATE TABLE**. A tábladefinícióban különítsd el az azonosítót, az üzleti mezőket és a szülőre mutató hivatkozásokat.
- **EXECUTE IMMEDIATE**. Írd fel a ténylegesen összeálló szöveg bind helyeit és a kimeneti változók sorrendjét.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.
