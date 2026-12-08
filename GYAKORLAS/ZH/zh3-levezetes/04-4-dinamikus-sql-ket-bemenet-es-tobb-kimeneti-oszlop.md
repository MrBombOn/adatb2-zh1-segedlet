# 4. Dinamikus SQL · két bemenet és több kimeneti oszlop

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Papíron készíts két listát.** Az elsőn a szűrők legyenek a kötési helyek sorrendjében. A másodikon a kimeneti oszlopok a SELECT-lista sorrendjében. A USING az első listát, a FETCH INTO a másodikat követi. A kettő darabszáma is eltérhet.

1. Indulj állandó szövegű lekérdezésből, hogy a mezők és a feltételek külön ellenőrizhetők legyenek.
2. Az adatértékeket jelöld kötési hellyel a szövegben. A saját PL/SQL paraméterek értékeit átadáskor kapja az SQL. Szöveges értékhez így nem kell kézzel aposztrófokat beilleszteni.
3. Ismert kimeneti oszlopok és sok sor esetén REF CURSOR használható. Minden FETCH után a feldolgozás előtt vizsgáld meg, érkezett-e sor. Üres eredménynek nulla kiírt adatsor felel meg.
4. Írd fel, mi történik, ha a hiba megnyitás előtt, illetve sikeres megnyitás után keletkezik. A megnyitott erőforrás zárása mind a normál, mind az érintett hibaágon szükséges.

**Példa idegen adatokkal.** Tegyük fel, hogy a kapcsolati állapot és egy mérési küszöb a bemenet. Azonos állapotú 4, 5 és 6 értékből „5-nél nagyobb” esetén csak a 6 kerül be, „legalább 5” esetén kettő. A kiolvasott időpontot DATE változóba, a nevet szöveges változóba fogadd. Ha az oszlopok sorrendje felcserélődik, lehet konverziós hiba vagy megtévesztő kimenet.

**Mikor más az órai példa?** A metaadat alapján változó oszlopneveket előállító gyakorlatban a SQL szerkezete is változik. A ZH-próbában az értékek kötése a kérdés. [Bindok és kurzorok](../../../TEMAK/HALADO/attekintes.md#dinamikus-sql)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az értéket futáskor add át.”

1. Készíts két rövid listát. Az elsőben a bindhelyekhez tartozó bemenetek, a másodikban a SELECT oszlopaihoz tartozó célváltozók legyenek.
2. Paraméterként add át az értékeket. Oszlop- vagy táblanevet az ellenőrzött szerkezetből válassz, mivel értékbind erre nem alkalmas.
3. Próbálj üres eredményt és aposztrófot tartalmazó keresett szöveget. A sikeres és hibás futások után vizsgáld a kurzor lezárását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 4. Dinamikus lekérdezés két bemenettel](../proba3/04-4-dinamikus-lekerdezes-ket-bemenettel.md).

---

[← 3. Zárolt módosítás · a négy futási út](03-3-zarolt-modositas-a-negy-futasi-ut.md) · [Következő → 5. Ütemezett állapotváltás · hogyan ellenőrizhető lépésenként?](05-5-utemezett-allapotvaltas-hogyan-ellenorizheto-lepesenkent.md) · [Következő → 5. Ütemezett állapotváltás · hogyan ellenőrizhető lépésenként?](05-5-utemezett-allapotvaltas-hogyan-ellenorizheto-lepesenkent.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/kereso.md)
