# 05. Tárolt programok és csomagok

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

A specifikáció mutatja, mit hívhat a kliens. A törzs adja a megvalósítást. Ha a létrehozás után INVALID az objektum, az első fordítási hibát és az érintett függőséget vizsgáld. [Kapcsolódó magyarázat](../../../TEMAK/PROGRAM/PELDAK.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Legyen a csomagban egy közös alapérték.”

1. A fejléc alapján írj fel egy megengedett külső hívást. A csak belülről használt változót a törzsben deklaráld.
2. Az inicializálás kerüljön arra az útra, amely egyszer fut a csomag példányosításakor. Minden normál művelet saját alprogramba kerüljön.
3. Hívd meg kétszer ugyanabban a kapcsolatban, majd új kapcsolatban is. A munkamenetek csomagállapota elkülönül.

## Hogyan hívok meg egy csomagba tett függvényt?

~~~sql
CREATE OR REPLACE PACKAGE eg_skala AS
  FUNCTION dupla(p_ertek NUMBER) RETURN NUMBER;
END;
/
CREATE OR REPLACE PACKAGE BODY eg_skala AS
  FUNCTION dupla(p_ertek NUMBER) RETURN NUMBER IS
  BEGIN
    RETURN p_ertek * 2;
  END;
END;
/
SELECT eg_skala.dupla(7) FROM dual;
~~~

14-et várj. A specifikációban deklarált név és paraméterlista a törzsben is ugyanolyan. Ha a specifikáció hibás, a törzs újrafordítása előtt azt javítsd.

---

[← 04. Táblák, nézetek, indexek és partíciók](../04-04-tablak-nezetek-indexek-es-particiok/README.md) · [Következő → 06. Elágazások, ciklusok és kurzor](../06-06-elagazasok-ciklusok-es-kurzor/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
