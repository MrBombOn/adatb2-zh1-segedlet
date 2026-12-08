# ZH1 pótpót · összetett SQL

[Összes feladatsor](README.md) · [Kezdőlap](../README.md)

- [0. Ismételhető séma-előkészítés](#feladat-0)
- [1. Mezőtípusok kiválasztása](#feladat-1)
- [2. Megszorítások utólag](#feladat-2)
- [3. Adatok relatív dátumokkal](#feladat-3)
- [4. Rendezett lista, kétféle bekerülési ok](#feladat-4)
- [5. Összesített teljesítmény alapján frissítés](#feladat-5)
- [6. Darabszám és feltételes pontozás](#feladat-6)

<a id="feladat-0"></a>

## 0. Ismételhető séma-előkészítés

**Hogyan indulj el?** Gondold végig mindkét induló állapotot. Ha létezik a kijelölt tesztséma, az előkészítés más útvonalat igényel, mint amikor hiányzik. Csak az elvárt hiányhibát kezeld.

**Szintaktikai kapaszkodó**

```sql
PRAGMA EXCEPTION_INIT(<kivetel>, -1918);
```

Csak külön kért törlésnél, eldobható gyakorlósémában használd. Admin kapcsolatban ellenőrizd a célnevet. A hiányzó felhasználó hibáját nevesített kivételhez lehet kötni. Egyéb hiba állítsa meg a folyamatot. A DROP USER ... CASCADE a séma objektumait is törli.

**Önellenőrzés.** A második teljes előkészítés is ugyanabba a tiszta induló állapotba vezessen.

[Részletesen: Ismételhető előkészítés](../SEMA/README.md#lepes-5) · [Értelmezési példa: „Ha már létezik” vagy „bármennyiszer futtatható”](../SEMA/PELDAK.md#pelda-3)

<a id="feladat-1"></a>

## 1. Mezőtípusok kiválasztása

**Hogyan indulj el?** A telefon szövegként megtartja a vezető nullát. A járműkódhoz egy karakter kell. A távolság típusánál a teljes számjegyszámot és a tizedesek számát külön olvasd ki.

**Szintaktikai kapaszkodó**

```sql
CREATE TABLE <tabla> (
  <oszlop1> <tipus1>,
  <oszlop2> <tipus2>
)
```

A zárójelben oszlopnév és típus párok állnak. Az utolsó pár után nincs vessző. Egy oszlop például cimke VARCHAR2(40 CHAR). NUMBER(6,3) összesen hat számjegyet enged, ebből hármat a tizedesjel után. A DATE időrészt is tárol.

**Önellenőrzés.** Próbálj három tizedesjegyű adatot és vezető nullás telefonszámot.

[Részletesen: Oszlopdefiníció](../TABLA/README.md#lepes-1) · [Értelmezési példa: „Összesen hat számjegy, három tizedes”](../TABLA/PELDAK.md#pelda-3)

<a id="feladat-2"></a>

## 2. Megszorítások utólag

**Hogyan indulj el?** A táblák létrehozása után add hozzá az előírt kulcsokat, egyediséget és értékszabályt. Hivatkozott kulcsot az idegen kulcs előtt hozz létre.

**Szintaktikai kapaszkodó**

```sql
ALTER TABLE <tabla> ADD CONSTRAINT <szabaly_neve> <szabaly>
```

A szabály lehet PRIMARY KEY (<id>), UNIQUE (<nev>), CHECK (<ertek> > 0) vagy FOREIGN KEY (<fk>) REFERENCES <szulo>(<pk>). A név saját azonosító, például ck_minta_suly. A szülő hivatkozott kulcsa már létezzen.

**Önellenőrzés.** Nézd meg a szabályok nevét a USER_CONSTRAINTS nézetben. A nulla távolságot próbáld ki.

[Részletesen: Kulcs vagy ellenőrzés](../TABLA/README.md#lepes-2) · [Értelmezési példa: „Kötelező”, „egyedi”, „pozitív”](../TABLA/PELDAK.md#pelda-2)

<a id="feladat-3"></a>

## 3. Adatok relatív dátumokkal

**Hogyan indulj el?** Tervezd meg a pár nélküli szülőt már az adatok összeállításánál. A dátumot a futtatás napjából számítsd. Egy naptári hónap hossza változik.

**Szintaktikai kapaszkodó**

```sql
ADD_MONTHS(<datum>, <honapok>)
```

A negatív hónapszám visszafelé számol. A napi pontossághoz TRUNC használható. Az INSERT FIRST első igaz WHEN ága kapja a sort. Adj külön próbát a határ előtti, a határon levő és a határ utáni dátumhoz.

**Önellenőrzés.** Ellenőrizd az éjfélt, a hónapeltolást és a pár nélküli sor meglétét.

[Részletesen: Dátum alapján szétválogatás](../ADAT/README.md#lepes-4) · [Értelmezési példa: „Félévnél régebbi” és „a mai nap”](../ADAT/PELDAK.md#pelda-2)

<a id="feladat-4"></a>

## 4. Rendezett lista, kétféle bekerülési ok

**Hogyan indulj el?** Kódonként egy sor kell. A neveket a listán belül rendezd. A csoport darabszámához kötött és a kódhoz kötött feltétel között a szöveg szerinti VAGY kapcsolatot vizsgáld.

**Szintaktikai kapaszkodó**

```sql
COUNT(g.<pk>)
LISTAGG(<szoveg>, '<jel>') WITHIN GROUP (ORDER BY <rendezes>)
```

Ezek SELECT-listába illő külön kifejezések. A nem üres gyerekkulcsok számolása üres szülőnél 0. Az elválasztó lehet például '/' vagy '|'. A GROUP BY felsorolja az egy csoportot kijelölő oszlopokat. A HAVING az elkészült csoportokat szűri.

**Önellenőrzés.** Próbálj különleges kódot egyetlen taggal és más kódot kettővel. Mindkét bekerülési ok működjön.

[Részletesen: Csoport és lista](../LEKERDEZES/README.md#lepes-2) · [Értelmezési példa: „Legalább”, „kevesebb mint”, „csak azok a csoportok”](../LEKERDEZES/PELDAK.md#pelda-3)

<a id="feladat-5"></a>

## 5. Összesített teljesítmény alapján frissítés

**Hogyan indulj el?** Előbb külön lekérdezésben kapj kulcsonként egy távolságösszeget. Az összeg szabja meg a jogosultságot és az új összeg alapját. Ugyanahhoz a szülőhöz rendeld vissza az eredményt.

**Szintaktikai kapaszkodó**

```sql
UPDATE <tabla> a SET <oszlop> = <kifejezes>
WHERE <feltetel>
```

Bal oldalon a céloszlop neve áll, jobb oldalon az új érték. Kapcsolt sor meglétére EXISTS, összegküszöbhöz csoportosított forrás használható. Százalékos növelésnél 80 egység 10%-kal növelve 88. Ismételt futás újra módosít.

**Önellenőrzés.** Mérj a küszöb alatt, pontosan rajta és felette. A határ alatti szülő korábbi értéke maradjon meg.

[Részletesen: Célzott módosítás](../ADAT/README.md#lepes-5) · [Értelmezési példa: „Növeld valamennyivel” és „legyen az új érték”](../ADAT/PELDAK.md#pelda-3)

<a id="feladat-6"></a>

## 6. Darabszám és feltételes pontozás

**Hogyan indulj el?** A gyerekkulcsok darabszáma és a hosszú utak után járó pont két külön kifejezés. Pontozáshoz minden kapcsolt soron kérdezd meg, igaz-e a feltétel. A két rendezési szempont sorrendjét tartsd meg.

**Szintaktikai kapaszkodó**

```sql
LEFT JOIN <gyerek> g ON g.<fk> = s.<pk>
```

Az s a FROM-ban felvett szülő. Ha nincs gyerek, a szülő megmarad, g oszlopai NULL-ok. Egy szülő három gyerekkel három kapcsolt sort ad.

**Önellenőrzés.** Két útnál, amelyekből egy hosszabb a küszöbnél, kettő a darab és egy a pont. Pár nélkül mindkét mutató nulla.

[Részletesen: Kapcsolás](../LEKERDEZES/README.md#lepes-1) · [Értelmezési példa: „Minden szülő, akkor is, ha nulla”](../LEKERDEZES/PELDAK.md#pelda-1)
