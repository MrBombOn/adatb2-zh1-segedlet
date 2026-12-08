# 2. Zárolás és hiba

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/modositas.md)

```sql
FOR UPDATE
PRAGMA EXCEPTION_INIT(<nev>, <negativ_kod>);
```

A FOR UPDATE az érintett rekordot kiválasztó SELECT végére kerül. A külön szereplő PRAGMA a deklarációba kerül és hibanevet társít kódhoz. Azonos rekord két munkamenetes módosításával vizsgáld a zárat. A tranzakció lezárása oldja fel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Másik tranzakció ne tudja közben átírni.”

1. Válassz ki egy azonosítót két külön munkamenethez. Az elsőben a célzott sor olvasásával együtt kérd a zárat.
2. A másodikból ugyanazt a kulcsot próbáld meg. A NOWAIT azonnal jelez, a sima zárolás várakozhat.
3. Zárd le az első tranzakciót, majd ismételd meg a második próbát. Egy másik kulccsal végzett próba segít elkülöníteni a sorok hatását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 3. Zárolt módosítás és továbbadott hiba](../../../GYAKORLAS/ZH/proba3/03-3-zarolt-modositas-es-tovabbadott-hiba.md).

---

[← 1. Szekvencia és trigger](01-1-szekvencia-es-trigger.md) · [Következő → 3. Bind és több eredménysor](03-3-bind-es-tobb-eredmenysor.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/modositas.md)
