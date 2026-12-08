# 06_pkg_my_package.pck · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (5) · Eljárás, előzmény, csomag és output

Kövesd végig a módosított kulcsot az eredeti és a történeti táblában. A tesztfájlban különítsd el a hívás paramétereit és a megfigyelt kimenetet. [Kapcsolódó magyarázat](../../../TEMAK/PROGRAM/README.md)

## Mit keress a saját példányodban?

- **DBMS_OUTPUT**. Futtatáskor az adott kapcsolat outputját figyeld. Külön vizsgáld a visszatérési értéket.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Legyen a csomagban egy közös alapérték.”

1. A fejléc alapján írj fel egy megengedett külső hívást. A csak belülről használt változót a törzsben deklaráld.
2. Az inicializálás kerüljön arra az útra, amely egyszer fut a csomag példányosításakor. Minden normál művelet saját alprogramba kerüljön.
3. Hívd meg kétszer ugyanabban a kapcsolatban, majd új kapcsolatban is. A munkamenetek csomagállapota elkülönül.

**Hasonló művelet korábbi lapon:** [PROBA2 / 4. Csomag és három művelet](../../../GYAKORLAS/ZH/proba2/04-4-csomag-es-harom-muvelet.md) · [ZH2 / 4. Óradíjkezelő csomag](../../../GYAKORLAS/ZH/zh2/04-4-oradijkezelo-csomag.md).

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `DBMS_OUTPUT.PUT_LINE` – kimeneti sor írása.

---

[← 05_change_owner.prc · olvasási útmutató](05-change-owner-prc.md) · [Következő → 07_pkg_my_package_test.tst · olvasási útmutató](07-pkg-my-package-test-tst.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
