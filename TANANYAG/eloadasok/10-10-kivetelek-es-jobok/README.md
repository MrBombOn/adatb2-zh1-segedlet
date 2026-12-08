# 10. Kivételek és jobok

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A hiba kiírása, továbbadása és átalakítása eltérő hatást gyakorol a hívóra. Jobnál külön szemléld az eljárás üzleti eredményét és a Scheduler futási állapotát. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#utemezes)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Külön kódot kapjon a hibás adat és a hiányzó rekord.”

1. Írj két próbát: egy hiányzó azonosítót és egy létező azonosítót érvénytelen bemenettel. Mindkét esethez rendeld hozzá az elvárt kódot.
2. A deklarált kivételhez kapcsolt számot egyeztesd a ténylegesen kiváltott hibával. A kezelők között a neve szerint felismert eset előzze meg az általános ágat.
3. A hívó oldalán ellenőrizd a kódot is. A konzolos szöveg helyessége mellett a hívás sikeres vagy hibás befejezése külön megfigyelés.

**Hasonló művelet korábbi lapon:** [PROBA3 / 2. Közös hibacsomag](../../../GYAKORLAS/ZH/proba3/02-2-kozos-hibacsomag.md).

## Hogyan különböztessem meg a várt hibát a váratlantól?

~~~sql
DECLARE
  v NUMBER;
BEGIN
  SELECT 1 INTO v FROM dual WHERE 1=0;
EXCEPTION
  WHEN NO_DATA_FOUND THEN DBMS_OUTPUT.PUT_LINE('Hianyzik a kert sor');
  WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE(SQLERRM); RAISE;
END;
/
~~~

A várt hiány saját üzenetet kap. A WHERE 1=0 helyén valós feladatban kulcsfeltétel állhat. Ütemezett futásnál a konzol helyett tartós naplót használj.

---

[← 09. Triggerek és szekvenciák](../09-09-triggerek-es-szekvenciak/README.md) · [Következő → 11. Speciális nézetek és táblák](../11-11-specialis-nezetek-es-tablak/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/idozites.md)
