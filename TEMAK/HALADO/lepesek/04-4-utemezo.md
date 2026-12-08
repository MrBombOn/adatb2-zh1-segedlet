# 4. Ütemező

[Vissza a START döntési pontjához](../../../START/07-utemezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Scheduler-hívások helye egy BEGIN … END; blokkban.**

```sql
DBMS_SCHEDULER.CREATE_JOB(...)
DBMS_SCHEDULER.RUN_JOB(...)
```

A job_name a job neve, job_action a futtatandó művelet. Tárolt eljárásnál a job_type értéke STORED_PROCEDURE. Előbb kézi futással ellenőrizd az adatváltozást, majd az ütemezést. A hívások PL/SQL blokkba kerülnek.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Fusson ütemezve, és próbálható legyen kézzel.”

1. Előbb a művelet SELECT alapú előnézetét készítsd el, hogy ismerd a módosítható kulcsokat.
2. Teszteld külön a tárolt rutint és a job kézi indítását. Írd fel, melyik séma a job tulajdonosa és milyen jogosultságot igényel.
3. Nézd meg az adatváltozást és a Scheduler futási állapotát is. Lenyelt kivételnél a job sikeresnek tűnhet, miközben az adat változatlan.

**Hasonló művelet korábbi lapon:** [PROBA3 / 5. Ütemezett állapotváltás és kézi próba](../../../GYAKORLAS/ZH/proba3/05-5-utemezett-allapotvaltas-es-kezi-proba.md).

---

[← 3. Bind és több eredménysor](03-3-bind-es-tobb-eredmenysor.md) · [Következő → Összetett műveletek · feladatmondatok példákkal](../ertelmezes/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/idozites.md)
