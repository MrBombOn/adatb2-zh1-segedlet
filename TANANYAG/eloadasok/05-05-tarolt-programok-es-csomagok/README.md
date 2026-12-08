# 05. Tárolt programok és csomagok

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A specifikáció mutatja, mit hívhat a kliens. A törzs adja a megvalósítást. Ha a létrehozás után INVALID az objektum, az első fordítási hibát és az érintett függőséget vizsgáld. [Kapcsolódó magyarázat](../../../PROGRAM/PELDAK.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Legyen a csomagban egy közös alapérték.”

1. A fejléc alapján írj fel egy megengedett külső hívást. A csak belülről használt változót a törzsben deklaráld.
2. Az inicializálás kerüljön arra az útra, amely egyszer fut a csomag példányosításakor. Minden normál művelet saját alprogramba kerüljön.
3. Hívd meg kétszer ugyanabban a kapcsolatban, majd új kapcsolatban is. A munkamenetek csomagállapota elkülönül.
