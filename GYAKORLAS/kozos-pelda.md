# Oracle 11g példatár · csillagászati megfigyelések

[Kezdőlap](../README.md) · [Futtatás a kliensben](../TEMAK/SEMA/kliens.md)

**Hol kezdd?** Nyiss saját, üres gyakorlósémát. A laborban két műszerhez rögzítünk méréseket. Az egyik műszerhez két mérés tartozik, a másikhoz egy sem. Ezen rögtön látszik, ha egy kapcsolás elveszít egy sort, vagy egy összesítés rossz szinten számol.

| Amit a szöveg kér | Teljes példa és előfeltétel |
|---|---|
| Új felhasználó, ismételhető sémalétrehozás, fejlesztői jogok | [0. Saját séma](../TEMAK/SEMA/peldak/sema.md), rendszergazdai kapcsolatból, csak külön gyakorlóhelyen |
| Mi kerülhet a mezőbe: szám, kód, idő, hosszú szöveg vagy lista? | [Adattípusok és értékliterálok](../TEMAK/TABLA/peldak/adattipus.md) |
| Új sor, új oszlop vagy új szabály? | [Hozzáadás és módosítás egyben](../TEMAK/ADAT/peldak/hozzaadas.md), önálló gyakorlótábla |
| Kötelező, egyedi, pozitív, fix hosszú, másik táblára mutat | [1. Táblák és kapcsolatok](../TEMAK/TABLA/peldak/kulcs.md), innen indul a közös adatmodell |
| Meglévő táblát változtass, összetett kulcsot adj hozzá | [ALTER TABLE változatok](../TEMAK/TABLA/peldak/alter.md), külön minipélda |
| Az INSERT kihagyja az ID-t, naplózd a változásokat | [2. Generált kulcs és sorszintű trigger](../TEMAK/HALADO/peldak/trigger.md), az 1. után |
| Az üres csoport is látszódjon, összeg és sorszám kell minden sor mellé | [3. Nézet és ablakfüggvény](../TEMAK/LEKERDEZES/peldak/nezet.md), a 2. után |
| Csak a hiányzó sorok kerüljenek az archívumba | [4. MERGE eljárás](../TEMAK/ADAT/peldak/archiv.md), a 2. után |
| Két kimenet, explicit kurzor, szövegindexű tömb, többágú minősítés | [5. Kurzor és OUT](../TEMAK/PROGRAM/peldak/kurzor.md), a 2. után |
| Egy objektum, rövid konstruktor, több objektum listája | [Típus és típustörzs](../TEMAK/TIPUS/peldak/objektum.md), önálló gyakorlat |
| A hiba visszagörgetés után is megmaradjon | [6. Autonóm napló és saját kivételek](../TEMAK/HALADO/peldak/naplo.md) |
| Közös zár, ellenőrzés, módosítás, siker és hiba külön kezelése | [7. Csomagolt módosítás](../TEMAK/HALADO/peldak/modositas.md), a 2. és 6. után |
| Két opcionális szűrő, saját objektumlista és bindok | [8. Dinamikus keresés](../TEMAK/HALADO/peldak/kereso.md), a 2. és 6. után |
| Határidő után állapotváltás, kézi és ismétlődő futás | [9. Ütemező](../TEMAK/HALADO/peldak/idozites.md), a 2. és 6. után |

**Futtatás.** PL/SQL Developerben nyiss Command Window ablakot, és a lap kódblokkjait fentről lefelé futtasd. SQL Developerben a teljes blokkhoz a Run Script (F5) használható. SQL-parancs végén pontosvessző áll. Tárolt eljárás, típus vagy PL/SQL-blokk után a külön sorban álló `/` küldi el az egységet szkriptmódban. Egyszerű INSERT után egy újabb perjel megismételheti a beszúrást. Az üzenetekhez add ki a `SET SERVEROUTPUT ON` kliensparancsot külön sorban, pontosvessző nélkül.

**Ha hibát látsz, állj meg az első hibánál.** A „created with compilation errors” után kérdezd le a sorszámot. A későbbi hibák gyakran az első hibás objektum következményei.

~~~sql
SELECT name, type, line, position, text
FROM user_errors
ORDER BY name, type, sequence;
~~~

---

[← Adatbázisok 2 · Oracle 11g](../README.md) · [Következő → Első lépések PL/SQL Developerben](../TEMAK/SEMA/kliens.md) · [Elakadtam](../TEMAK/HIBAKERESO/README.md)
