# 2. Kulcs, egyediség és névhossz

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A szöveg minimális hosszához a LENGTH kifejezést használhatod egy CHECK feltételben. A kötelezőség külön oszlopszabály.

**Szintaktikai kapaszkodó**

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../../TEMAK/TABLA/peldak/kulcs.md)

```sql
ALTER TABLE <tabla> ADD CONSTRAINT <szabaly_neve> <szabaly>;
```

A szabály lehet PRIMARY KEY (<id>), UNIQUE (<nev>), CHECK (<ertek> > 0) vagy FOREIGN KEY (<fk>) REFERENCES <szulo>(<pk>). A név saját azonosító, például ck_minta_suly. A szülő hivatkozott kulcsa már létezzen.

**Önellenőrzés.** Ha a minimum tíz, próbálj kilenc- és tízkarakteres, illetve hiányzó értéket.

[Részletesen: Kulcs vagy ellenőrzés](../../../TEMAK/TABLA/README.md#lepes-2) · [Értelmezési példa: „Kötelező”, „egyedi”, „pozitív”](../../../TEMAK/TABLA/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Csak megengedett érték legyen, minden szabálynak legyen neve.”

1. Írj minden szabályhoz egy adatot, amely átlépné. A duplikált azonosító és a hiányzó szülő két külön próba.
2. A saját megszorításnevet a CONSTRAINT után írd, majd a kulcsot vagy a feltételt a szabály típusához illeszd.
3. Idegen kulcsnál előbb legyen hivatkozható szülőkulcs. Próbálj érvényes szülőt, majd ugyanabban a gyermekmezőben egy nem létező kulcsot.

**Hasonló művelet korábbi lapon:** [ZH1 / 3. Névvel ellátott megszorítások](../zh1/03-3-nevvel-ellatott-megszoritasok.md) · [ZH1-POTPOT / 2. Megszorítások utólag](../zh1-potpot/03-2-megszoritasok-utolag.md).

---

[← 1. Szülő és eseménytábla](02-1-szulo-es-esemenytabla.md) · [Következő → 3. Egy utasítás két célra](04-3-egy-utasitas-ket-celra.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/TABLA/peldak/kulcs.md)
