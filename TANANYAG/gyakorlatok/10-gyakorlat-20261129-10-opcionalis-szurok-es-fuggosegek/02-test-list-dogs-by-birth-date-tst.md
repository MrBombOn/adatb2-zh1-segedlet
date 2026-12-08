# 02_test_list_dogs_by_birth_date.tst · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (10) · Opcionális szűrők és függőségek

Próbáld ki a név- és dátumszűrőt négy kombinációban: egyik sem, csak az első, csak a második, mindkettő. A kiadott példa két bindot a belső adatforrásban mindig szerepeltet. Így ugyanazt a két értéket adhatja át a USING listában. [Kapcsolódó magyarázat](../../../TEMAK/FOGALMAK/behelyettesites.md#halado)

## Mit keress a saját példányodban?

- **CURSOR**. Ellenőrizd, ki nyitja és zárja a kurzort. Nulla találatnál számold meg a feldolgozásokat.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Hogyan látom, hogy a hívott programegység jó eredményt adott?”

1. A hívás előtt írd ki a választott bemenetet, és számold ki egy kis mintára a várható eredményt.
2. Nézd meg az aláírást: a függvényértéket, OUT változót és konzolos sort három külön helyen lehet ellenőrizni.
3. Futtasd a normál próba után az üres vagy hiányzó adat esetét is. Módosító programnál ellenőrző SELECT-tel olvasd vissza a célkulcsot.

---

[← 01_list_dogs_by_birth_date.fnc · olvasási útmutató](01-list-dogs-by-birth-date-fnc.md) · [Következő → 03_dependencies.sql · olvasási útmutató](03-dependencies-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
