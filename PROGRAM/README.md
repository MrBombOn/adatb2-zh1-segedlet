# Függvény, eljárás, kurzor és csomag

[Behelyettesítési példák adattípus és szintaktikai hely szerint](../BEHELYETTESITES.md)

[Kezdőlap](../README.md) · [Feladatmondatok](../FELISMERES.md) · [Korábbi feladatsorok](../ZH/README.md)

**Ha ilyesmit olvasol:** Adja vissza; írja ki; járja be; inicializálja.

Írd fel a program bemenetét, a kimenet típusát és a nulla találat esetét. A fordítás sikere után hívd is meg a programot.

[Feladatmondatok részletes levezetése és próbák](PELDAK.md)

## Ugrás a szükséges lépéshez

- [Egy sor és kivételek](#lepes-1)
- [Háromféle kimenet](#lepes-2)
- [Kurzoros bejárás](#lepes-3)
- [Csomag és inicializálás](#lepes-4)

<a id="lepes-1"></a>

## 1. Egy sor és kivételek

```sql
SELECT <oszlop> INTO <valtozo> FROM <tabla> WHERE <feltetel>;
```

A változót előzetesen deklaráld. Egy találatnál megkapja az értéket. Nulla találat NO_DATA_FOUND, több találat TOO_MANY_ROWS. A csoportosítás nélküli COUNT(*) üres halmazon is egy sort ad.

<a id="lepes-2"></a>

## 2. Háromféle kimenet

```sql
RETURN <ertek>;
<p_kimenet> := <ertek>;
DBMS_OUTPUT.PUT_LINE(<szoveg>);
```

Az első sor függvényérték, a második OUT paraméterhez rendelés, a harmadik konzolos üzenet. A feladat igéje alapján válassz. Az OUT helyére a hívó változót ad, így az eljárás befejezése után is eléri az eredményt.

<a id="lepes-3"></a>

## 3. Kurzoros bejárás

```sql
CURSOR <kurzor> IS <lekerdezes>;
FOR r IN <kurzor> LOOP
```

Első sor a deklarációba, második a végrehajtható részbe kerül. Az r egy eredménysor, a mezőt r.<oszlop> formában éred el. A ciklust END LOOP zárja. Implicit kurzoros FOR esetében a név helyén a zárójelezett lekérdezés áll.

<a id="lepes-4"></a>

## 4. Csomag és inicializálás

```sql
CREATE OR REPLACE PACKAGE <nev> AS
-- külön fordítási egység kezdete:
CREATE OR REPLACE PACKAGE BODY <nev> AS
```

A fejlécben szerepelnek a nyilvános alprogramok aláírásai. A megvalósítás a törzsbe kerül, ugyanazokkal a paraméternevekkel és típusokkal. Privát változó a törzs deklarációjába, az első használatkor végzendő értékadás a törzs legvégén lévő BEGIN részbe kerül.
