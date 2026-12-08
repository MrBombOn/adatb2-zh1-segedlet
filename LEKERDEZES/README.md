# Kapcsolás, összesítés és rangsor

[Behelyettesítési példák adattípus és szintaktikai hely szerint](../BEHELYETTESITES.md)

[Kezdőlap](../README.md) · [Feladatmondatok](../FELISMERES.md) · [Korábbi feladatsorok](../ZH/README.md)

**Ha ilyesmit olvasol:** Pár nélkül is; csoportonként; minden sor mellett; legutolsó.

Írd fel, mit jelent egy kimeneti sor. Egy sor szülőnként és egy sor minden gyermekhez különböző számolást kíván.

[Feladatmondatok részletes levezetése és próbák](PELDAK.md)

## Ugrás a szükséges lépéshez

- [Kapcsolás](#lepes-1)
- [Csoport és lista](#lepes-2)
- [Sorszám sorvesztés nélkül](#lepes-3)
- [Rendezett első sor](#lepes-4)
- [Nézet](#lepes-5)

<a id="lepes-1"></a>

## 1. Kapcsolás

```sql
LEFT JOIN <gyerek> g ON g.<fk> = s.<pk>
```

Az s a FROM-ban felvett szülő. Ha nincs gyerek, a szülő megmarad, g oszlopai NULL-ok. Egy szülő három gyerekkel három kapcsolt sort ad.

<a id="lepes-2"></a>

## 2. Csoport és lista

```sql
COUNT(g.<pk>)
LISTAGG(<szoveg>, '<jel>') WITHIN GROUP (ORDER BY <rendezes>)
```

Ezek SELECT-listába illő külön kifejezések. A nem üres gyerekkulcsok számolása üres szülőnél 0. Az elválasztó lehet például '/' vagy '|'. A GROUP BY felsorolja az egy csoportot kijelölő oszlopokat. A HAVING az elkészült csoportokat szűri.

<a id="lepes-3"></a>

## 3. Sorszám sorvesztés nélkül

```sql
ROW_NUMBER() OVER (PARTITION BY <csoport> ORDER BY <ertek> DESC, <kulcs>)
```

Azonos csoporton belül indul újra a számláló. Az egyedi második kulcs holtversenynél dönt. Összeghez SUM(<ertek>) OVER (PARTITION BY <csoport>) használható.

<a id="lepes-4"></a>

## 4. Rendezett első sor

```sql
ORDER BY <nev> DESC, <kulcs>
-- a külső lekérdezésben:
WHERE ROWNUM <= <darab>
```

A két rész más-más lekérdezési szintre kerül. Előbb szűrd és rendezd a jelölteket, majd kívül válaszd ki a darabszámot. Ha a nyerteshez minden kapcsolt sor kell, a kiválasztás után kapcsolj.

<a id="lepes-5"></a>

## 5. Nézet

```sql
CREATE OR REPLACE VIEW <nev> AS <lekerdezes>
```

A név az új objektumé. Az AS utáni lekérdezést önmagában is futtasd le. A számított oszlopoknak adj nevet, például AS darab.
