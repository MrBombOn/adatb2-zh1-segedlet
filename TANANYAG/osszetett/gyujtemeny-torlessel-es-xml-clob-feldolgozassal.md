# Gyűjtemény törléssel és XML/CLOB feldolgozással

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)



Képzelj el egy inicializált nested table-t az 1, 2 és 3 indexen tárolt elemekkel. A középső elem törlése után COUNT = 2, LAST = 3, EXISTS(2) hamis, NEXT(1) = 3. Emiatt az 1-től COUNT-ig tartó ciklus hézagos listához téves. Bejárás előtt ellenőrizd az üres esetet is.

A bónuszpélda több átalakítást kapcsol össze: relációs sorok → objektumgyűjtemény → XML → megjelenítendő szöveg. Minden lépcső után válassz ellenőrzést. A listában legyen meg a várt elemszám. Az XML-ben az ismétlődő elem azonosítsa az egy példányhoz tartozó attribútumokat. A szöveges formázást csak ezután vizsgáld. Nagy dokumentumnál a rövid VARCHAR2-be alakítás méretkorlátot érhet el.

CLOB olvasási részlet:

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../TEMAK/TIPUS/peldak/objektum.md)

```sql
DBMS_LOB.SUBSTR(<clob>, <hossz>, <kezdo_pozicio>)
```

A hossz itt a kért karakterek száma, a kezdőpozíció 1-től számít. Az ABCDE szövegben 2 karakter a 3. pozíciótól CD. Hosszhoz GETLENGTH, részszöveg helyéhez INSTR használható. A találat hiányát és a NULL bemenetet külön vizsgáld.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Nagy szövegben keress, vagy csak egy részét jelenítsd meg.”

1. Döntsd el, hogy a kimenet hossz, kezdőpozíció vagy maga a részszöveg. Ezek három különböző típusú kérés.
2. A DBMS_LOB.SUBSTR argumentumainál a kért hossz megelőzi az 1-től induló pozíciót. CLOB-nál karakterekben gondolkozz.
3. Az ABCDEF mintából a negyedik karaktertől kért kettő DE. Próbálj a szöveg végénél induló olvasást is.

---

[← Oszloponkénti statisztika ismeretlen oszlopnevekkel](oszloponkenti-statisztika-ismeretlen-oszlopnevekkel.md) · [Következő → Függőségek, napló és jogosultság több egységnél](fuggosegek-naplo-es-jogosultsag-tobb-egysegnel.md) · [Elakadtam](../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../TEMAK/TIPUS/peldak/objektum.md)
