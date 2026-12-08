# 2. Táblák, adattípusok és kapcsolatok

[START · összes állomás](README.md) · [Keresés művelet szerint](../TEMAK/README.md)

A diagram minden dobozához rendelj táblát, minden kapcsolathoz nevezd meg a gyermeket és a szülőt. A kapott INSERT oszloplistája megmutatja a várt neveket.

| Ha ezt kérik | Nyisd meg | Így döntsd el |
|---|---|---|
| „Fix hosszú”, „kötelező”, „két tizedes” | [Mit írhatok az oszlop típusához és a VALUES után?](../TEMAK/TABLA/peldak/adattipus.md) | Válaszd ki a típust, hosszt és nullázhatóságot. Telefonszámnál és vezető nullánál próbálj szöveget. |
| „Azonosít”, „hivatkozik rá”, „utólag add hozzá” | [1 · A rajztól a működő idegen kulcsig](../TEMAK/TABLA/peldak/kulcs.md) | Táblák → szülő PK vagy UNIQUE → gyermek FK. Olvasd vissza a kapcsolatot az adatszótárból. |
| Két szülő, összetett kulcs vagy szülőtörlés | [ALTER TABLE · Mit írhatsz az utasítás után?](../TEMAK/TABLA/peldak/alter.md) | Két független kapcsolathoz két FK, együtt azonosító szülőoszlopokhoz egy többoszlopos FK kell. |
| „Egészítsd ki” a meglévő táblát | [„Adj hozzá…” · oszlopot, szabályt, sort vagy értéket?](../TEMAK/ADAT/peldak/hozzaadas.md) | Oszlophoz ADD, meglévő definícióhoz MODIFY, új szabályhoz ADD CONSTRAINT. Feltöltött táblán kötelezővé tétel előtt kezeld a NULL-okat. |

**Akkor vagy kész ezzel az ággal, ha:** A kért táblák és szabályok megvannak. Adatot csak az automatikus kulcs ellenőrzése után tölts.

[← Vissza](01-sema.md) · [Tovább → Azonosítók, betöltés és adatváltozás](03-adat.md)
