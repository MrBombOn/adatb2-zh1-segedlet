# 3. Azonosítók, betöltés és adatváltozás

[START · összes állomás](README.md) · [Keresés művelet szerint](../TEMAK/README.md)

Olvasd el az INSERT első szülősorát és az első gyermekhivatkozást. Ha a szülő beszúrásából hiányzik az ID, a generálásnak már a betöltés előtt működnie kell.

| Ha ezt kérik | Nyisd meg | Így döntsd el |
|---|---|---|
| Kezdőérték, automatikus ID, verzió vagy auditmező | [2 · Azonosító, auditmezők és próbabetöltés](../TEMAK/HALADO/peldak/trigger.md) | Szekvencia → sortrigger → szülősor → gyermeksor. Auditnál külön ellenőrizd az INSERT és az UPDATE ágát. |
| Több sor vagy két céltábla | [1. Egyszerre több sor](../TEMAK/ADAT/lepesek/01-1-egyszerre-tobb-sor.md) | Azonos feltételhez több cél is illik? INSERT ALL. Kizárólag az első megfelelő ág kell? INSERT FIRST. |
| Üres másolat vagy hiányzó sorok átvétele | [2. Üres másolat és egyeztetés](../TEMAK/ADAT/lepesek/02-2-ures-masolat-es-egyeztetes.md) | Először a céltábla szerkezetét vizsgáld, utána a forrás–cél egyezés kulcsát. |
| Ismételhető archívum külön eljárásban | [4 · Archívum feltöltése ismételhető MERGE utasítással](../TEMAK/ADAT/peldak/archiv.md) | MERGE az azonosítón, hiányzó párhoz beszúrás. Futtasd kétszer, majd mérd a darabszámot. |
| Frissítés dátum vagy feltétel alapján | [5. Célzott módosítás](../TEMAK/ADAT/lepesek/05-5-celzott-modositas.md) | Az érintett sorokat ugyanazzal a WHERE feltétellel előbb kérdezd le. Döntsd el, hogy új értéket vagy növekményt kérnek. |

**Akkor vagy kész ezzel az ággal, ha:** A szülő és a gyermek sorai párosíthatók. Ha a feladat eljárást kér a módosítás köré, menj az 5. állomásra.

[← Vissza](02-tabla.md) · [Tovább → Lekérdezés, nézet és üres találat](04-lekerdezes.md)
