# ZH1 pót · könyvtári feladattípusok

[Összes feladatsor](README.md) · [Kezdőlap](../README.md)

- [0. Séma és jogok](#feladat-0)
- [1. Szülő és eseménytábla](#feladat-1)
- [2. Kulcs, egyediség és névhossz](#feladat-2)
- [3. Egy utasítás két célra](#feladat-3)
- [4. Kapcsolattól függő áremelés](#feladat-4)
- [5. Csoportösszeg és sorszám minden sor mellett](#feladat-5)
- [6. Nulla darab, szövegszűrés és felső küszöb](#feladat-6)

<a id="feladat-0"></a>

## 0. Séma és jogok

**Hogyan indulj el?** Nézd meg, létezik-e a megadott gyakorlóséma, és melyik kapcsolattal végezhető az előkészítés. A saját objektumokat az új kapcsolatban hozd létre.

**Szintaktikai kapaszkodó**

```sql
PRAGMA EXCEPTION_INIT(<kivetel>, -1918);
```

Csak külön kért törlésnél, eldobható gyakorlósémában használd. Admin kapcsolatban ellenőrizd a célnevet. A hiányzó felhasználó hibáját nevesített kivételhez lehet kötni. Egyéb hiba állítsa meg a folyamatot. A DROP USER ... CASCADE a séma objektumait is törli.

**Önellenőrzés.** Olvasd vissza a felhasználó nevét.

[Részletesen: Ismételhető előkészítés](../SEMA/README.md#lepes-5) · [Értelmezési példa: „Ha már létezik” vagy „bármennyiszer futtatható”](../SEMA/PELDAK.md#pelda-3)

<a id="feladat-1"></a>

## 1. Szülő és eseménytábla

**Hogyan indulj el?** Különítsd el az egyszer tárolt törzsadatot az egyes kölcsönzések eseményadataitól. A dátum és az olvasó például az eseményt jellemzi.

**Szintaktikai kapaszkodó**

```sql
CREATE TABLE <tabla> (
  <oszlop1> <tipus1>,
  <oszlop2> <tipus2>
)
```

A zárójelben oszlopnév és típus párok állnak. Az utolsó pár után nincs vessző. Egy oszlop például cimke VARCHAR2(40 CHAR). NUMBER(6,3) összesen hat számjegyet enged, ebből hármat a tizedesjel után. A DATE időrészt is tárol.

**Önellenőrzés.** Egy szülőhöz két eseménysor is kapcsolható legyen.

[Részletesen: Oszlopdefiníció](../TABLA/README.md#lepes-1) · [Értelmezési példa: „Tároljuk” és „egy elemhez több esemény tartozhat”](../TABLA/PELDAK.md#pelda-1)

<a id="feladat-2"></a>

## 2. Kulcs, egyediség és névhossz

**Hogyan indulj el?** A szöveg minimális hosszához a LENGTH kifejezést használhatod egy CHECK feltételben. A kötelezőség külön oszlopszabály.

**Szintaktikai kapaszkodó**

```sql
ALTER TABLE <tabla> ADD CONSTRAINT <szabaly_neve> <szabaly>
```

A szabály lehet PRIMARY KEY (<id>), UNIQUE (<nev>), CHECK (<ertek> > 0) vagy FOREIGN KEY (<fk>) REFERENCES <szulo>(<pk>). A név saját azonosító, például ck_minta_suly. A szülő hivatkozott kulcsa már létezzen.

**Önellenőrzés.** Ha a minimum tíz, próbálj kilenc- és tízkarakteres, illetve hiányzó értéket.

[Részletesen: Kulcs vagy ellenőrzés](../TABLA/README.md#lepes-2) · [Értelmezési példa: „Kötelező”, „egyedi”, „pozitív”](../TABLA/PELDAK.md#pelda-2)

<a id="feladat-3"></a>

## 3. Egy utasítás két célra

**Hogyan indulj el?** A szülőhöz és az eseményhez külön INTO ág tartozik. Az aktuális nap éjféli értéke TRUNC(SYSDATE). A lejárathoz számolj jövőbeli napot.

**Szintaktikai kapaszkodó**

```sql
INTO <tabla> (<oszlopok>) VALUES (<ertekek>)
```

Az INSERT ALL után minden új sorhoz egy INTO ág kerül. A végén SELECT 1 FROM dual szolgáltat egyetlen forrássort. Az n-edik érték az n-edik megadott oszlopba jut. Szöveg egyszeres idézőjelben, szám idézőjel nélkül áll.

**Önellenőrzés.** Mindkét táblában legyen elég sor. Jelenítsd meg a dátumot időrésszel együtt, és ellenőrizd a lejárat sorrendjét.

[Részletesen: Egyszerre több sor](../ADAT/README.md#lepes-1) · [Értelmezési példa: „Félévnél régebbi” és „a mai nap”](../ADAT/PELDAK.md#pelda-2)

<a id="feladat-4"></a>

## 4. Kapcsolattól függő áremelés

**Hogyan indulj el?** Az emelendő adat a szülőben van. Egy hozzá tartozó esemény már elég a feltételhez. Az eredeti értékből számold az újat.

**Szintaktikai kapaszkodó**

```sql
UPDATE <tabla> a SET <oszlop> = <kifejezes>
WHERE <feltetel>
```

Bal oldalon a céloszlop neve áll, jobb oldalon az új érték. Kapcsolt sor meglétére EXISTS, összegküszöbhöz csoportosított forrás használható. Százalékos növelésnél 80 egység 10%-kal növelve 88. Ismételt futás újra módosít.

**Önellenőrzés.** Két kapcsolt esemény mellett is csak egyszer emelkedjen az ár. A kapcsolattal nem rendelkező sor őrizze meg az értékét.

[Részletesen: Célzott módosítás](../ADAT/README.md#lepes-5) · [Értelmezési példa: „Növeld valamennyivel” és „legyen az új érték”](../ADAT/PELDAK.md#pelda-3)

<a id="feladat-5"></a>

## 5. Csoportösszeg és sorszám minden sor mellett

**Hogyan indulj el?** Két analitikus kifejezést tervezz. Mindkettő ugyanazon kategóriánál indul újra. Csak a sorszám igényli az ár szerinti sorrendet.

**Szintaktikai kapaszkodó**

```sql
ROW_NUMBER() OVER (PARTITION BY <csoport> ORDER BY <ertek> DESC, <kulcs>)
```

Azonos csoporton belül indul újra a számláló. Az egyedi második kulcs holtversenynél dönt. Összeghez SUM(<ertek>) OVER (PARTITION BY <csoport>) használható.

**Önellenőrzés.** Ha az egyik csoportban 8 és 12 az ár, mindkét sor mellett 20 az összeg. A nagyobb ár sorszáma legyen 1.

[Részletesen: Sorszám sorvesztés nélkül](../LEKERDEZES/README.md#lepes-3) · [Értelmezési példa: „Csoportonként” és „minden sor mellett”](../LEKERDEZES/PELDAK.md#pelda-2)

<a id="feladat-6"></a>

## 6. Nulla darab, szövegszűrés és felső küszöb

**Hogyan indulj el?** Először kapcsold a gyerekeket a szülőhöz. A címben keresett karaktert a szülőn szűrd. A darabszámra vonatkozó szűréshez már a csoport eredményét használd.

**Szintaktikai kapaszkodó**

```sql
LEFT JOIN <gyerek> g ON g.<fk> = s.<pk>
```

Az s a FROM-ban felvett szülő. Ha nincs gyerek, a szülő megmarad, g oszlopai NULL-ok. Egy szülő három gyerekkel három kapcsolt sort ad.

**Önellenőrzés.** Tesztelj megfelelő című szülőt nulla, kettő és három kapcsolattal. A szigorú felső korlát egyenlőség esetén kizár.

[Részletesen: Kapcsolás](../LEKERDEZES/README.md#lepes-1) · [Értelmezési példa: „Legalább”, „kevesebb mint”, „csak azok a csoportok”](../LEKERDEZES/PELDAK.md#pelda-3)
