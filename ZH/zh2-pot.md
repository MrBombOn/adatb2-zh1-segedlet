# ZH2 pót · bérlések és csomagállapot

[Összes feladatsor](README.md) · [Kezdőlap](../README.md)

- [1. Kétparaméteres konstruktor](#feladat-1)
- [2. Hiányzó szülő és üres lista](#feladat-2)
- [3. Asszociatív tömb és OUT szöveg](#feladat-3)
- [4. Költség, kategória és módosítás](#feladat-4)

<a id="feladat-1"></a>

## 1. Kétparaméteres konstruktor

**Hogyan indulj el?** A nevet és az azonosító szöveget a paraméterekből kapja a példány, a harmadik attribútum előírt kezdőértékből származik. Ezután külön SQL listatípust kell létrehozni.

**Szintaktikai kapaszkodó**

```sql
CONSTRUCTOR FUNCTION <tipus>(<parameter> VARCHAR2) RETURN SELF AS RESULT
```

A neve a típus nevével egyezik. A törzsben SELF.<attribútum> kapja az értéket. Paraméter nélküli konstruktornál nincs formális paraméter. Saját konstruktorból az egyszerű RETURN; tér vissza.

**Önellenőrzés.** A rövid konstruktor próbahívásánál ellenőrizd az alapértéket. A normál adatsoroknál a tényleges díjat is őrizd meg.

[Részletesen: Konstruktor](../TIPUS/README.md#lepes-1) · [Értelmezési példa: „Csak két paramétert várjon”](../TIPUS/PELDAK.md#pelda-1)

<a id="feladat-2"></a>

## 2. Hiányzó szülő és üres lista

**Hogyan indulj el?** Elsőként vizsgáld a szülő létezését. Egy érvényes szülőhöz tartozhat nulla esemény. Hiányzó szülőnél a feladat jelzőelemet kér, amit a rövid konstruktorból képezhetsz.

**Szintaktikai kapaszkodó**

```sql
CREATE TYPE <lista> AS TABLE OF <elemtipus>
```

A lista önálló SQL-típus. A SELECT-listában egyetlen megfelelő típusú objektumot képezz minden sorból. BULK COLLECT INTO <lista_valtozo> az összes példányt betölti. Üres gyűjtemény, NULL objektum és egyetlen jelzőelem három különböző eredmény.

**Önellenőrzés.** Három próba kell: ismeretlen kulcs, ismert kulcs esemény nélkül, ismert kulcs több eseménnyel. Vizsgáld a lista hosszát és tartalmát is.

[Részletesen: Objektumok listája](../TIPUS/README.md#lepes-2) · [Értelmezési példa: „Listát adjon vissza” és „pontosan egy jelzőelem”](../TIPUS/PELDAK.md#pelda-2)

<a id="feladat-3"></a>

## 3. Asszociatív tömb és OUT szöveg

**Hogyan indulj el?** A számként tárolt kulcsot alakítsd szöveggé. Az érték a kiírandó rövid szöveg. Feltöltés után a valóban létező kulcsokon lépkedj, majd add át az összefűzött értéket az OUT paraméternek.

**Szintaktikai kapaszkodó**

```sql
TYPE <nev> IS TABLE OF VARCHAR2(100) INDEX BY VARCHAR2(40);
```

A bal oldali típus a tárolt értéké, a jobb oldali a kulcsé. A tömböt tömb(kulcs) := érték alakban töltheted. FIRST adja az első kulcsot, NEXT(aktuális_kulcs) a következőt. A szöveges kulcsok közt ne számlálj egyesével.

**Önellenőrzés.** Próbálj hézagos kulcsokat. Három elem között kettő elválasztó legyen. A hívó változóját az eljárásból visszatérve vizsgáld.

[Részletesen: Kulcs szerinti tömb](../TIPUS/README.md#lepes-3) · [Értelmezési példa: „Szövegként használt kulccsal járd be”](../TIPUS/PELDAK.md#pelda-3)

<a id="feladat-4"></a>

## 4. Költség, kategória és módosítás

**Hogyan indulj el?** A privát pótdíj a törzsben él. Az első rutin minden bérléshez egyszer számolja hozzá. A kategorizálás két OUT értéket ad, a darab és átlag alapján, az előírt CASE sorrendben. A harmadik rutin egy autó bérléseit módosítja és kimeneti üzenetet állít be.

**Szintaktikai kapaszkodó**

```sql
CREATE OR REPLACE PACKAGE <nev> AS
-- külön fordítási egység kezdete:
CREATE OR REPLACE PACKAGE BODY <nev> AS
```

A fejlécben szerepelnek a nyilvános alprogramok aláírásai. A megvalósítás a törzsbe kerül, ugyanazokkal a paraméternevekkel és típusokkal. Privát változó a törzs deklarációjába, az első használatkor végzendő értékadás a törzs legvégén lévő BEGIN részbe kerül.

**Önellenőrzés.** Próbálj üres, egyetlen és több bérléses ügyfelet. A díjemelés előtt és után ugyanazon autó sorait hasonlítsd össze. Másik autó díja maradjon meg.

[Részletesen: Csomag és inicializálás](../PROGRAM/README.md#lepes-4) · [Értelmezési példa: „Adja vissza”, „adja át” és „írja ki”](../PROGRAM/PELDAK.md#pelda-1)
