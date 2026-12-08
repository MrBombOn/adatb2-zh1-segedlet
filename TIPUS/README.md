# Objektum és gyűjtemény

[Behelyettesítési példák adattípus és szintaktikai hely szerint](../BEHELYETTESITES.md)

[Kezdőlap](../README.md) · [Feladatmondatok](../FELISMERES.md) · [Korábbi feladatsorok](../ZH/README.md)

**Ha ilyesmit olvasol:** Saját típus; konstruktor; lista; asszociatív tömb.

Különítsd el az egyetlen példányt és a több példányt befogadó gyűjteményt. Az objektumtípus készüljön el először.

[Feladatmondatok részletes levezetése és próbák](PELDAK.md)

## Ugrás a szükséges lépéshez

- [Konstruktor](#lepes-1)
- [Objektumok listája](#lepes-2)
- [Kulcs szerinti tömb](#lepes-3)

<a id="lepes-1"></a>

## 1. Konstruktor

```sql
CONSTRUCTOR FUNCTION <tipus>(<parameter> VARCHAR2) RETURN SELF AS RESULT
```

A neve a típus nevével egyezik. A törzsben SELF.<attribútum> kapja az értéket. Paraméter nélküli konstruktornál nincs formális paraméter. Saját konstruktorból az egyszerű RETURN; tér vissza.

<a id="lepes-2"></a>

## 2. Objektumok listája

```sql
CREATE TYPE <lista> AS TABLE OF <elemtipus>
```

A lista önálló SQL-típus. A SELECT-listában egyetlen megfelelő típusú objektumot képezz minden sorból. BULK COLLECT INTO <lista_valtozo> az összes példányt betölti. Üres gyűjtemény, NULL objektum és egyetlen jelzőelem három különböző eredmény.

<a id="lepes-3"></a>

## 3. Kulcs szerinti tömb

```sql
TYPE <nev> IS TABLE OF VARCHAR2(100) INDEX BY VARCHAR2(40);
```

A bal oldali típus a tárolt értéké, a jobb oldali a kulcsé. A tömböt tömb(kulcs) := érték alakban töltheted. FIRST adja az első kulcsot, NEXT(aktuális_kulcs) a következőt. A szöveges kulcsok közt ne számlálj egyesével.
