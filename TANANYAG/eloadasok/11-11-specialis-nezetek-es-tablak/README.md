# 11. Speciális nézetek és táblák

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Nézet definíciót tárol, materializált nézet eredményadatot is. Ideiglenes táblánál az ON COMMIT opció dönt az adat élettartamáról. Külső táblához a DIRECTORY szerveroldali helyre mutat. [Kapcsolódó magyarázat](../../../HALADO.md#kitekintés)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „A köztes sorok csak a feldolgozás alatt éljenek.”

1. Válassz munkamenethez vagy tranzakcióhoz kötött élettartamot a feladat elvárt viselkedése alapján.
2. Ugyanabban a kapcsolatban commit előtt és után is számold meg a saját sorokat.
3. Új kapcsolatban is ellenőrizd a táblát. A definíció közös, az ideiglenes sorok a saját munkamenethez tartoznak.
