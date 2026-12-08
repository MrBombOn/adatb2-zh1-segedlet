# 1. Típus és paraméter nélküli konstruktor

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Az attribútumok típusát a forrásmezőkből vezesd le. A konstruktor deklarációja és megvalósítása külön type spec és body egységbe kerül.

**Szintaktikai kapaszkodó**

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../TEMAK/TIPUS/peldak/objektum.md)

```sql
CONSTRUCTOR FUNCTION <tipus>(<parameter> VARCHAR2) RETURN SELF AS RESULT
```

A neve a típus nevével egyezik. A törzsben SELF.<attribútum> kapja az értéket. Paraméter nélküli konstruktornál nincs formális paraméter. Saját konstruktorból az egyszerű RETURN; tér vissza.

**Önellenőrzés.** Fordítás után hívd meg argumentum nélkül. Vizsgáld az objektum egy attribútumát.

[Részletesen: Konstruktor](../../../TEMAK/TIPUS/README.md#lepes-1) · [Értelmezési példa: „Csak két paramétert várjon”](../../../TEMAK/TIPUS/PELDAK.md#pelda-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Kevesebb bemenetből állíts elő teljes objektumot.”

1. Két oszlopba írd a konstruktor bemeneteit és a létrejövő attribútumokat. Minden attribútumhoz jelöld az adatforrást.
2. A típus deklarációjában és törzsében egyeztesd az aláírást. Az attribútumra SELF.<mező> alakban hivatkozhatsz.
3. Egy példányon ellenőrizd külön a bemenetből másolt és az alapértékkel beállított mezőt.

**Hasonló művelet korábbi lapon:** [ZH2 / 1. Objektum, rövid konstruktor és listatípus](../zh2/01-1-objektum-rovid-konstruktor-es-listatipus.md) · [ZH2-POT / 1. Kétparaméteres konstruktor](../zh2-pot/01-1-ketparameteres-konstruktor.md).

---

[← Próba ZH2 · objektumok és készlet](README.md) · [Következő → 2. Egy objektumot visszaadó függvény](02-2-egy-objektumot-visszaado-fuggveny.md) · [Következő → 2. Egy objektumot visszaadó függvény](02-2-egy-objektumot-visszaado-fuggveny.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/TIPUS/peldak/objektum.md)
