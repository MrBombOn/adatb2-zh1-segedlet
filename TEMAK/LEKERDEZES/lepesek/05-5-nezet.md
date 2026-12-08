# 5. Nézet

[Vissza a START döntési pontjához](../../../START/04-lekerdezes.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../peldak/nezet.md)

```sql
CREATE OR REPLACE VIEW <nev> AS <lekerdezes>;
```

A név az új objektumé. Az AS utáni lekérdezést önmagában is futtasd le. A számított oszlopoknak adj nevet, például AS darab.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „A lekérdezés legyen újra használható nézetként.”

1. Előbb külön futtasd a nézetbe szánt SELECT-et. Nevezd el a számított kimeneti oszlopokat.
2. Készítsd el a nézetet, majd a nézet nevéből indított olvasással próbáld. A végeredmény megjelenítési sorrendjét a használó lekérdezésben add meg.
3. Ugyanabban a munkamenetben változtass egy próbaalapsort és olvasd vissza a normál nézetet. A várt változásnak látszania kell.

---

[← 4. Rendezett első sor](04-4-rendezett-elso-sor.md) · [Következő → Lekérdezések értelmezése · feladatmondatok példákkal](../ertelmezes/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/nezet.md)
