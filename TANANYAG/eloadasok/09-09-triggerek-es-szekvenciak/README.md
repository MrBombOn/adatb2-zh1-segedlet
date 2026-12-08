# 09. Triggerek és szekvenciák

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Válaszd meg az eseményt, az időpontot és a szintet. Sortriggerben az OLD és NEW szerepe INSERT, UPDATE és DELETE esetében eltér. Új kulcshoz előbb működő szekvencia szükséges. [Kapcsolódó magyarázat](../../../HALADO/README.md#lepes-1)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az azonosító beszúráskor keletkezzen.”

1. Táblánként ellenőrizd, melyik kulcsot és melyik szekvenciát párosítod. A kezdőértéket még betöltés előtt állítsd be.
2. A sortrigger fordítását az első INSERT előtt ellenőrizd. A NEXTVAL próbából történő meghívása is elfogyaszt egy értéket.
3. Az első ténylegesen beszúrt sort kérdezd le. Utána nézd meg, hogy a kapcsolt tesztsor ugyanarra a kulcsra mutat-e.

**Hasonló művelet korábbi lapon:** [PROBA3 / 1. Automatikus kulcsok a betöltés előtt](../../../ZH/proba3/01-1-automatikus-kulcsok-a-betoltes-elott.md).
