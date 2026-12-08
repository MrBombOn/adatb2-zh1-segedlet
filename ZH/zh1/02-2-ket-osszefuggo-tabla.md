# 2. Két összefüggő tábla

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Oszd két listára az adatokat aszerint, melyik entitást jellemzik. Az azonosító és ár szám, a megnevezés szöveg, a regisztráció dátum. A kapcsolat hivatkozó oldala a sok példányt tartalmazó táblába kerül.

**Szintaktikai kapaszkodó**

```sql
CREATE TABLE <tabla> (
  <oszlop1> <tipus1>,
  <oszlop2> <tipus2>
)
```

A zárójelben oszlopnév és típus párok állnak. Az utolsó pár után nincs vessző. Egy oszlop például cimke VARCHAR2(40 CHAR). NUMBER(6,3) összesen hat számjegyet enged, ebből hármat a tizedesjel után. A DATE időrészt is tárol.

**Önellenőrzés.** Minden kért mező pontosan egy helyen szerepeljen. A kötelező név kihagyása váltson ki hibát.

[Részletesen: Oszlopdefiníció](../../TABLA/README.md#lepes-1) · [Értelmezési példa: „Tároljuk” és „egy elemhez több esemény tartozhat”](../../TABLA/PELDAK.md#pelda-1)
