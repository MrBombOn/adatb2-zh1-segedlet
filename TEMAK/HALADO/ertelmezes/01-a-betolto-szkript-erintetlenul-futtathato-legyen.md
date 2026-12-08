# „A betöltő szkript érintetlenül futtatható legyen”

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Olvasd el, mely tábláknál hagyja el az INSERT az azonosítót, és mely későbbi sorok hivatkoznak az így keletkező értékre. Táblánként külön ellenőrizd a kezdőértéket és a lefordult trigger státuszát.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/modositas.md)

```sql
<szekvencia>.NEXTVAL
```

**A kódrészlet olvasása.** Minden hívás értéket fogyaszt. Ha egy mintaszekvencia 50-től indul, egy előzetes próbahívás után az első tényleges beszúrás már 51-et kaphat. A ROLLBACK az elfogyasztott sorszámot nem állítja vissza.

**Próbáld ki.** Tiszta gyakorlósémában a beszúrt első rekord azonosítóját olvasd vissza. Ezután ellenőrizd, hogy a kapcsolt rekord valóban rá hivatkozik.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az azonosító beszúráskor keletkezzen.”

1. Táblánként ellenőrizd, melyik kulcsot és melyik szekvenciát párosítod. A kezdőértéket még betöltés előtt állítsd be.
2. A sortrigger fordítását az első INSERT előtt ellenőrizd. A NEXTVAL próbából történő meghívása is elfogyaszt egy értéket.
3. Az első ténylegesen beszúrt sort kérdezd le. Utána nézd meg, hogy a kapcsolt tesztsor ugyanarra a kulcsra mutat-e.

**Hasonló művelet korábbi lapon:** [PROBA3 / 1. Automatikus kulcsok a betöltés előtt](../../../GYAKORLAS/ZH/proba3/01-1-automatikus-kulcsok-a-betoltes-elott.md).

---

[← Összetett műveletek · feladatmondatok példákkal](README.md) · [Következő → „Más tranzakció ne módosíthassa” és „dobd tovább”](02-mas-tranzakcio-ne-modosithassa-es-dobd-tovabb.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/modositas.md)
