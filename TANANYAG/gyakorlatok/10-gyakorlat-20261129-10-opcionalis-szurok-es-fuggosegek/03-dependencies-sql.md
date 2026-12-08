# 03_dependencies.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (10) · Opcionális szűrők és függőségek

Próbáld ki a név- és dátumszűrőt négy kombinációban: egyik sem, csak az első, csak a második, mindkettő. A kiadott példa két bindot a belső adatforrásban mindig szerepeltet. Így ugyanazt a két értéket adhatja át a USING listában. [Kapcsolódó magyarázat](../../../TEMAK/FOGALMAK/behelyettesites.md#halado)

## Mit keress a saját példányodban?

- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Miért invalid a rutin egy korábbi módosítás után?”

1. Az első fordítási hibát olvasd el a USER_ERRORS nézetben. Írd fel a program nevét és típusát is, mert a csomag fejlécének és törzsének neve egyezik.
2. A USER_DEPENDENCIES alapján ellenőrizd a hivatkozott típus vagy csomag állapotát. Előbbről indulj a függőségi láncon.
3. A javítás után az alapprogramot és a ráépülő rutint külön fordítsd, majd hívd meg egy ismert bemenettel.

---

[← 02_test_list_dogs_by_birth_date.tst · olvasási útmutató](02-test-list-dogs-by-birth-date-tst.md) · [Következő → Gyakorlat-20261208 · A dátumos listázás decemberi csomagja](../11-gyakorlat-20261208-a-datumos-listazas-decemberi-csomagja/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
