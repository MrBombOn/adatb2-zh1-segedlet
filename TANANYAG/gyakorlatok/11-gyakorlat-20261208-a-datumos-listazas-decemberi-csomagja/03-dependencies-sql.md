# 03_dependencies.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261208 · A dátumos listázás decemberi csomagja

Ugyanezt a feladattípust ellenőrizd nulla találattal is. A lista típusát és a benne tárolt objektum alakját a fordítás előtt kell létrehozni. Függőséget a USER_DEPENDENCIES nézetben vizsgálhatsz. [Kapcsolódó magyarázat](../../../TEMAK/TIPUS/PELDAK.md)

## Mit keress a saját példányodban?

- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Miért invalid a rutin egy korábbi módosítás után?”

1. Az első fordítási hibát olvasd el a USER_ERRORS nézetben. Írd fel a program nevét és típusát is, mert a csomag fejlécének és törzsének neve egyezik.
2. A USER_DEPENDENCIES alapján ellenőrizd a hivatkozott típus vagy csomag állapotát. Előbbről indulj a függőségi láncon.
3. A javítás után az alapprogramot és a ráépülő rutint külön fordítsd, majd hívd meg egy ismert bemenettel.

---

[← 02_test_list_dogs_by_birth_date.tst · olvasási útmutató](02-test-list-dogs-by-birth-date-tst.md) · [Következő → Gyakorlat-20261208 (1) · Oszlopstatisztika, kollekció, XML/CLOB és paraméterátadás](../12-gyakorlat-20261208-1-oszlopstatisztika-kollekcio-xml-clob-es-parameterat/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
