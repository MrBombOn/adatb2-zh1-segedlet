# „Ütemezve” és „kézzel is indítható”

[Vissza a START döntési pontjához](../../../START/07-utemezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Három dolgot próbálj külön: mely rekordok jogosultak, mit módosít rajtuk a rutin, és melyik rutint indítja a job. Egy kézi indításnál ugyanazt az adathatást kell megfigyelned, amelyet az időzített futástól vársz.

**Név szerinti argumentum a RUN_JOB hívásban.**

```sql
use_current_session => TRUE
```

**A kódrészlet olvasása.** A RUN_JOB egyik név szerinti argumentuma. A kézi próba a jelenlegi munkamenetben fut. A rendszeres ütemezéshez a job tulajdonosát, engedélyezett állapotát és következő futását is vizsgáld.

**Próbáld ki.** Legyen lejárt esemény megfelelő állapottal, lejárt más állapottal, valamint jövőbeli esemény. Előre írd le, a három közül melyik változhat.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Fusson ütemezve, és próbálható legyen kézzel.”

1. Előbb a művelet SELECT alapú előnézetét készítsd el, hogy ismerd a módosítható kulcsokat.
2. Teszteld külön a tárolt rutint és a job kézi indítását. Írd fel, melyik séma a job tulajdonosa és milyen jogosultságot igényel.
3. Nézd meg az adatváltozást és a Scheduler futási állapotát is. Lenyelt kivételnél a job sikeresnek tűnhet, miközben az adat változatlan.

**Hasonló művelet korábbi lapon:** [PROBA3 / 5. Ütemezett állapotváltás és kézi próba](../../../GYAKORLAS/ZH/proba3/05-5-utemezett-allapotvaltas-es-kezi-proba.md).

---

[← „Paraméterezve, futás közben”](03-parameterezve-futas-kozben.md) · [Következő → Összetett műveletek · feladatmondatok példákkal](../PELDAK.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/idozites.md)
