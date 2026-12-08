# 5. Ütemezett állapotváltás és kézi próba

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Elsőként csak listázd az előírt státuszú, lejárt hozzárendeléssel rendelkező sorokat. A módosító rutin szűrése ugyanezt a halmazt érintse. Ellenőrizd a CREATE JOB jogot, majd készíts külön kézi futtatási próbát.

**Szintaktikai kapaszkodó**

**Scheduler-hívások helye egy BEGIN … END; blokkban.**

```sql
DBMS_SCHEDULER.CREATE_JOB(...)
DBMS_SCHEDULER.RUN_JOB(...)
```

A job_name a job neve, job_action a futtatandó művelet. Tárolt eljárásnál a job_type értéke STORED_PROCEDURE. Előbb kézi futással ellenőrizd az adatváltozást, majd az ütemezést. A hívások PL/SQL blokkba kerülnek.

**Önellenőrzés.** Legyen lejárt és jövőbeli határidő, valamint más státuszú sor. Jegyezd fel, mely kulcsok változhatnak. A job hibaágát és a futás eredményét is vizsgáld.

[Részletesen: Ütemező](../../../TEMAK/HALADO/README.md#lepes-4) · [Értelmezési példa: „Ütemezve” és „kézzel is indítható”](../../../TEMAK/HALADO/PELDAK.md#pelda-4)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Fusson ütemezve, és próbálható legyen kézzel.”

1. Előbb a művelet SELECT alapú előnézetét készítsd el, hogy ismerd a módosítható kulcsokat.
2. Teszteld külön a tárolt rutint és a job kézi indítását. Írd fel, melyik séma a job tulajdonosa és milyen jogosultságot igényel.
3. Nézd meg az adatváltozást és a Scheduler futási állapotát is. Lenyelt kivételnél a job sikeresnek tűnhet, miközben az adat változatlan.

---

[← 4. Dinamikus lekérdezés két bemenettel](04-4-dinamikus-lekerdezes-ket-bemenettel.md) · [Következő → ZH3-próba · öt összetett feladat levezetése](../zh3-levezetes.md) · könyvtári feladattípusok](../zh1-pot/README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/idozites.md)
