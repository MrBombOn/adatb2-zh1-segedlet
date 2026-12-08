# Táblák és megszorítások

[Behelyettesítési példák adattípus és szintaktikai hely szerint](../BEHELYETTESITES.md)

[Kezdőlap](../README.md) · [Feladatmondatok](../FELISMERES.md) · [Korábbi feladatsorok](../ZH/README.md)

**Ha ilyesmit olvasol:** Tároljuk; kötelező; egyedi; utólag add hozzá.

Rajzolj minden entitásnak saját táblát. Húzd alá, mi azonosít egy sort. A kapcsoló oszlop arra a sorra mutat, amelyhez az adat tartozik.

[Feladatmondatok részletes levezetése és próbák](PELDAK.md)

## Ugrás a szükséges lépéshez

- [Oszlopdefiníció](#lepes-1)
- [Kulcs vagy ellenőrzés](#lepes-2)
- [Kötelező érték](#lepes-3)

<a id="lepes-1"></a>

## 1. Oszlopdefiníció

```sql
CREATE TABLE <tabla> (
  <oszlop1> <tipus1>,
  <oszlop2> <tipus2>
)
```

A zárójelben oszlopnév és típus párok állnak. Az utolsó pár után nincs vessző. Egy oszlop például cimke VARCHAR2(40 CHAR). NUMBER(6,3) összesen hat számjegyet enged, ebből hármat a tizedesjel után. A DATE időrészt is tárol.

<a id="lepes-2"></a>

## 2. Kulcs vagy ellenőrzés

```sql
ALTER TABLE <tabla> ADD CONSTRAINT <szabaly_neve> <szabaly>
```

A szabály lehet PRIMARY KEY (<id>), UNIQUE (<nev>), CHECK (<ertek> > 0) vagy FOREIGN KEY (<fk>) REFERENCES <szulo>(<pk>). A név saját azonosító, például ck_minta_suly. A szülő hivatkozott kulcsa már létezzen.

<a id="lepes-3"></a>

## 3. Kötelező érték

```sql
<oszlop> <tipus> CONSTRAINT <nev> NOT NULL
```

Táblalétrehozáskor ez egy oszlop teljes definíciója. Utólag az ALTER TABLE ... MODIFY (...) alakba tedd az oszlop nevét és a kötelezőségi megszorítást. Próbálj üres értéket és egy ismétlődő értéket külön.
