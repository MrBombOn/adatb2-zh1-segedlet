# ZH2 · projektek és részvételek

[Összes feladatsor](README.md) · [Kezdőlap](../README.md)

- [1. Objektum, rövid konstruktor és listatípus](#feladat-1)
- [2. Dolgozóhoz tartozó objektumlista](#feladat-2)
- [3. Projektfejléc és kurzoros névsor](#feladat-3)
- [4. Óradíjkezelő csomag](#feladat-4)

<a id="feladat-1"></a>

## 1. Objektum, rövid konstruktor és listatípus

**Hogyan indulj el?** Az objektumnak több attribútuma van, mint a saját konstruktor bemeneteinek. Írd fel, melyik attribútum származik paraméterből, és melyik kap alapértéket. Csak lefordult elemtípusra építs listát.

**Szintaktikai kapaszkodó**

```sql
CONSTRUCTOR FUNCTION <tipus>(<parameter> VARCHAR2) RETURN SELF AS RESULT
```

A neve a típus nevével egyezik. A törzsben SELF.<attribútum> kapja az értéket. Paraméter nélküli konstruktornál nincs formális paraméter. Saját konstruktorból az egyszerű RETURN; tér vissza.

**Önellenőrzés.** Két bemenettel hozd létre az objektumot, majd külön ellenőrizd a harmadik mezőt.

[Részletesen: Konstruktor](../TIPUS/README.md#lepes-1) · [Értelmezési példa: „Csak két paramétert várjon”](../TIPUS/PELDAK.md#pelda-1)

<a id="feladat-2"></a>

## 2. Dolgozóhoz tartozó objektumlista

**Hogyan indulj el?** A szűrés a dolgozóhoz tartozó részvételekre vonatkozik. A projekt nevét a kapcsolt táblából éred el. Minden részvételhez egy objektum kell a tényleges óradíjjal.

**Szintaktikai kapaszkodó**

```sql
CREATE TYPE <lista> AS TABLE OF <elemtipus>
```

A lista önálló SQL-típus. A SELECT-listában egyetlen megfelelő típusú objektumot képezz minden sorból. BULK COLLECT INTO <lista_valtozo> az összes példányt betölti. Üres gyűjtemény, NULL objektum és egyetlen jelzőelem három különböző eredmény.

**Önellenőrzés.** Ugyanahhoz a projekthez tartozó két külön részvételből két listaelem legyen. A díjak különbözhetnek.

[Részletesen: Objektumok listája](../TIPUS/README.md#lepes-2) · [Értelmezési példa: „Listát adjon vissza” és „pontosan egy jelzőelem”](../TIPUS/PELDAK.md#pelda-2)

<a id="feladat-3"></a>

## 3. Projektfejléc és kurzoros névsor

**Hogyan indulj el?** A projekt nevét egyetlen soros beolvasással kérd. A megnevezett kurzort ezután FOR ciklussal járd be, így az Oracle végzi a megnyitást és zárást. A hiányzó fejléc ágán fejezd be a feldolgozást.

**Szintaktikai kapaszkodó**

```sql
CURSOR <kurzor> IS <lekerdezes>;
FOR r IN <kurzor> LOOP
```

Első sor a deklarációba, második a végrehajtható részbe kerül. Az r egy eredménysor, a mezőt r.<oszlop> formában éred el. A ciklust END LOOP zárja. Implicit kurzoros FOR esetében a név helyén a zárójelezett lekérdezés áll.

**Önellenőrzés.** Próbáld létező, de résztvevő nélküli projekttel és hiányzó projekttel. Különböző konzolkimenetet vársz.

[Részletesen: Kurzoros bejárás](../PROGRAM/README.md#lepes-3) · [Értelmezési példa: „A kurzor kezelését az Oracle végezze”](../PROGRAM/PELDAK.md#pelda-3)

<a id="feladat-4"></a>

## 4. Óradíjkezelő csomag

**Hogyan indulj el?** Külön aláírás kell a díjlekéréshez, a feltételes díjkorrekcióhoz és a dolgozó projektjeinek kiírásához. Az alapdíjat a csomag indulásakor állítsd be. A kiírás ágát a részvételek darabszáma választja ki.

**Szintaktikai kapaszkodó**

```sql
CREATE OR REPLACE PACKAGE <nev> AS
-- külön fordítási egység kezdete:
CREATE OR REPLACE PACKAGE BODY <nev> AS
```

A fejlécben szerepelnek a nyilvános alprogramok aláírásai. A megvalósítás a törzsbe kerül, ugyanazokkal a paraméternevekkel és típusokkal. Privát változó a törzs deklarációjába, az első használatkor végzendő értékadás a törzs legvégén lévő BEGIN részbe kerül.

**Önellenőrzés.** Próbálj küszöb alatti és feletti díjat, illetve 0, 1 és több részvételt. Gondold végig, mikor ismétlődhet ugyanaz a projektnév.

[Részletesen: Csomag és inicializálás](../PROGRAM/README.md#lepes-4) · [Értelmezési példa: „Privát”, „csomagszintű”, „inicializáláskor”](../PROGRAM/PELDAK.md#pelda-4)
