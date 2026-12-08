# Ütemezés

[Vissza a START döntési pontjához](../../../START/07-utemezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../../FOGALMAK/HALADO/README.md)

1. A műveletet előbb saját eljárásban teszteld. A szűrést futtasd SELECT-ként is. Döntsd el, mikor történjen commit és hogyan látszik a sikertelen futás. A háttérfutás kimenete eltérhet a kliensben szinkron futtatott tesztétől.
2. Legyen `CREATE JOB` jogosultság. Hozd létre letiltva, utána futtasd kézzel a saját sémában. Ha ütemezni is kell, a sikeres teszt után engedélyezd és ellenőrizd a következő tervezett futást.
3. Nézd a `USER_SCHEDULER_JOBS` és `USER_SCHEDULER_JOB_RUN_DETAILS` nézetet. Kézi, aktuális kapcsolatban futtatott teszt és ütemezett háttérfutás kimenete és naplózása eltérhet. Ütemezett futásnál a hibát ne nyeld el, ha hibás job státuszt vársz.

A létrehozó hívás `DBMS_SCHEDULER.CREATE_JOB(...)`. Eljárás futtatásához a `job_type` értéke `'STORED_PROCEDURE'`, a `job_action` a tárolt eljárás neve. Az ismétlést a `repeat_interval` határozza meg. Kézi indításnál a `RUN_JOB` hívás `use_current_session => TRUE` argumentuma a hívó munkamenetében futtat.

A szükséges sorrendet és gyakoriságot a feladat adja meg. Teszt után `DBMS_SCHEDULER.ENABLE('<job>')` csak akkor kell, ha a rendszeres futás része a feladatnak. A futtató felhasználó és a job tulajdonosa jogosultságait is nézd meg.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Fusson ütemezve, és próbálható legyen kézzel.”

1. Előbb a művelet SELECT alapú előnézetét készítsd el, hogy ismerd a módosítható kulcsokat.
2. Teszteld külön a tárolt rutint és a job kézi indítását. Írd fel, melyik séma a job tulajdonosa és milyen jogosultságot igényel.
3. Nézd meg az adatváltozást és a Scheduler futási állapotát is. Lenyelt kivételnél a job sikeresnek tűnhet, miközben az adat változatlan.

**Hasonló művelet korábbi lapon:** [PROBA3 / 5. Ütemezett állapotváltás és kézi próba](../../../GYAKORLAS/ZH/proba3/05-5-utemezett-allapotvaltas-es-kezi-proba.md).

---

[← Dinamikus SQL](02-dinamikus-sql.md) · [Következő → Kitekintés](04-kitekintes.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/idozites.md)
