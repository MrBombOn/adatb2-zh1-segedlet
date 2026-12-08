# 4. Ütemező

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

```sql
DBMS_SCHEDULER.CREATE_JOB(...)
DBMS_SCHEDULER.RUN_JOB(...)
```

A job_name a job neve, job_action a futtatandó művelet. Tárolt eljárásnál a job_type értéke STORED_PROCEDURE. Előbb kézi futással ellenőrizd az adatváltozást, majd az ütemezést. A hívások PL/SQL blokkba kerülnek.
