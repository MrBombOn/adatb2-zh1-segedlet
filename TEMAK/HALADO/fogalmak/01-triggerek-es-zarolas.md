# Triggerek és zárolás

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../../FOGALMAK/HALADO/README.md)

**Automatikus kulcs.** 11g-ben hozz létre szekvenciát, majd `BEFORE INSERT ... FOR EACH ROW` triggert. Ha a kézi azonosító megengedett, csak hiányzó `:NEW` kulcsnál kérj `NEXTVAL`-t. Az első `NEXTVAL` a `START WITH` értéket adja, ezért ellenőrzésképp se fogyaszd el a kezdőértéket a betöltés előtt. A `CURRVAL` csak az adott munkamenet első `NEXTVAL` hívása után érhető el. A rollback nem adja vissza a sorszámot. Szükség szerint külön szekvencia kell táblánként.

A szekvencia kezdete `START WITH <kezdet>`, lépésköze `INCREMENT BY <lépés>`. A sortrigger eseménye `BEFORE INSERT ON <tábla> FOR EACH ROW`. Az új sor kulcsmezője `:NEW.<azonosító>`, a soron következő érték `<szekvencia>.NEXTVAL`.

**Naplózás és esemény.** Sortriggerben `:OLD` és `:NEW` elérhető az esemény szerint. INSERT-nél az új, DELETE-nél a régi értéket használd. `INSERTING`, `UPDATING`, `DELETING` eseménypredikátumok. A trigger `WHEN` feltételében a korrelációs név kettőspont nélkül szerepel. Sortriggerből a módosuló tábla lekérdezése ORA-04091-et okozhat. Naplót külön táblában tárolj. Normál triggerben nincs COMMIT.

**Védd a sort a tranzakció végéig.** Keresd ki elsőként a célrekordot `SELECT t.<oszlop> INTO v_regi FROM <tabla> t WHERE t.<pk> = p_id FOR UPDATE;` lekérdezéssel. A `FOR UPDATE NOWAIT` rögtön jelez foglaltságnál, a `WAIT <másodperc>` korlátozza a várakozást. Validálj és módosíts ugyanabban a tranzakcióban. Ha a tranzakció a hívóé, az zárja le. Két külön kapcsolatban teszteld, ellenőrizd a sessionök elkülönülését. Commit vagy rollback után a második kapcsolat haladhat. Több sor zárásánál következetes sorrend csökkenti a deadlock esélyét.

**Saját hibák.** A csomag fejlécében például `e_invalid EXCEPTION;` és `PRAGMA EXCEPTION_INIT(e_invalid, -20111);`. Váltsd ki `RAISE_APPLICATION_ERROR(-20111, '<uzenet>');` hívással. A tartomány −20999 és −20000 közötti. A várt hibát kezeld saját ágban. A váratlan hibát naplózhatod `SQLCODE`, `SQLERRM` és `DBMS_UTILITY.FORMAT_ERROR_BACKTRACE` adatokkal. Kivételblokkban a paramétereket, az egység nevét és a hibát a feladat szerint add hozzá. A `RAISE;` megőrzi az elkapott hibát. Egy már leképezett üzleti hibát ne fedjen el a túl széles `WHEN OTHERS`. Ha a feladat külön általános kódot kér, a saját kivételeket előtte kezeld. Az autonóm naplótranzakció külön commitol vagy rollbackel, így túlélheti a fő tranzakció visszagörgetését. Ne próbáljon a fő tranzakció által fogott sorhoz férni.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Másik tranzakció ne tudja közben átírni.”

1. Válassz ki egy azonosítót két külön munkamenethez. Az elsőben a célzott sor olvasásával együtt kérd a zárat.
2. A másodikból ugyanazt a kulcsot próbáld meg. A NOWAIT azonnal jelez, a sima zárolás várakozhat.
3. Zárd le az első tranzakciót, majd ismételd meg a második próbát. Egy másik kulccsal végzett próba segít elkülöníteni a sorok hatását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 3. Zárolt módosítás és továbbadott hiba](../../../GYAKORLAS/ZH/proba3/03-3-zarolt-modositas-es-tovabbadott-hiba.md).

---

[← Haladó Oracle 11g](../../FOGALMAK/HALADO/README.md) · [Következő → Dinamikus SQL](02-dinamikus-sql.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/modositas.md)
