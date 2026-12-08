# ZH3-próba · öt összetett feladat levezetése

[Eredeti feladatszámok mutatója](proba3.md) · [Mit írhatok az egyes helyekre?](../BEHELYETTESITES.md) · [Kezdőlap](../README.md)

[1. Betöltés](#betoltes) · [2. Hibák](#hibak) · [3. Zárolás](#zarolas) · [4. Dinamikus lekérdezés](#dinamikus) · [5. Ütemezés](#utemezes)

<a id="betoltes"></a>

## 1. Hogyan függ össze a kezdőérték, a trigger és a betöltés?

**Mit kell észrevenni?** A betöltő elhagyja az új sor azonosítóját, egy későbbi sor azonban már számít erre az értékre. Ha az első generált kulcs elcsúszik, a hiba akár csak egy későbbi idegen kulcs beszúrásánál válik láthatóvá.

1. Olvasd végig az init és a betöltő két külön szerepét. Minden célhoz írd fel a tábla nevét, PK oszlopát, előírt induló értékét és azt, hogy melyik későbbi tábla hivatkozik rá.
2. Futtasd az előkészítést a feladathoz kijelölt gyakorlókörnyezetben. Ellenőrizd a sémát és a szükséges rendszerjogokat. A kiadott ZH3 init GRANT listájában szerepel a CREATE SEQUENCE, viszont a CREATE TRIGGER és CREATE JOB külön ellenőrzést igényel.
3. Döntsd el, honnan kap új értéket az egyes sorok kulcsa. A trigger időpontja meghatározza, hogy az új sor beszúrása előtt tölthető-e a mező. A FOR EACH ROW biztosítja a soronkénti működést.
4. Fordítás után vizsgáld a USER_ERRORS és USER_OBJECTS nézeteket. Csak ezután jöjjön a betöltés. A szekvencia értékét a ténylegesen beszúrt sorból olvasd vissza.

**Kis próba.** Ha két független számozás 30-tól és 80-tól indul, a két táblába felváltva beszúrva külön sorozatot vársz: 30, 31 és 80, 81. Ha közös számlálót használsz, már az első körben eltér az eredmény. A szekvencia nem ígér hézagmentességet.

**Hibakeresés.** NULL kulcs → futott-e a megfelelő eseményű sortrigger? Érvénytelen trigger → első fordítási hiba. Hiányzó szülő → az első tényleges kulcsok és a betöltés sorrendje. [Trigger szintaxisa](../HALADO/README.md#lepes-1)

<a id="hibak"></a>

## 2. Hogyan lesz a feladatmondatból hibacsomag?

**Tervezés.** Minden hiba mellé írj három dolgot: milyen esemény váltja ki, milyen nevet használ a PL/SQL hívó, milyen kódot kap a kliens. A név, a szám és a kiírt magyarázat három külön érték.

- **Hiányzó adat.** A célzott egyrekordos keresés egyetlen sort sem ad. Döntsd el, hol alakítod át az Oracle beépített kivételét a feladatban kért alkalmazáshibává.
- **Érvénytelen adat.** Az objektum létezhet, de a kért új érték sért egy szabályt. A feltételt a módosítás előtt ellenőrizd.
- **Váratlan hiba.** Ez a fennmaradó hibák ága. A már felismert üzleti hiba saját kódjának meg kell érkeznie a hívóhoz.

```sql
PRAGMA EXCEPTION_INIT(<kivetelnev>, <hibakod>);
```

A kivételnévhez előzőleg EXCEPTION deklaráció tartozik. A PRAGMA hozzárendeli a számot, de önmagában nem vált ki hibát. Ha másik programnak is hivatkoznia kell a névre, a csomag nyilvános részében legyen elérhető.

**Önellenőrzés.** Írd fel előre az egyes tesztek várt SQLCODE értékét. Ha két eltérő hibánál mindig ugyanaz az általános kód érkezik, vizsgáld át a kivételágak sorrendjét. [Hibakódok behelyettesítése](../BEHELYETTESITES.md#halado)

<a id="zarolas"></a>

## 3. Zárolt módosítás · a négy futási út

| Bemenet vagy állapot | Minek kell történnie? | Mit ellenőrzöl? |
|---|---|---|
| Létező kulcs, elfogadható új adat | A kiválasztott sor zárolása és a kért mezők módosítása | Elsőként a saját munkamenetedben nézd meg az új értékeket. |
| Hiányzó kulcs | A célzott keresés hiányágat vált ki | A paraméterek és eljárásnév szerepeljenek a kért kimenetben, a hívó az előírt kódot kapja. |
| Létező kulcs, hibás új érték | Az üzleti ellenőrzés leállítja a módosítást | A sor régi értékei maradjanak meg. |
| Más okból sikertelen művelet | A váratlan hibát rögzítő ág fut | A hívó a feladatban előírt általános hibát és leírást látja. |

**Miért a kereséssel együtt zárolsz?** Egy sima SELECT és a későbbi UPDATE között egy másik tranzakció átírhatná a vizsgált adatot. A célrekordot olvasó SELECT végére illeszthető a FOR UPDATE. A megvalósításban először írd le, ki fejezi be a tranzakciót. Az eljárás közepén kiadott COMMIT túl korán oldhatja fel a zárat.

**Kétablakos próba.** Két külön adatbázis-kapcsolatot nyiss. A kapcsolat fogjon meg egy sort. B kapcsolatból ugyanezt a sort vizsgáld NOWAIT próbával. Foglaltsági hibát vársz. Egy másik kulcsot B elérhet. A kapcsolatban zárd a tranzakciót, majd ismételd meg B próbáját. A második ablak önmagában nem bizonyít külön munkamenetet.

**Hibakezelési döntés.** A PUT_LINE az embernek ad visszajelzést, a RAISE vagy RAISE_APPLICATION_ERROR a hívó programnak. Ha a követelmény mindkettőt kéri, mindkét hatást ellenőrizd. NULL lehetséges bemenetnél a „pozitívnak kell lennie” feltételhez gondold végig az IS NULL ágat is. [Zárolás részletes példája](../HALADO/PELDAK.md#pelda-2)

<a id="dinamikus"></a>

## 4. Dinamikus SQL · két bemenet és több kimeneti oszlop

**Papíron készíts két listát.** Az elsőn a szűrők legyenek a kötési helyek sorrendjében. A másodikon a kimeneti oszlopok a SELECT-lista sorrendjében. A USING az első listát, a FETCH INTO a másodikat követi. A kettő darabszáma is eltérhet.

1. Indulj állandó szövegű lekérdezésből, hogy a mezők és a feltételek külön ellenőrizhetők legyenek.
2. Az adatértékeket jelöld kötési hellyel a szövegben. A saját PL/SQL paraméterek értékeit átadáskor kapja az SQL. Szöveges értékhez így nem kell kézzel aposztrófokat beilleszteni.
3. Ismert kimeneti oszlopok és sok sor esetén REF CURSOR használható. Minden FETCH után a feldolgozás előtt vizsgáld meg, érkezett-e sor. Üres eredménynek nulla kiírt adatsor felel meg.
4. Írd fel, mi történik, ha a hiba megnyitás előtt, illetve sikeres megnyitás után keletkezik. A megnyitott erőforrás zárása mind a normál, mind az érintett hibaágon szükséges.

**Példa idegen adatokkal.** Tegyük fel, hogy a kapcsolati állapot és egy mérési küszöb a bemenet. Azonos állapotú 4, 5 és 6 értékből „5-nél nagyobb” esetén csak a 6 kerül be, „legalább 5” esetén kettő. A kiolvasott időpontot DATE változóba, a nevet szöveges változóba fogadd. Ha az oszlopok sorrendje felcserélődik, lehet konverziós hiba vagy megtévesztő kimenet.

**Mikor más az órai példa?** A metaadat alapján változó oszlopneveket előállító gyakorlatban a SQL szerkezete is változik. A ZH-próbában az értékek kötése a kérdés. [Bindok és kurzorok](../HALADO.md#dinamikus-sql)

<a id="utemezes"></a>

## 5. Ütemezett állapotváltás · hogyan ellenőrizhető lépésenként?

1. **Jogosultság a módosításra.** Egy szülő állapotát és egy kapcsolt esemény időpontját egyszerre kell vizsgálnod. Egyetlen megfelelő esemény már elég. Az EXISTS szűréshez a gyereket az aktuális szülő kulcsára kapcsold.
2. **Próba SELECT-tel.** Legyen S1 megfelelő állapottal és két lejárt eseménnyel, S2 megfelelő állapottal és csak jövőbeli eseménnyel, S3 más állapottal és egy lejárt eseménnyel. A módosítandó kulcsok listáján csak S1 jelenjen meg.
3. **Módosítás önállóan.** A próbaadatokon ellenőrizd az érintett sorok számát, a célállapotot és a második futás hatását. Előre döntsd el, hogy a lejárat egy időpillanatot vagy egy teljes naptári nap végét jelenti.
4. **Job kialakítása.** Válaszd ki a futtatandó egységet. STORED_PROCEDURE esetén a job_action az eljárás neve. PLSQL_BLOCK esetén a job_action PL/SQL utasításblokk szövege. A kézi és az ütemezett futásnak ugyanazt az üzleti műveletet kell elérnie. Hiányzó ütemezési részletet ne állíts be oktatói követelményként.
5. **Kézi próba és háttérfutás.** Kézi indítás után ellenőrizd a konkrét sorokat. Háttérfutásnál nézd meg a USER_SCHEDULER_JOB_RUN_DETAILS hibáit és státuszát. A tesztablak DBMS_OUTPUT kimenete a saját munkamenethez kötődik.

**Leggyakoribb téves siker.** A rutin kiír egy hibaüzenetet, majd normálisan befejeződik. A Scheduler sikeres befejezést láthat. Ha hibás státuszt is vársz, az üzenet mellett tovább kell adni a kivételt. [Ütemező részletes lépések](../HALADO.md#ütemezés)
