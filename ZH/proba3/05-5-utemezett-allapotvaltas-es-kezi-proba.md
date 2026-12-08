# 5. Ütemezett állapotváltás és kézi próba

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Elsőként csak listázd az előírt státuszú, lejárt hozzárendeléssel rendelkező sorokat. A módosító rutin szűrése ugyanezt a halmazt érintse. Ellenőrizd a CREATE JOB jogot, majd készíts külön kézi futtatási próbát.

**Szintaktikai kapaszkodó**

```sql
DBMS_SCHEDULER.CREATE_JOB(...)
DBMS_SCHEDULER.RUN_JOB(...)
```

A job_name a job neve, job_action a futtatandó művelet. Tárolt eljárásnál a job_type értéke STORED_PROCEDURE. Előbb kézi futással ellenőrizd az adatváltozást, majd az ütemezést. A hívások PL/SQL blokkba kerülnek.

**Önellenőrzés.** Legyen lejárt és jövőbeli határidő, valamint más státuszú sor. Jegyezd fel, mely kulcsok változhatnak. A job hibaágát és a futás eredményét is vizsgáld.

[Részletesen: Ütemező](../../HALADO/README.md#lepes-4) · [Értelmezési példa: „Ütemezve” és „kézzel is indítható”](../../HALADO/PELDAK.md#pelda-4)
