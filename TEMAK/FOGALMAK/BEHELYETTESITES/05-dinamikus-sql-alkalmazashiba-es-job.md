# Dinamikus SQL, alkalmazáshiba és job

[Vissza a START döntési pontjához](../../../START/README.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

- A `WHERE nev = :1` futáskor érkező **adatértéket** vár. Az `OPEN ... USING 'Kek'` ehhez szöveget, egy dátumos feltételnél a USING megfelelő DATE változót adhat. A `FROM :1` nem helyettesít táblanevet. Változó táblanévhez válassz ellenőrzött nevet az ismert sémából.
- A `PRAGMA EXCEPTION_INIT(e_sajat, -20042)` első helyén deklarált kivételnév, a másodikon számkód van. Saját alkalmazáshibához a −20000 és −20999 közötti tartományból a feladat által előírt kódot válaszd. A `RAISE_APPLICATION_ERROR` második argumentuma ezzel szemben **szöveges üzenet**.
- A `FOR UPDATE WAIT 3` végén a 3 másodperc. `NOWAIT` rögtön jelez foglaltságnál. A konkrét feladatban döntsd el, mi az elvárt várakozási viselkedés.
- A Schedulerben `job_name => 'MINTA_JOB'` egy API-hívás szövegargumentuma. Ugyanezért szöveg a `job_type => 'STORED_PROCEDURE'`, míg az `enabled => FALSE` logikai érték. Az `=>` a formális paraméternévhez rendel argumentumot. A `:=` PL/SQL változó értékadására való.
- `repeat_interval => 'FREQ=DAILY;BYHOUR=7;BYMINUTE=30;BYSECOND=0'` naponta 07:30-ra ír le mintát. Az órát a job időzónájával együtt értelmezd. A gyakoriságot a saját feladatod ütemezési követelményéből vedd.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Külön kódot kapjon a hibás adat és a hiányzó rekord.”

1. Írj két próbát: egy hiányzó azonosítót és egy létező azonosítót érvénytelen bemenettel. Mindkét esethez rendeld hozzá az elvárt kódot.
2. A deklarált kivételhez kapcsolt számot egyeztesd a ténylegesen kiváltott hibával. A kezelők között a neve szerint felismert eset előzze meg az általános ágat.
3. A hívó oldalán ellenőrizd a kódot is. A konzolos szöveg helyessége mellett a hívás sikeres vagy hibás befejezése külön megfigyelés.

**Hasonló művelet korábbi lapon:** [PROBA3 / 2. Közös hibacsomag](../../../GYAKORLAS/ZH/proba3/02-2-kozos-hibacsomag.md).

---

[← PL/SQL-ben hová írhatok értéket?](04-pl-sql-ben-hova-irhatok-erteket.md) · [Következő → Oracle 11g SQL](../SQL/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../HALADO/peldak/kereso.md)
