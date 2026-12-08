# „Ütemezve” és „kézzel is indítható”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Három dolgot próbálj külön: mely rekordok jogosultak, mit módosít rajtuk a rutin, és melyik rutint indítja a job. Egy kézi indításnál ugyanazt az adathatást kell megfigyelned, amelyet az időzített futástól vársz.

```sql
use_current_session => TRUE
```

**A kódrészlet olvasása.** A RUN_JOB egyik név szerinti argumentuma. A kézi próba a jelenlegi munkamenetben fut. A rendszeres ütemezéshez a job tulajdonosát, engedélyezett állapotát és következő futását is vizsgáld.

**Próbáld ki.** Legyen lejárt esemény megfelelő állapottal, lejárt más állapottal, valamint jövőbeli esemény. Előre írd le, a három közül melyik változhat.
