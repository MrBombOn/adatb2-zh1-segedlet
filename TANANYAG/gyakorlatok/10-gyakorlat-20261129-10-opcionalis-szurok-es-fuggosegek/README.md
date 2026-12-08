# Gyakorlat-20261129 (10) · Opcionális szűrők és függőségek

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Próbáld ki a név- és dátumszűrőt négy kombinációban: egyik sem, csak az első, csak a második, mindkettő. A kiadott példa két bindot a belső adatforrásban mindig szerepeltet. Így ugyanazt a két értéket adhatja át a USING listában. [Kapcsolódó magyarázat](../../../BEHELYETTESITES.md#halado)

- [00_sys.sql](00-sys-sql.md)
- [01_list_dogs_by_birth_date.fnc](01-list-dogs-by-birth-date-fnc.md)
- [02_test_list_dogs_by_birth_date.tst](02-test-list-dogs-by-birth-date-tst.md)
- [03_dependencies.sql](03-dependencies-sql.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Miért invalid a rutin egy korábbi módosítás után?”

1. Az első fordítási hibát olvasd el a USER_ERRORS nézetben. Írd fel a program nevét és típusát is, mert a csomag fejlécének és törzsének neve egyezik.
2. A USER_DEPENDENCIES alapján ellenőrizd a hivatkozott típus vagy csomag állapotát. Előbbről indulj a függőségi láncon.
3. A javítás után az alapprogramot és a ráépülő rutint külön fordítsd, majd hívd meg egy ismert bemenettel.
