# 02_job.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (9) · Scheduler és dinamikus kurzorok

Hasonlítsd össze a natív REF CURSOR, az EXECUTE IMMEDIATE és a DBMS_SQL életciklusát. A DBMS_SQL.DEFINE_COLUMN az eredmény helyét és típusát készíti elő, a COLUMN_VALUE a FETCH után olvassa ki az adott oszlopot. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#dinamikus)

## Mit keress a saját példányodban?

- **WHEN OTHERS**. Figyeld meg, hogy a hibát a hívó megkapja-e, és mi szabadul fel a hibaágon.
- **SELECT**. Írd fel, mit jelent egy eredménysor. A szűrés és a kapcsolások után ellenőrizd a darabszámot.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Fusson ütemezve, és próbálható legyen kézzel.”

1. Előbb a művelet SELECT alapú előnézetét készítsd el, hogy ismerd a módosítható kulcsokat.
2. Teszteld külön a tárolt rutint és a job kézi indítását. Írd fel, melyik séma a job tulajdonosa és milyen jogosultságot igényel.
3. Nézd meg az adatváltozást és a Scheduler futási állapotát is. Lenyelt kivételnél a job sikeresnek tűnhet, miközben az adat változatlan.

**Hasonló művelet korábbi lapon:** [PROBA3 / 5. Ütemezett állapotváltás és kézi próba](../../../GYAKORLAS/ZH/proba3/05-5-utemezett-allapotvaltas-es-kezi-proba.md).

---

[← 01_sys_grant.sql · olvasási útmutató](01-sys-grant-sql.md) · [Következő → 03_dog_manager_cursor.sql · olvasási útmutató](03-dog-manager-cursor-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/idozites.md)
