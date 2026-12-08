# Mi kerülhet a helyőrzőbe?

[Kezdőlap](README.md) · [ZH3 döntési lépések](ZH/zh3-levezetes.md) · [Előadások és gyakorlatok](TANANYAG.md)

Előbb nézd meg a helyőrző két szomszédját. A `FROM` után adatforrás áll, a `WHERE` után igazságfeltétel, az `INTO` után pedig az utasítás fajtája dönt. Az alábbi műhelypéldákban a `MERES` egy képzeletbeli tábla, az `ID`, `NEV`, `ERTEK`, `NAP` az oszlopai. A saját feladatodban az init fájl vagy az adatszótár tényleges neveit használd.

[Nevek és literálok](#nevek) · [Oszlop és feltétel](#feltetel) · [Dátum, formátum és típusszámok](#tipus) · [PL/SQL változó és paraméter](#program) · [Bind, hiba és ütemező](#halado)

<a id="nevek"></a>

## Nevet kér vagy adatot?

| A minta helye | Ide illik | Miért? |
|---|---|---|
| `FROM <tábla>` | `meres`, `muhely.meres` | Létező objektum, a második alakban a séma is látható. Másik sémához hozzáférés kell. |
| `SELECT <oszlop>` | `nev`, `m.nev` | Az `m` a FROM-ban felvett alias. Oracle-ben táblaalias például `FROM meres m`. |
| `AS <oszlopalias>` | `atlag_ertek`, `"Átlag érték"` | A szóközös címke dupla idézőjelet kap. Ugyanazon lekérdezési szint WHERE részében használd az eredeti kifejezést. |
| `VALUES (<szöveg>)` | `'Kek'`, `'O''Brien'` | Egyes idézőjel határolja a szöveget. A szövegen belüli aposztróf duplázható. |
| `VALUES (<szám>)` | `0`, `-7`, `12.75` | SQL számliterálban a tizedesjel pont. A vessző értékeket választana el egymástól. |
| `VALUES (<hiányzó érték>)` | `NULL` | Az oszlopnak meg kell engednie. A `'NULL'` négybetűs szöveg. |
| `GRANT <jog> TO <név>` | `CREATE SESSION`, `CREATE TYPE` | A jogosultság kulcsszavakból áll, a TO után felhasználó vagy szerep neve következik. |

**Próba fejben.** A `SELECT nev` soronként az oszlop tartalmát adja. A `SELECT 'nev'` minden eredménysorban ugyanazt a három betűt adja. Mindkettő helyes szintaxis lehet, de teljesen más eredménnyel.

<a id="feltetel"></a>

## Oszloplista, kifejezés, feltétel vagy rendezés?

- `<oszloplista>` például `id, nev, nap`. Beszúrásnál ha az első helyen az ID áll, az első érték oda kerül. A darabszámot és a típusokat balról jobbra párosítsd.
- `<kifejezés>` lehet egy oszlop, számítás vagy függvényhívás: `ertek`, `ertek * 1.15`, `ROUND(ertek, 2)`. A 2 itt a tizedesjegyek kívánt száma. UPDATE bal oldalán a céloszlop, jobb oldalán az új érték kifejezése áll.
- `WHERE <feltétel>` például `ertek >= 10`, `nap IS NULL`, `UPPER(nev) LIKE '%AB%'`. A százalék tetszőleges hosszúságú karaktersort, az aláhúzás egy karaktert helyettesít. Szövegdarabot idézőjelek közé tegyél.
- `ON <kapcsolat>` például `m.muszer_id = g.id`. A két oszlop azonos üzleti kulcsot jelöljön. Két táblában az `id` névegyezés önmagában nem alap a kapcsolásra.
- `GROUP BY <kulcsok>` például `muhely_id, nap`. Ha minden nap órái egy csoportba tartoznak, a `TRUNC(nap)` kifejezést vizsgáld. A HAVING-ba csoportfeltétel kerülhet, például `COUNT(*) >= 2`.
- `ORDER BY <rendezés>` például `ertek DESC, id ASC`. Először a nagyobb érték kerül előre, egyezéskor a kisebb azonosító. A `LISTAGG(nev, ' / ')` második argumentuma a nevek közé írt karakterlánc.

**Összetett feltétel.** A `tipus = 'A' OR tipus = 'B' AND aktiv = 1` esetén az AND köt erősebben. Ha az aktív állapot mindkét típusnál szükséges, ezt zárójellel vagy `tipus IN ('A','B') AND aktiv = 1` alakkal fejezd ki. Tesztelj inaktív A-t is.

<a id="tipus"></a>

## Dátumot, típust vagy formátumot vár?

| Feladat | Elfogadható alak | Mit vizsgálj? |
|---|---|---|
| Rögzített nap | `DATE '2026-03-05'` | Év-hónap-nap, éjféli időpont. |
| Szöveg olvasása ismert formátumból | `TO_DATE('05.03.2026','DD.MM.YYYY')` | A második érték írja le az elsőt. |
| Mai nap idő nélkül | `TRUNC(SYSDATE)` | A DATE tárol időt is. Másnap éjfélig a felső határ legyen kizáró. |
| Eltolás napokkal vagy hónapokkal | `nap + 7`, `ADD_MONTHS(nap, -2)` | A második példában a negatív egész hónapokkal lép vissza. |
| Változó hosszú szöveg | `VARCHAR2(80 CHAR)` | A 80 karakterkapacitás. A CHAR kulcsszó itt hosszegység. |
| Szám pontossággal | `NUMBER(5,2)` | Összesen öt számjegy, ebből kettő tizedes. 999.99 elfér, 1000.00 nem. |
| Táblatérkvóta | `QUOTA 20M ON users` | A 20M méret, a users létező táblatér neve. A helyi beállítást ellenőrizd. |

<a id="program"></a>

## PL/SQL-ben hová írhatok értéket?

```sql
v_ertek meres.ertek%TYPE;
v_sor   meres%ROWTYPE;
```

Ezek a deklarációs részbe kerülnek. Az első változó egyetlen oszlop típusát követi. A második egy teljes sor mezőit tartalmazza. A `v_sor.ertek` ennek egy mezője. A végrehajtható részben értékadásra `v_ertek := 8;`, összehasonlításra `v_ertek = 8` való.

| Hely | Elfogadható behelyettesítés | Tipikus tévedés |
|---|---|---|
| `SELECT ... INTO <cél>` | Előre deklarált, megfelelő típusú változók, a SELECT-lista sorrendjében | Szövegliterál vagy felcserélt célváltozók. |
| `INSERT INTO <cél>` | Létező céltábla és opcionális oszloplista | Változónevet használsz táblanév helyett. |
| `RETURN <érték>` függvényben | A visszatérési típushoz illő literál, változó, objektum vagy lista | Csak konzolra írod az eredményt. |
| `p_adat IN NUMBER` hívásakor | Számliterál, változó vagy számértékű kifejezés | A beolvasandó oszlopot és a formális paramétert azonosan nevezed el, majd véletlenül az oszlopot önmagával hasonlítod össze. |
| `p_jel OUT VARCHAR2` hívásakor | Megfelelő hosszú, írható PL/SQL változó | Literált adsz át, például `'kesz'`. A hívott program ide nem tud visszaírni. |
| `<lista>(<index>)` | Nested table esetén létező egész index. Szövegkulcsú asszociatív tömbnél például `'M07'` | Új nested table elemhez inicializálás vagy EXTEND hiányzik. |

<a id="halado"></a>

## Dinamikus SQL, alkalmazáshiba és job

- A `WHERE nev = :1` futáskor érkező **adatértéket** vár. Az `OPEN ... USING 'Kek'` ehhez szöveget, egy dátumos feltételnél a USING megfelelő DATE változót adhat. A `FROM :1` nem helyettesít táblanevet. Változó táblanévhez válassz ellenőrzött nevet az ismert sémából.
- A `PRAGMA EXCEPTION_INIT(e_sajat, -20042)` első helyén deklarált kivételnév, a másodikon számkód van. Saját alkalmazáshibához a −20000 és −20999 közötti tartományból a feladat által előírt kódot válaszd. A `RAISE_APPLICATION_ERROR` második argumentuma ezzel szemben **szöveges üzenet**.
- A `FOR UPDATE WAIT 3` végén a 3 másodperc. `NOWAIT` rögtön jelez foglaltságnál. A konkrét feladatban döntsd el, mi az elvárt várakozási viselkedés.
- A Schedulerben `job_name => 'MINTA_JOB'` egy API-hívás szövegargumentuma. Ugyanezért szöveg a `job_type => 'STORED_PROCEDURE'`, míg az `enabled => FALSE` logikai érték. Az `=>` a formális paraméternévhez rendel argumentumot. A `:=` PL/SQL változó értékadására való.
- `repeat_interval => 'FREQ=DAILY;BYHOUR=7;BYMINUTE=30;BYSECOND=0'` naponta 07:30-ra ír le mintát. Az órát a job időzónájával együtt értelmezd. A gyakoriságot a saját feladatod ütemezési követelményéből vedd.
