# Beszúrás, másolat és módosítás

[Behelyettesítési példák adattípus és szintaktikai hely szerint](../BEHELYETTESITES.md)

[Kezdőlap](../README.md) · [Feladatmondatok](../FELISMERES.md) · [Korábbi feladatsorok](../ZH/README.md)

**Ha ilyesmit olvasol:** Egyszerre; csak ha hiányzik; válogasd szét; frissítsd.

Azonosítsd a forrást, a cél táblát és az érintett sorok kulcsát. Írás előtt válaszd ki ugyanezeket a sorokat lekérdezéssel.

[Feladatmondatok részletes levezetése és próbák](PELDAK.md)

## Ugrás a szükséges lépéshez

- [Egyszerre több sor](#lepes-1)
- [Üres másolat és egyeztetés](#lepes-2)
- [Csak hiányzó kulcs](#lepes-3)
- [Dátum alapján szétválogatás](#lepes-4)
- [Célzott módosítás](#lepes-5)

<a id="lepes-1"></a>

## 1. Egyszerre több sor

```sql
INTO <tabla> (<oszlopok>) VALUES (<ertekek>)
```

Az INSERT ALL után minden új sorhoz egy INTO ág kerül. A végén SELECT 1 FROM dual szolgáltat egyetlen forrássort. Az n-edik érték az n-edik megadott oszlopba jut. Szöveg egyszeres idézőjelben, szám idézőjel nélkül áll.

<a id="lepes-2"></a>

## 2. Üres másolat és egyeztetés

```sql
CREATE TABLE <cel> AS SELECT * FROM <forras> WHERE 1 = 0
```

A csillag minden oszlopot kiválaszt. A mindig hamis feltétel miatt a cél üres lesz. PK és FK külön figyelmet igényel. A másolat létrehozása egyszeri DDL.

<a id="lepes-3"></a>

## 3. Csak hiányzó kulcs

```sql
MERGE INTO <cel> c USING <forras> f
ON (c.<kulcs> = f.<kulcs>)
```

A c és f a táblák rövid neve. A hiányzó kulcsot a WHEN NOT MATCHED THEN INSERT ág kezeli. Az oszloplista a célhoz, az értéklista a forráshoz tartozik. Kétszeri feltöltés után is ugyanannyi különböző kulcsot várj.

<a id="lepes-4"></a>

## 4. Dátum alapján szétválogatás

```sql
ADD_MONTHS(<datum>, <honapok>)
```

A negatív hónapszám visszafelé számol. A napi pontossághoz TRUNC használható. Az INSERT FIRST első igaz WHEN ága kapja a sort. Adj külön próbát a határ előtti, a határon levő és a határ utáni dátumhoz.

<a id="lepes-5"></a>

## 5. Célzott módosítás

```sql
UPDATE <tabla> a SET <oszlop> = <kifejezes>
WHERE <feltetel>
```

Bal oldalon a céloszlop neve áll, jobb oldalon az új érték. Kapcsolt sor meglétére EXISTS, összegküszöbhöz csoportosított forrás használható. Százalékos növelésnél 80 egység 10%-kal növelve 88. Ismételt futás újra módosít.
