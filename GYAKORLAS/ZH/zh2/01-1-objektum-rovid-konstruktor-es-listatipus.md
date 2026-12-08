# 1. Objektum, rövid konstruktor és listatípus

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Az objektumnak több attribútuma van, mint a saját konstruktor bemeneteinek. Írd fel, melyik attribútum származik paraméterből, és melyik kap alapértéket. Csak lefordult elemtípusra építs listát.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/TIPUS/peldak/objektum.md)

```sql
CONSTRUCTOR FUNCTION <tipus>(<parameter> VARCHAR2) RETURN SELF AS RESULT
```

A neve a típus nevével egyezik. A törzsben SELF.<attribútum> kapja az értéket. Paraméter nélküli konstruktornál nincs formális paraméter. Saját konstruktorból az egyszerű RETURN; tér vissza.

**Önellenőrzés.** Két bemenettel hozd létre az objektumot, majd külön ellenőrizd a harmadik mezőt.

[Részletesen: Konstruktor](../../../TEMAK/TIPUS/README.md#lepes-1) · [Értelmezési példa: „Csak két paramétert várjon”](../../../TEMAK/TIPUS/PELDAK.md#pelda-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Kevesebb bemenetből állíts elő teljes objektumot.”

1. Két oszlopba írd a konstruktor bemeneteit és a létrejövő attribútumokat. Minden attribútumhoz jelöld az adatforrást.
2. A típus deklarációjában és törzsében egyeztesd az aláírást. Az attribútumra SELF.<mező> alakban hivatkozhatsz.
3. Egy példányon ellenőrizd külön a bemenetből másolt és az alapértékkel beállított mezőt.

**Hasonló művelet korábbi lapon:** [PROBA2 / 1. Típus és paraméter nélküli konstruktor](../proba2/01-1-tipus-es-parameter-nelkuli-konstruktor.md) · [ZH2-POT / 1. Kétparaméteres konstruktor](../zh2-pot/01-1-ketparameteres-konstruktor.md).

---

[← ZH2 · projektek és részvételek](README.md) · [Következő → 2. Dolgozóhoz tartozó objektumlista](02-2-dolgozohoz-tartozo-objektumlista.md) · [Következő → 2. Dolgozóhoz tartozó objektumlista](02-2-dolgozohoz-tartozo-objektumlista.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/TIPUS/peldak/objektum.md)
