# 3. Névvel ellátott megszorítások

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Írd fel külön az elsődleges kulcsokat, a két tábla közötti hivatkozást, az egyediséget és a pozitivitási szabályt. A névben jelenjen meg a tábla vagy mező és a szabály fajtája.

**Szintaktikai kapaszkodó**

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../../TEMAK/TABLA/peldak/kulcs.md)

```sql
ALTER TABLE <tabla> ADD CONSTRAINT <szabaly_neve> <szabaly>;
```

A szabály lehet PRIMARY KEY (<id>), UNIQUE (<nev>), CHECK (<ertek> > 0) vagy FOREIGN KEY (<fk>) REFERENCES <szulo>(<pk>). A név saját azonosító, például ck_minta_suly. A szülő hivatkozott kulcsa már létezzen.

**Önellenőrzés.** Próbálj azonos nevet két külön kulccsal, nulla árat és hiányzó szülőre mutató sort. Mindegyik másik szabályt próbál ki.

[Részletesen: Kulcs vagy ellenőrzés](../../../TEMAK/TABLA/README.md#lepes-2) · [Értelmezési példa: „Kötelező”, „egyedi”, „pozitív”](../../../TEMAK/TABLA/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Csak megengedett érték legyen, minden szabálynak legyen neve.”

1. Írj minden szabályhoz egy adatot, amely átlépné. A duplikált azonosító és a hiányzó szülő két külön próba.
2. A saját megszorításnevet a CONSTRAINT után írd, majd a kulcsot vagy a feltételt a szabály típusához illeszd.
3. Idegen kulcsnál előbb legyen hivatkozható szülőkulcs. Próbálj érvényes szülőt, majd ugyanabban a gyermekmezőben egy nem létező kulcsot.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 2. Kulcs, egyediség és névhossz](../zh1-pot/03-2-kulcs-egyediseg-es-nevhossz.md) · [ZH1-POTPOT / 2. Megszorítások utólag](../zh1-potpot/03-2-megszoritasok-utolag.md).

---

[← 2. Két összefüggő tábla](02-2-ket-osszefuggo-tabla.md) · [Következő → 4. Öt-öt kapcsolódó sor](04-4-ot-ot-kapcsolodo-sor.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/TABLA/peldak/kulcs.md)
