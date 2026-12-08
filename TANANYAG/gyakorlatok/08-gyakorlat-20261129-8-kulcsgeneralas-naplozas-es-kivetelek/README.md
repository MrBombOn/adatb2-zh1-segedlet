# Gyakorlat-20261129 (8) · Kulcsgenerálás, naplózás és kivételek

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Kövesd az eseményláncot a beszúrástól a triggeren keresztül a naplóig. Kísérletként írd fel, rollback után melyik változás maradhat meg, ha a napló autonóm tranzakcióban készült. [Kapcsolódó magyarázat](../../../ZH/zh3-levezetes.md#hibak)

- [00_sys.sql](00-sys-sql.md)
- [01_sys_grant_to_dog_manager.sql](01-sys-grant-to-dog-manager-sql.md)
- [02_dog_seq.sql](02-dog-seq-sql.md)
- [03_dog_seq_trg.trg](03-dog-seq-trg-trg.md)
- [04_dog_manager_vacc_type_alters_seq.sql](04-dog-manager-vacc-type-alters-seq-sql.md)
- [05_vacc_type_trg.trg](05-vacc-type-trg-trg.md)
- [06_dog_manager_vacc_type_h.sql](06-dog-manager-vacc-type-h-sql.md)
- [07_vacc_type_h_trg.trg](07-vacc-type-h-trg-trg.md)
- [08_pkg_dog_owner.pck](08-pkg-dog-owner-pck.md)
- [09_dog_owner_ch_trg.trg](09-dog-owner-ch-trg-trg.md)
- [10_err_log.sql](10-err-log-sql.md)
- [11_pkg_err_log.pck](11-pkg-err-log-pck.md)
- [12_pkg_exception.pks](12-pkg-exception-pks.md)
- [13_pkg_dog_owner.pck](13-pkg-dog-owner-pck.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Külön kódot kapjon a hibás adat és a hiányzó rekord.”

1. Írj két próbát: egy hiányzó azonosítót és egy létező azonosítót érvénytelen bemenettel. Mindkét esethez rendeld hozzá az elvárt kódot.
2. A deklarált kivételhez kapcsolt számot egyeztesd a ténylegesen kiváltott hibával. A kezelők között a neve szerint felismert eset előzze meg az általános ágat.
3. A hívó oldalán ellenőrizd a kódot is. A konzolos szöveg helyessége mellett a hívás sikeres vagy hibás befejezése külön megfigyelés.

**Hasonló művelet korábbi lapon:** [PROBA3 / 2. Közös hibacsomag](../../../ZH/proba3/02-2-kozos-hibacsomag.md).
