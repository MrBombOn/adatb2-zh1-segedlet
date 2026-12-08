# Összetett műveletek · feladatmondatok példákkal

[Szintaxis és lépések](README.md) · [Minden témakör](../FELISMERES.md)

- [„A betöltő szkript érintetlenül futtatható legyen”](#pelda-1)
- [„Más tranzakció ne módosíthassa” és „dobd tovább”](#pelda-2)
- [„Paraméterezve, futás közben”](#pelda-3)
- [„Ütemezve” és „kézzel is indítható”](#pelda-4)

<a id="pelda-1"></a>

## „A betöltő szkript érintetlenül futtatható legyen”

Olvasd el, mely tábláknál hagyja el az INSERT az azonosítót, és mely későbbi sorok hivatkoznak az így keletkező értékre. Táblánként külön ellenőrizd a kezdőértéket és a lefordult trigger státuszát.

```sql
<szekvencia>.NEXTVAL
```

**A kódrészlet olvasása.** Minden hívás értéket fogyaszt. Ha egy mintaszekvencia 50-től indul, egy előzetes próbahívás után az első tényleges beszúrás már 51-et kaphat. A ROLLBACK az elfogyasztott sorszámot nem állítja vissza.

**Próbáld ki.** Tiszta gyakorlósémában a beszúrt első rekord azonosítóját olvasd vissza. Ezután ellenőrizd, hogy a kapcsolt rekord valóban rá hivatkozik.

<a id="pelda-2"></a>

## „Más tranzakció ne módosíthassa” és „dobd tovább”

Az azonosítás és a védelem ugyanarra a sorra vonatkozzon. A munkamenet a zároló lekérdezés után ellenőrzi és módosítja a sort. A feladat szerinti hiba kiírása és a hívó értesítése két külön művelet.

```sql
FOR UPDATE NOWAIT
```

**A kódrészlet olvasása.** Ez a SELECT végére kerülő változat foglalt sornál rögtön jelez. Sima FOR UPDATE esetén a második kapcsolat várhat. Az elkapott aktuális kivételt a kezelőágban a RAISE; adja tovább. Eltérő előírt üzleti kódnál külön leképezést használj.

**Próbáld ki.** Az első kapcsolat tartsa meg a tranzakciót, a második ugyanazt a kulcsot próbálja. A próba után az első kapcsolatban COMMIT vagy ROLLBACK oldja a zárat.

<a id="pelda-3"></a>

## „Paraméterezve, futás közben”

A feladat bemenete érték vagy adatbázis-azonosító lehet. Szűrésnél a státusz és egy összeghatár érték. A SQL szövegbe a bind helyét írod, a tényleges adatot a USING listába teszed.

```sql
OPEN <kurzor> FOR <sql_szoveg> USING <elso_ertek>, <masodik_ertek>;
```

**A kódrészlet olvasása.** Az első bindhez az első megadott érték tartozik. A FETCH célváltozói ezzel szemben a kimeneti oszlopok sorrendjét követik. Írj két külön listát a kétféle sorrendhez.

**Próbáld ki.** Próbálj olyan bemenetet, ahol az első szűrő több sort talál, de a második egyet sem. Ekkor nulla kimeneti sort vársz, sikeresen lezárt kurzorral.

<a id="pelda-4"></a>

## „Ütemezve” és „kézzel is indítható”

Három dolgot próbálj külön: mely rekordok jogosultak, mit módosít rajtuk a rutin, és melyik rutint indítja a job. Egy kézi indításnál ugyanazt az adathatást kell megfigyelned, amelyet az időzített futástól vársz.

```sql
use_current_session => TRUE
```

**A kódrészlet olvasása.** A RUN_JOB egyik név szerinti argumentuma. A kézi próba a jelenlegi munkamenetben fut. A rendszeres ütemezéshez a job tulajdonosát, engedélyezett állapotát és következő futását is vizsgáld.

**Próbáld ki.** Legyen lejárt esemény megfelelő állapottal, lejárt más állapottal, valamint jövőbeli esemény. Előre írd le, a három közül melyik változhat.
