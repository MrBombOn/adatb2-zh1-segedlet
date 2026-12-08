# ZH1 · alap SQL

[Összes feladatsor](README.md) · [Kezdőlap](../README.md)

- [1. Saját séma](#feladat-1)
- [2. Két összefüggő tábla](#feladat-2)
- [3. Névvel ellátott megszorítások](#feladat-3)
- [4. Öt-öt kapcsolódó sor](#feladat-4)
- [5. Üres másolat és ismételhető feltöltés](#feladat-5)
- [6. Dátum szerinti szétválogatás](#feladat-6)
- [7. Összesítő nézet](#feladat-7)
- [8. Utolsó megfelelő szülő az összes gyerekével](#feladat-8)

<a id="feladat-1"></a>

## 1. Saját séma

**Hogyan indulj el?** Határozd meg a feladatból az új felhasználó nevét. Az adminisztrátori kapcsolat hozza létre és adja meg a későbbi feladatokhoz szükséges jogokat. Ezután külön ablakban lépj be az új névvel.

**Szintaktikai kapaszkodó**

```sql
CREATE USER <nev> IDENTIFIED BY <jelszo>
```

A <nev> a feladatban kért sémanév. A <jelszo> a hozzá tartozó jelszó. A két helyre külön érték kerül. Egyszerű, idézőjel nélküli névre saját példa a MUHELY. A jelszó kis- és nagybetűi számítanak.

**Önellenőrzés.** Egyetlen eredménysorban olvasd vissza a kapcsolat felhasználóját. Ha még az admin neve látható, válts kapcsolatot a táblák létrehozása előtt.

[Részletesen: Felhasználó létrehozása](../SEMA/README.md#lepes-1) · [Értelmezési példa: „Hozd létre, és ebben dolgozz tovább”](../SEMA/PELDAK.md#pelda-1)

<a id="feladat-2"></a>

## 2. Két összefüggő tábla

**Hogyan indulj el?** Oszd két listára az adatokat aszerint, melyik entitást jellemzik. Az azonosító és ár szám, a megnevezés szöveg, a regisztráció dátum. A kapcsolat hivatkozó oldala a sok példányt tartalmazó táblába kerül.

**Szintaktikai kapaszkodó**

```sql
CREATE TABLE <tabla> (
  <oszlop1> <tipus1>,
  <oszlop2> <tipus2>
)
```

A zárójelben oszlopnév és típus párok állnak. Az utolsó pár után nincs vessző. Egy oszlop például cimke VARCHAR2(40 CHAR). NUMBER(6,3) összesen hat számjegyet enged, ebből hármat a tizedesjel után. A DATE időrészt is tárol.

**Önellenőrzés.** Minden kért mező pontosan egy helyen szerepeljen. A kötelező név kihagyása váltson ki hibát.

[Részletesen: Oszlopdefiníció](../TABLA/README.md#lepes-1) · [Értelmezési példa: „Tároljuk” és „egy elemhez több esemény tartozhat”](../TABLA/PELDAK.md#pelda-1)

<a id="feladat-3"></a>

## 3. Névvel ellátott megszorítások

**Hogyan indulj el?** Írd fel külön az elsődleges kulcsokat, a két tábla közötti hivatkozást, az egyediséget és a pozitivitási szabályt. A névben jelenjen meg a tábla vagy mező és a szabály fajtája.

**Szintaktikai kapaszkodó**

```sql
ALTER TABLE <tabla> ADD CONSTRAINT <szabaly_neve> <szabaly>
```

A szabály lehet PRIMARY KEY (<id>), UNIQUE (<nev>), CHECK (<ertek> > 0) vagy FOREIGN KEY (<fk>) REFERENCES <szulo>(<pk>). A név saját azonosító, például ck_minta_suly. A szülő hivatkozott kulcsa már létezzen.

**Önellenőrzés.** Próbálj azonos nevet két külön kulccsal, nulla árat és hiányzó szülőre mutató sort. Mindegyik másik szabályt próbál ki.

[Részletesen: Kulcs vagy ellenőrzés](../TABLA/README.md#lepes-2) · [Értelmezési példa: „Kötelező”, „egyedi”, „pozitív”](../TABLA/PELDAK.md#pelda-2)

<a id="feladat-4"></a>

## 4. Öt-öt kapcsolódó sor

**Hogyan indulj el?** Először papíron jelöld ki az öt szülőkulcsot. A gyermekekbe ezekből válassz. Úgy tervezz adatot, hogy legyen ismétlődő hivatkozás és üresen maradó szülő is a későbbi teszthez.

**Szintaktikai kapaszkodó**

```sql
INTO <tabla> (<oszlopok>) VALUES (<ertekek>)
```

Az INSERT ALL után minden új sorhoz egy INTO ág kerül. A végén SELECT 1 FROM dual szolgáltat egyetlen forrássort. Az n-edik érték az n-edik megadott oszlopba jut. Szöveg egyszeres idézőjelben, szám idézőjel nélkül áll.

**Önellenőrzés.** Számold meg külön a két táblát. A gyerek hivatkozása egy létező szülő azonosítójával egyezzen.

[Részletesen: Egyszerre több sor](../ADAT/README.md#lepes-1) · [Értelmezési példa: „Egyszerre több sort” és „ha már megvan”](../ADAT/PELDAK.md#pelda-1)

<a id="feladat-5"></a>

## 5. Üres másolat és ismételhető feltöltés

**Hogyan indulj el?** Két lépés van. A szerkezet átvételéhez először nyisd meg az Adat mappában az Üres másolat részt. A feltöltésnél gondold végig, melyik kulcs jelenti ugyanazt a sort a forrásban és a célban.

**Szintaktikai kapaszkodó**

```sql
MERGE INTO <cel> c USING <forras> f
ON (c.<kulcs> = f.<kulcs>)
```

A c és f a táblák rövid neve. A hiányzó kulcsot a WHEN NOT MATCHED THEN INSERT ág kezeli. Az oszloplista a célhoz, az értéklista a forráshoz tartozik. Kétszeri feltöltés után is ugyanannyi különböző kulcsot várj.

**Önellenőrzés.** Közvetlenül létrehozás után nulla sort vársz. Az első feltöltés után a forrás darabszámát, a második után ugyanannyit. Csak a feltöltést ismételd.

[Részletesen: Csak hiányzó kulcs](../ADAT/README.md#lepes-3) · [Értelmezési példa: „Egyszerre több sort” és „ha már megvan”](../ADAT/PELDAK.md#pelda-1)

<a id="feladat-6"></a>

## 6. Dátum szerinti szétválogatás

**Hogyan indulj el?** Készíts két üres célstruktúrát. Fogalmazd meg a féléves határnapot hónapokkal, majd döntsd el a határnap és a hiányzó dátum kezelését. A két cél oszlopait ugyanaz a forráslekérdezés látja el adatokkal.

**Szintaktikai kapaszkodó**

```sql
ADD_MONTHS(<datum>, <honapok>)
```

A negatív hónapszám visszafelé számol. A napi pontossághoz TRUNC használható. Az INSERT FIRST első igaz WHEN ága kapja a sort. Adj külön próbát a határ előtti, a határon levő és a határ utáni dátumhoz.

**Önellenőrzés.** Készíts egy határ előtti és egy határ utáni próbát. A két cél kulcshalmaza legyen diszjunkt. Ellenőrizd az egyenlő határ esetét is.

[Részletesen: Dátum alapján szétválogatás](../ADAT/README.md#lepes-4) · [Értelmezési példa: „Félévnél régebbi” és „a mai nap”](../ADAT/PELDAK.md#pelda-2)

<a id="feladat-7"></a>

## 7. Összesítő nézet

**Hogyan indulj el?** A kimenet egy sora egy szülőt jelent. Külön kifejezés adja a darabszámot és külön a rendezett szöveglistát. Mondd ki, mely szülők jelenhetnek meg. A lekérdezést a nézetbe foglalás előtt futtasd le.

**Szintaktikai kapaszkodó**

```sql
COUNT(g.<pk>)
LISTAGG(<szoveg>, '<jel>') WITHIN GROUP (ORDER BY <rendezes>)
```

Ezek SELECT-listába illő külön kifejezések. A nem üres gyerekkulcsok számolása üres szülőnél 0. Az elválasztó lehet például '/' vagy '|'. A GROUP BY felsorolja az egy csoportot kijelölő oszlopokat. A HAVING az elkészült csoportokat szűri.

**Önellenőrzés.** Két kapcsolt név esetén két elemet és pontosan egy elválasztót várj. Egy pár nélküli szülőt is próbálj ki.

[Részletesen: Csoport és lista](../LEKERDEZES/README.md#lepes-2) · [Értelmezési példa: „Legalább”, „kevesebb mint”, „csak azok a csoportok”](../LEKERDEZES/PELDAK.md#pelda-3)

<a id="feladat-8"></a>

## 8. Utolsó megfelelő szülő az összes gyerekével

**Hogyan indulj el?** Először csak a szülők neveit szűrd a megadott betűre. Közülük válaszd ki rendezéssel a nyertest. Most térj vissza a teljes adatkéréshez, és döntsd el, melyik oldalnak kell pár nélkül is megmaradnia.

**Szintaktikai kapaszkodó**

```sql
ORDER BY <nev> DESC, <kulcs>
-- a külső lekérdezésben:
WHERE ROWNUM <= <darab>
```

A két rész más-más lekérdezési szintre kerül. Előbb szűrd és rendezd a jelölteket, majd kívül válaszd ki a darabszámot. Ha a nyerteshez minden kapcsolt sor kell, a kiválasztás után kapcsolj.

**Önellenőrzés.** Ha a nyertesnek két gyereke van, mindkettőt lásd. Ha egy sincs, maga a nyertes akkor is megjelenik.

[Részletesen: Rendezett első sor](../LEKERDEZES/README.md#lepes-4) · [Értelmezési példa: „A legutolsóhoz tartozó összes adat”](../LEKERDEZES/PELDAK.md#pelda-4)
