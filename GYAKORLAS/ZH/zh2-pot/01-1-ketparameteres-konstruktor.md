# 1. Kétparaméteres konstruktor

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A nevet és az azonosító szöveget a paraméterekből kapja a példány, a harmadik attribútum előírt kezdőértékből származik. Ezután külön SQL listatípust kell létrehozni.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/TIPUS/peldak/objektum.md)

```sql
CONSTRUCTOR FUNCTION <tipus>(<parameter> VARCHAR2) RETURN SELF AS RESULT
```

A neve a típus nevével egyezik. A törzsben SELF.<attribútum> kapja az értéket. Paraméter nélküli konstruktornál nincs formális paraméter. Saját konstruktorból az egyszerű RETURN; tér vissza.

**Önellenőrzés.** A rövid konstruktor próbahívásánál ellenőrizd az alapértéket. A normál adatsoroknál a tényleges díjat is őrizd meg.

[Részletesen: Konstruktor](../../../TEMAK/TIPUS/README.md#lepes-1) · [Értelmezési példa: „Csak két paramétert várjon”](../../../TEMAK/TIPUS/PELDAK.md#pelda-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Kevesebb bemenetből állíts elő teljes objektumot.”

1. Két oszlopba írd a konstruktor bemeneteit és a létrejövő attribútumokat. Minden attribútumhoz jelöld az adatforrást.
2. A típus deklarációjában és törzsében egyeztesd az aláírást. Az attribútumra SELF.<mező> alakban hivatkozhatsz.
3. Egy példányon ellenőrizd külön a bemenetből másolt és az alapértékkel beállított mezőt.

**Hasonló művelet korábbi lapon:** [PROBA2 / 1. Típus és paraméter nélküli konstruktor](../proba2/01-1-tipus-es-parameter-nelkuli-konstruktor.md) · [ZH2 / 1. Objektum, rövid konstruktor és listatípus](../zh2/01-1-objektum-rovid-konstruktor-es-listatipus.md).

---

[← ZH2 pót · bérlések és csomagállapot](README.md) · [Következő → 2. Hiányzó szülő és üres lista](02-2-hianyzo-szulo-es-ures-lista.md) · [Következő → 2. Hiányzó szülő és üres lista](02-2-hianyzo-szulo-es-ures-lista.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/TIPUS/peldak/objektum.md)
