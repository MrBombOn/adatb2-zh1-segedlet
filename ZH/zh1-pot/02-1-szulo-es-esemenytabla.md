# 1. Szülő és eseménytábla

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Különítsd el az egyszer tárolt törzsadatot az egyes kölcsönzések eseményadataitól. A dátum és az olvasó például az eseményt jellemzi.

**Szintaktikai kapaszkodó**

```sql
CREATE TABLE <tabla> (
  <oszlop1> <tipus1>,
  <oszlop2> <tipus2>
)
```

A zárójelben oszlopnév és típus párok állnak. Az utolsó pár után nincs vessző. Egy oszlop például cimke VARCHAR2(40 CHAR). NUMBER(6,3) összesen hat számjegyet enged, ebből hármat a tizedesjel után. A DATE időrészt is tárol.

**Önellenőrzés.** Egy szülőhöz két eseménysor is kapcsolható legyen.

[Részletesen: Oszlopdefiníció](../../TABLA/README.md#lepes-1) · [Értelmezési példa: „Tároljuk” és „egy elemhez több esemény tartozhat”](../../TABLA/PELDAK.md#pelda-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Melyik táblában tároljam ezt az adatot?”

1. Írj két külön eseményt ugyanahhoz az eszközhöz. Jelöld, mely tulajdonság marad közös és melyik változik eseményenként.
2. Rendelj oszloptípust a tárolt jelentéshez. A `0012` kód szövegként megtartja a vezető nullákat.
3. Rajzolj be egy második eseménysort. A két eseménynek külön azonosítója, de ugyanaz az eszközhivatkozása lehet.

**Hasonló művelet korábbi lapon:** [ZH1 / 2. Két összefüggő tábla](../zh1/02-2-ket-osszefuggo-tabla.md) · [ZH1-POTPOT / 1. Mezőtípusok kiválasztása](../zh1-potpot/02-1-mezotipusok-kivalasztasa.md).
