# Adatbázisok 2 · Oracle 11g összpót

**ZH közben az oktató engedélye alapján ezt a publikus repót olvashatod.** Segédforrásként csak ezt használd. AI használata, a repó módosítása és teljes kódblokkok másolása tilos. A feladat saját megoldását a kijelölt ZH-mappában írd. A feladatmondatokhoz az alábbi lista 2. pontja vezet.

## Innen indulj

1. [Első futtatás PL/SQL Developerben](KORNYEZET.md) — kapcsolat, séma, SQL Window, Command Window, fordítás és teszt.
2. [Feladatmondatok felismerése](FELISMERES.md) — a feladat igéjétől és elvárt eredményétől a megfelelő eszközig.
3. [SQL és adatbázis-objektumok](SQL.md) — táblák, lekérdezések, adatváltoztatás, nézetek.
4. [PL/SQL programok](PLSQL.md) — blokkok, paraméterek, kivételek, kurzorok, típusok és csomagok.
5. [Triggerek, zárolás, dinamikus SQL, jobok](HALADO.md) — a ZH3 próba fő mintái és további féléves témák.
6. [Gyakorlás és időbeosztás](GYAKORLAS.md) — önálló feladatok és minden elérhető régi ZH gyakorlási útvonala.

[Összpót és szabályok](SZABALYOK.md) · [Forráslefedettség és ellenőrzés](AUDIT.md)

### Mit kezdj a helyőrzőkkel?

A `<tabla>`, `<oszlop>`, `<feltetel>` az adott feladat adataival helyettesítendő. A csúcsos zárójelek jelölések. Az objektum nevét a feladatból vagy az adatszótárból vedd. Ha értéket adsz meg, használj a típusnak megfelelő literált, például `42`, `'minta'` vagy `DATE '2026-12-01'`. A `:p` dinamikus SQL-ben bind helye, az értéke a `USING` után érkezik.

Minden feladat előtt írd le magadnak, mi az eredmény: tábla, lekérdezés, függvényérték, kimeneti paraméter, konzolos sor vagy módosított adat. Utána próbálj ki legalább egy normál és egy határesetet.
