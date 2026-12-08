# PL/SQL programok

[Vissza a START döntési pontjához](../../START/05-program.md) · [Témakereső](../README.md)

[Vissza](../../README.md) · [Futtatás](../SEMA/kliens.md) · [Haladó témák](../HALADO/attekintes.md)

Az SQL azt írja le, milyen adat kell. A PL/SQL-ben változó, elágazás, ciklus és adatbázisba mentett program is lehet. Névtelen blokkban a `DECLARE` a változók helye, `BEGIN` a végrehajtás, `EXCEPTION` a futási hibák kezelése, `END;` zár. `:=` értékadás, `=` összehasonlítás. `%TYPE` oszlop adattípusát követi, `%ROWTYPE` teljes sor mezőit adja. Elágazás `IF ... THEN ... ELSIF ... THEN ... ELSE ... END IF;`. `FOR i IN 1 .. n LOOP ... END LOOP;` ismert határokhoz, `WHILE ... LOOP` feltételes ismétléshez.

[Mappa megnyitása](../FOGALMAK/PLSQL/README.md)

<a id="függvény-eljárás-kivétel"></a>

[Függvény eljárás kivétel](fogalmak/01-fuggveny-eljaras-kivetel.md)

<a id="kurzor-és-csomag"></a>

[Kurzor és csomag](fogalmak/02-kurzor-es-csomag.md)

<a id="objektumok-és-kollekciók"></a>

[Objektumok és kollekciók](../TIPUS/fogalmak/03-objektumok-es-kollekciok.md)

## Hogyan válassz aloldalt?

Először a kért kimenet alapján válassz témát. Ha egy szó vagy paraméter jelentése hiányzik, kezdd a behelyettesítési példával. Összetett kérésnél egy kisebb művelet eredményét ellenőrizd, mielőtt hozzáadod a következőt.

**Két belépési pont**

- [Első lépések PL/SQL Developerben](../SEMA/kliens.md)
- [Haladó Oracle 11g](../HALADO/attekintes.md)

---

[← Adatbázisok 2 · Oracle 11g](../../README.md) · [Következő → Haladó Oracle 11g](../HALADO/attekintes.md) · [Elakadtam](../HIBAKERESO/README.md) · [Gyakorlópélda](../../GYAKORLAS/kozos-pelda.md)
