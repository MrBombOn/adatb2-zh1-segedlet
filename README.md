# Adatbázisok 2 · Oracle 11g

**[Kezdd itt: megnyitom a klienst, belépek és ellenőrzöm a kapcsolatot →](KORNYEZET.md)**

Haladj a lapok alján lévő **Következő** hivatkozással. A közös példában először létrehozol két összekapcsolt táblát, betöltöd őket, aztán ugyanazokon az adatokon írsz lekérdezést, eljárást és ütemezett módosítást. Ha a feladat kész sémát vagy betöltőszkriptet ad, ott kapcsolódj be, ahol a saját adatbázisod tart.

| Most hol tartasz? | Innen folytasd |
|---|---|
| Új sémát kérnek, vagy a felhasználó már létezik | [Kapcsolat ellenőrzése → fiók kiválasztása vagy CREATE USER → jogok → belépési próba](PELDATAR/sema.md) |
| Van sémám, a diagram alapján meg kell írnom a táblákat | [Oszlop típusa és elfogadható érték](PELDATAR/adattipus.md) → [teljes CREATE TABLE és két tábla összekötése](PELDATAR/kulcs.md) |
| „Adj hozzá…” – új mezőt, új sort vagy szabályt? | [ADD, MODIFY, INSERT és UPDATE ugyanazon a táblán](PELDATAR/hozzaadas.md) · [további ALTER változatok](PELDATAR/alter.md) |
| Már megvannak a táblák, de hiányoznak az ID-k | [Automatikus kulcs → betöltés → ellenőrzés](PELDATAR/trigger.md) |
| Hibaüzenetet kaptam | [Hibakód, ok, ellenőrző parancs, javítás](HIBAKERESO.md) |
| Korábbi ZH-t vagy egy órát követek | [Feladatsorok sorrendben](ZH/README.md) · [14 előadás](TANANYAG/eloadasok/README.md) · [12 gyakorlati csomag](TANANYAG/gyakorlatok/README.md) |

[Az egész gyakorlóút állomásai](PELDATAR/README.md) · [Behelyettesítés és fogalmak](FOGALMAK/README.md) · [Gyakorlási terv](GYAKORLAS.md)

## Mit kér a feladat?

**Először a mondatot szeretnéd megérteni?** [Keresés a feladat szavai alapján](FELISMERES.md#keresés-a-feladat-szavai-alapján). Válassz egy mondatot, olvasd el a hozzá tartozó kódrészletet, és számold ki a példa várt eredményét.

- **[Séma és belépés](SEMA/README.md)** · [Felhasználó létrehozása](SEMA/README.md#lepes-1) · [Táblatér és tárhely](SEMA/README.md#lepes-2) · [Belépési és objektumjog](SEMA/README.md#lepes-3) · [Kapcsolatváltás és próba](SEMA/README.md#lepes-4) · [Ismételhető előkészítés](SEMA/README.md#lepes-5)
- **[Táblák és megszorítások](TABLA/README.md)** · [Oszlopdefiníció](TABLA/README.md#lepes-1) · [Kulcs vagy ellenőrzés](TABLA/README.md#lepes-2) · [Kötelező érték](TABLA/README.md#lepes-3)
- **[Beszúrás, másolat és módosítás](ADAT/README.md)** · [Egyszerre több sor](ADAT/README.md#lepes-1) · [Üres másolat és egyeztetés](ADAT/README.md#lepes-2) · [Csak hiányzó kulcs](ADAT/README.md#lepes-3) · [Dátum alapján szétválogatás](ADAT/README.md#lepes-4) · [Célzott módosítás](ADAT/README.md#lepes-5)
- **[Kapcsolás, összesítés és rangsor](LEKERDEZES/README.md)** · [Kapcsolás](LEKERDEZES/README.md#lepes-1) · [Csoport és lista](LEKERDEZES/README.md#lepes-2) · [Sorszám sorvesztés nélkül](LEKERDEZES/README.md#lepes-3) · [Rendezett első sor](LEKERDEZES/README.md#lepes-4) · [Nézet](LEKERDEZES/README.md#lepes-5)
- **[Függvény, eljárás, kurzor és csomag](PROGRAM/README.md)** · [Egy sor és kivételek](PROGRAM/README.md#lepes-1) · [Háromféle kimenet](PROGRAM/README.md#lepes-2) · [Kurzoros bejárás](PROGRAM/README.md#lepes-3) · [Csomag és inicializálás](PROGRAM/README.md#lepes-4)
- **[Objektum és gyűjtemény](TIPUS/README.md)** · [Konstruktor](TIPUS/README.md#lepes-1) · [Objektumok listája](TIPUS/README.md#lepes-2) · [Kulcs szerinti tömb](TIPUS/README.md#lepes-3)
- **[Trigger, zárolás, dinamikus SQL és job](HALADO/README.md)** · [Szekvencia és trigger](HALADO/README.md#lepes-1) · [Zárolás és hiba](HALADO/README.md#lepes-2) · [Bind és több eredménysor](HALADO/README.md#lepes-3) · [Ütemező](HALADO/README.md#lepes-4)

**Összetett feladatnál** olvasd el először, milyen végeredményt kér. Például egy név szerinti összesítő nézethez keresd meg a [kapcsolást](LEKERDEZES/README.md#lepes-1), futtasd le önállóan, add hozzá a [csoportosítást](LEKERDEZES/README.md#lepes-2), és a kipróbált lekérdezést foglald [nézetbe](LEKERDEZES/README.md#lepes-5). Ha ütemezett adatmódosítást kér, előbb válaszd ki az érintett sorokat, teszteld a [módosítást](ADAT/README.md#lepes-5), majd próbáld ki az [ütemezőt](HALADO/README.md#lepes-4).

**Korábbi ZH-t gyakorolsz?** [Válassz feladatsort és feladatszámot](ZH/README.md).


## Hol fordult már elő?

[Visszatérő feladatok](01-visszatero/README.md) · [Igazolt összetett változatok](02-igazolt-valtozatok/README.md) · [További lehetséges változatok](03-lehetseges-valtozatok/README.md)

[Teljes tananyagmutató](TANANYAG.md) · [SQL](SQL.md) · [PL/SQL](PLSQL.md) · [Haladó műveletek](HALADO.md) · [Szabályok](SZABALYOK.md) · [Ellenőrzési jegyzék](AUDIT.md)
