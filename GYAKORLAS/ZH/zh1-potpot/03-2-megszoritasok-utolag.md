# 2. Megszorítások utólag

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A táblák létrehozása után add hozzá az előírt kulcsokat, egyediséget és értékszabályt. Hivatkozott kulcsot az idegen kulcs előtt hozz létre.

**Szintaktikai kapaszkodó**

**Behelyettesítendő minta.** [Teljes példa és futtatási sorrend](../../../TEMAK/TABLA/peldak/kulcs.md)

```sql
ALTER TABLE <tabla> ADD CONSTRAINT <szabaly_neve> <szabaly>;
```

A szabály lehet PRIMARY KEY (<id>), UNIQUE (<nev>), CHECK (<ertek> > 0) vagy FOREIGN KEY (<fk>) REFERENCES <szulo>(<pk>). A név saját azonosító, például ck_minta_suly. A szülő hivatkozott kulcsa már létezzen.

**Önellenőrzés.** Nézd meg a szabályok nevét a USER_CONSTRAINTS nézetben. A nulla távolságot próbáld ki.

[Részletesen: Kulcs vagy ellenőrzés](../../../TEMAK/TABLA/README.md#lepes-2) · [Értelmezési példa: „Kötelező”, „egyedi”, „pozitív”](../../../TEMAK/TABLA/PELDAK.md#pelda-2)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Csak megengedett érték legyen, minden szabálynak legyen neve.”

1. Írj minden szabályhoz egy adatot, amely átlépné. A duplikált azonosító és a hiányzó szülő két külön próba.
2. A saját megszorításnevet a CONSTRAINT után írd, majd a kulcsot vagy a feltételt a szabály típusához illeszd.
3. Idegen kulcsnál előbb legyen hivatkozható szülőkulcs. Próbálj érvényes szülőt, majd ugyanabban a gyermekmezőben egy nem létező kulcsot.

**Hasonló művelet korábbi lapon:** [ZH1 / 3. Névvel ellátott megszorítások](../zh1/03-3-nevvel-ellatott-megszoritasok.md) · [ZH1-POT / 2. Kulcs, egyediség és névhossz](../zh1-pot/03-2-kulcs-egyediseg-es-nevhossz.md).

---

[← 1. Mezőtípusok kiválasztása](02-1-mezotipusok-kivalasztasa.md) · [Következő → 3. Adatok relatív dátumokkal](04-3-adatok-relativ-datumokkal.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/TABLA/peldak/kulcs.md)
