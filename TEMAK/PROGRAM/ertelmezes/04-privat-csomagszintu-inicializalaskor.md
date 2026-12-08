# „Privát”, „csomagszintű”, „inicializáláskor”

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Három döntésről van szó. A változó láthatósága megmondja, hivatkozhat-e rá a csomagon kívüli program. Az elhelyezése meghatározza, mely rutinok osztoznak rajta. Az inicializáló blokk a csomag első használatakor fut a munkamenetben.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/kurzor.md)

```sql
<valtozo> := <kezdoertek>;
```

**A kódrészlet olvasása.** Az értékadás a csomagtörzs utolsó BEGIN részébe kerülhet. A privát változó deklarációja a törzsben legyen a rá hivatkozó rutinok előtt. A fejléc és törzs alprogram-aláírásait fordítási hibánál hasonlítsd össze.

**Próbáld ki.** Egy munkamenetben hívd meg kétszer a rutint, majd külön kapcsolatban is. A második munkamenet saját csomagállapottal indul.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Legyen a csomagban egy közös alapérték.”

1. A fejléc alapján írj fel egy megengedett külső hívást. A csak belülről használt változót a törzsben deklaráld.
2. Az inicializálás kerüljön arra az útra, amely egyszer fut a csomag példányosításakor. Minden normál művelet saját alprogramba kerüljön.
3. Hívd meg kétszer ugyanabban a kapcsolatban, majd új kapcsolatban is. A munkamenetek csomagállapota elkülönül.

**Hasonló művelet korábbi lapon:** [PROBA2 / 4. Csomag és három művelet](../../../GYAKORLAS/ZH/proba2/04-4-csomag-es-harom-muvelet.md) · [ZH2 / 4. Óradíjkezelő csomag](../../../GYAKORLAS/ZH/zh2/04-4-oradijkezelo-csomag.md).

---

[← „A kurzor kezelését az Oracle végezze”](03-a-kurzor-kezeleset-az-oracle-vegezze.md) · [Következő → PL/SQL vezérlés és kimenet · feladatmondatok példákkal](../PELDAK.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kurzor.md)
