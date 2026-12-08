# Opcionális keresőfeltételek és objektumlista

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)



1. Nevezd el a két bemenetet, és határozd meg a hiányuk jelentését. Egy hiányzó névrészlet például jelentheti a névszűrés kikapcsolását. Ez más feladat, mint a NULL nevű rekordok keresése.
2. A dátumhatárt DATE típusú változóban tartsd. A névrészlet szöveges érték. A keresési mintában a százalék mindkét oldalon részszövegkeresést jelent, kizárólag a végén pedig előtagkeresést.
3. Rajzolj négy sort a név megadva/hiányzik és dátum megadva/hiányzik kombinációkhoz. Mindegyiknél írd fel, hány kötési hely van a ténylegesen összeálló SQL-ben. Az órai belső SELECT állandó számú helyet tart fenn. Ha más felépítést választasz, a USING listát annak megfelelően kell alakítani.
4. A SELECT-lista egy objektumpéldányt képezzen soronként, ha a visszatérő gyűjtemény ilyen példányokat tárol. Nulla találatnál vizsgáld a lista COUNT-ját. Egyetlen találatnál nézd meg a példány két attribútumát külön.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az értéket futáskor add át.”

1. Készíts két rövid listát. Az elsőben a bindhelyekhez tartozó bemenetek, a másodikban a SELECT oszlopaihoz tartozó célváltozók legyenek.
2. Paraméterként add át az értékeket. Oszlop- vagy táblanevet az ellenőrzött szerkezetből válassz, mivel értékbind erre nem alkalmas.
3. Próbálj üres eredményt és aposztrófot tartalmazó keresett szöveget. A sikeres és hibás futások után vizsgáld a kurzor lezárását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 4. Dinamikus lekérdezés két bemenettel](../../GYAKORLAS/ZH/proba3/04-4-dinamikus-lekerdezes-ket-bemenettel.md).

---

[← Összetett órai példák](README.md) · [Következő → Oszloponkénti statisztika ismeretlen oszlopnevekkel](oszloponkenti-statisztika-ismeretlen-oszlopnevekkel.md) · [Elakadtam](../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../TEMAK/HALADO/peldak/kereso.md)
