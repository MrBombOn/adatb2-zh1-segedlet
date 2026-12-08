# START · összpót feladatról feladatra

**[Elindulok a séma ellenőrzésétől →](01-sema.md)**

Ha az init már felépítette a táblákat, és az első feladat automatikus azonosítót kér, kezdj a **3. állomáson**. Kész adatbázison kért nézetnél kezdd a **4. állomáson**. Minden állomásnál válaszd ki a feladatmondathoz illő sort, nyisd meg a teljes példát, majd a példán lévő START hivatkozással térj vissza. A sorrendet az objektumok függősége adja.

1. [Kapcsolat és séma](01-sema.md)
2. [Táblák, adattípusok és kapcsolatok](02-tabla.md)
3. [Azonosítók, betöltés és adatváltozás](03-adat.md)
4. [Lekérdezés, nézet és üres találat](04-lekerdezes.md)
5. [Eljárás, objektum, kurzor vagy csomag](05-program.md)
6. [Összetett módosítás, hibakezelés és keresés](06-osszetett.md)
7. [Ütemezés és végellenőrzés](07-utemezes.md)

## Melyik változatot gyakorlod?

| Kiindulás | Bejárási sorrend |
|---|---|
| A legutóbb megkapott nyolcrészes pótlás | [saját séma](../TEMAK/SEMA/peldak/sema.md) → [táblák és megszorítások](../TEMAK/TABLA/peldak/kulcs.md) → [kulcs és betöltés](../TEMAK/HALADO/peldak/trigger.md) → [elemző nézet](../TEMAK/LEKERDEZES/peldak/nezet.md) → [ismételhető archívum](../TEMAK/ADAT/peldak/archiv.md) → [kurzor és két kimenet](../TEMAK/PROGRAM/peldak/kurzor.md) → [ellenőrzött módosítás](../TEMAK/HALADO/peldak/modositas.md) → [szűrhető lista](../TEMAK/HALADO/peldak/kereso.md) |
| Az ötrészes ZH3 kész inicializálóval | [kulcs és audit](../TEMAK/HALADO/peldak/trigger.md) → [tartós hibanapló](../TEMAK/HALADO/peldak/naplo.md) → [zárolt módosítás](../TEMAK/HALADO/peldak/modositas.md) → [opcionális keresés](../TEMAK/HALADO/peldak/kereso.md) → [időzített állapotváltás](../TEMAK/HALADO/peldak/idozites.md) |
| Régebbi ZH1, pót vagy pótpót | [alapváltozat](../GYAKORLAS/ZH/zh1/README.md) · [pót](../GYAKORLAS/ZH/zh1-pot/README.md) · [pótpót](../GYAKORLAS/ZH/zh1-potpot/README.md) |
| Korábbi ZH2 és próba | [próba](../GYAKORLAS/ZH/proba2/README.md) · [ZH2](../GYAKORLAS/ZH/zh2/README.md) · [pót](../GYAKORLAS/ZH/zh2-pot/README.md) |
| Korábbi ZH3-próba | [öt feladattípus sorrendben](../GYAKORLAS/ZH/proba3/README.md) |

## Ha két követelményt összeköt a mondat

| Két jel egy mondatban | Bejárás és ellenőrzés |
|---|---|
| „Generált azonosító” és „a mellékelt adatokat változatlanul töltsd be” | [Táblák és kapcsolatok](02-tabla.md) → [kulcs és betöltés](03-adat.md). Az első gyermeksor FK-ja létező szülőre mutasson. |
| „Minden szülő” és „sorszám minden sor mellett” | [Kapcsolás és rangsor](04-lekerdezes.md). A nulla gyermekes szülő maradjon meg, a rang a kért csoportnál induljon újra. |
| „Üres másolat” és „többször is lefuttatható” | [Adatok és archívum](03-adat.md) → [eljárás és hívó](05-program.md). Két hívás után számold meg újra a cél sorait. |
| „Több kimenet” és „nincs találat” | [Eljárás és kurzor](05-program.md). Próbáld ki az üres és az egyelemű listát is. |
| „Saját objektumlista” és „csak a megadott feltételek” | [Típus és konstruktor](05-program.md) → [dinamikus keresés](06-osszetett.md). Két opcionális paraméter négy külön próbát ad. |
| „Hiba maradjon meg” és „sikertelen módosítás ne maradjon meg” | [Napló és módosítás](06-osszetett.md). Az üzleti rollback után a hibasor megmarad, a félkész módosítás eltűnik. |
| „Időzítve” és „hibát naplózzon” | [Napló és hibaág](06-osszetett.md) → [kézi és ütemezett próba](07-utemezes.md). Előbb az eljárást, utána a jobot próbáld. |

**Új kombináció esetén** azt döntsd el, mit kapsz készen és mit kérnek kimenetként. Például egy nézetből objektumlistát visszaadó függvénynél a 4. állomáson ellenőrizd a sorokat, az 5.-en építsd meg a típust, és a 6.-ra akkor menj, ha futás közben kell változnia a szűrőknek. Így több korábbi minta összeilleszthető.

[Témát vagy parancsot keresek](../TEMAK/README.md) · [Magyar feladatmondatból indulok](feladatmondatok.md) · [Hibakódom van](../TEMAK/HIBAKERESO/README.md) · [Szabályok](szabalyok.md)
