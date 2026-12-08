# Próba ZH2 · objektumok és készlet

[Összes feladatsor](README.md) · [Kezdőlap](../README.md)

- [1. Típus és paraméter nélküli konstruktor](#feladat-1)
- [2. Egy objektumot visszaadó függvény](#feladat-2)
- [3. Nevek 0, 1 vagy több kapcsolatnál](#feladat-3)
- [4. Csomag és három művelet](#feladat-4)

<a id="feladat-1"></a>

## 1. Típus és paraméter nélküli konstruktor

**Hogyan indulj el?** Az attribútumok típusát a forrásmezőkből vezesd le. A konstruktor deklarációja és megvalósítása külön type spec és body egységbe kerül.

**Szintaktikai kapaszkodó**

```sql
CONSTRUCTOR FUNCTION <tipus>(<parameter> VARCHAR2) RETURN SELF AS RESULT
```

A neve a típus nevével egyezik. A törzsben SELF.<attribútum> kapja az értéket. Paraméter nélküli konstruktornál nincs formális paraméter. Saját konstruktorból az egyszerű RETURN; tér vissza.

**Önellenőrzés.** Fordítás után hívd meg argumentum nélkül. Vizsgáld az objektum egy attribútumát.

[Részletesen: Konstruktor](../TIPUS/README.md#lepes-1) · [Értelmezési példa: „Csak két paramétert várjon”](../TIPUS/PELDAK.md#pelda-1)

<a id="feladat-2"></a>

## 2. Egy objektumot visszaadó függvény

**Hogyan indulj el?** Egy azonosító egy találatát alakítsd objektummá. A hiányzó sorhoz a feladat külön példányt rendel, a túl sok sor ága más eredményt kíván.

**Szintaktikai kapaszkodó**

```sql
SELECT <oszlop> INTO <valtozo> FROM <tabla> WHERE <feltetel>;
```

A változót előzetesen deklaráld. Egy találatnál megkapja az értéket. Nulla találat NO_DATA_FOUND, több találat TOO_MANY_ROWS. A csoportosítás nélküli COUNT(*) üres halmazon is egy sort ad.

**Önellenőrzés.** Meglévő és hiányzó kulccsal is hívd meg. Elsődleges kulcson a többtalálatos ág normál adatokkal nem idézhető elő.

[Részletesen: Egy sor és kivételek](../PROGRAM/README.md#lepes-1) · [Értelmezési példa: „Nincs találat” és „nincs kapcsolt sora”](../PROGRAM/PELDAK.md#pelda-2)

<a id="feladat-3"></a>

## 3. Nevek 0, 1 vagy több kapcsolatnál

**Hogyan indulj el?** Az azonosító alapján ugyanazt a halmazt használd a számoláshoz és a nevek előállításához. Írd fel külön a három ág kívánt eredménytípusát. A több név rendezése a listán belül történik.

**Szintaktikai kapaszkodó**

```sql
COUNT(g.<pk>)
LISTAGG(<szoveg>, '<jel>') WITHIN GROUP (ORDER BY <rendezes>)
```

Ezek SELECT-listába illő külön kifejezések. A nem üres gyerekkulcsok számolása üres szülőnél 0. Az elválasztó lehet például '/' vagy '|'. A GROUP BY felsorolja az egy csoportot kijelölő oszlopokat. A HAVING az elkészült csoportokat szűri.

**Önellenőrzés.** Az egyetlen név után ne legyen elválasztó. Több névnél a rendezést eltérő beszúrási sorrenddel próbáld.

[Részletesen: Csoport és lista](../LEKERDEZES/README.md#lepes-2) · [Értelmezési példa: „Csoportonként” és „minden sor mellett”](../LEKERDEZES/PELDAK.md#pelda-2)

<a id="feladat-4"></a>

## 4. Csomag és három művelet

**Hogyan indulj el?** Először az alapérték inicializálását tervezd meg. Az első függvény két számból képez értéket és külön hibakódokat ad. A második rutin küszöb alapján módosít, hibát a konzolra ír. A harmadik egy törzsadat után bejárja a kapcsolt neveket.

**Szintaktikai kapaszkodó**

```sql
CREATE OR REPLACE PACKAGE <nev> AS
-- külön fordítási egység kezdete:
CREATE OR REPLACE PACKAGE BODY <nev> AS
```

A fejlécben szerepelnek a nyilvános alprogramok aláírásai. A megvalósítás a törzsbe kerül, ugyanazokkal a paraméternevekkel és típusokkal. Privát változó a törzs deklarációjába, az első használatkor végzendő értékadás a törzs legvégén lévő BEGIN részbe kerül.

**Önellenőrzés.** A három rutint külön hívd meg. Próbálj hiányzó kulcsot, pontosan küszöbön álló sort és több kapcsolt nevet.

[Részletesen: Csomag és inicializálás](../PROGRAM/README.md#lepes-4) · [Értelmezési példa: „Privát”, „csomagszintű”, „inicializáláskor”](../PROGRAM/PELDAK.md#pelda-4)
