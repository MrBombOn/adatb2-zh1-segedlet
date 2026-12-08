# 13. Nem relációs tárolás, MUMPS, MongoDB, XML

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Kitekintés a tárgyleírás szerint. Dokumentumban egy entitás változó felépítésű mezői együtt tárolhatók. XML esetén külön kérdés az XML-szerkezet előállítása, az elemek kiválasztása és a szöveg CLOB-ban kezelése. [Kapcsolódó magyarázat](../../../HALADO.md#kitekintés)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Nagy szövegben keress, vagy csak egy részét jelenítsd meg.”

1. Döntsd el, hogy a kimenet hossz, kezdőpozíció vagy maga a részszöveg. Ezek három különböző típusú kérés.
2. A DBMS_LOB.SUBSTR argumentumainál a kért hossz megelőzi az 1-től induló pozíciót. CLOB-nál karakterekben gondolkozz.
3. Az ABCDEF mintából a negyedik karaktertől kért kettő DE. Próbálj a szöveg végénél induló olvasást is.
