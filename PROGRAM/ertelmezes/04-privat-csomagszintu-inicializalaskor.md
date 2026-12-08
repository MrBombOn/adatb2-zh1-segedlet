# „Privát”, „csomagszintű”, „inicializáláskor”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Három döntésről van szó. A változó láthatósága megmondja, hivatkozhat-e rá a csomagon kívüli program. Az elhelyezése meghatározza, mely rutinok osztoznak rajta. Az inicializáló blokk a csomag első használatakor fut a munkamenetben.

```sql
<valtozo> := <kezdoertek>;
```

**A kódrészlet olvasása.** Az értékadás a csomagtörzs utolsó BEGIN részébe kerülhet. A privát változó deklarációja a törzsben legyen a rá hivatkozó rutinok előtt. A fejléc és törzs alprogram-aláírásait fordítási hibánál hasonlítsd össze.

**Próbáld ki.** Egy munkamenetben hívd meg kétszer a rutint, majd külön kapcsolatban is. A második munkamenet saját csomagállapottal indul.
