# 1. Mezőtípusok kiválasztása

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A telefon szövegként megtartja a vezető nullát. A járműkódhoz egy karakter kell. A távolság típusánál a teljes számjegyszámot és a tizedesek számát külön olvasd ki.

**Szintaktikai kapaszkodó**

```sql
CREATE TABLE <tabla> (
  <oszlop1> <tipus1>,
  <oszlop2> <tipus2>
)
```

A zárójelben oszlopnév és típus párok állnak. Az utolsó pár után nincs vessző. Egy oszlop például cimke VARCHAR2(40 CHAR). NUMBER(6,3) összesen hat számjegyet enged, ebből hármat a tizedesjel után. A DATE időrészt is tárol.

**Önellenőrzés.** Próbálj három tizedesjegyű adatot és vezető nullás telefonszámot.

[Részletesen: Oszlopdefiníció](../../TABLA/README.md#lepes-1) · [Értelmezési példa: „Összesen hat számjegy, három tizedes”](../../TABLA/PELDAK.md#pelda-3)
