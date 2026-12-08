# 1. Objektum, rövid konstruktor és listatípus

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Az objektumnak több attribútuma van, mint a saját konstruktor bemeneteinek. Írd fel, melyik attribútum származik paraméterből, és melyik kap alapértéket. Csak lefordult elemtípusra építs listát.

**Szintaktikai kapaszkodó**

```sql
CONSTRUCTOR FUNCTION <tipus>(<parameter> VARCHAR2) RETURN SELF AS RESULT
```

A neve a típus nevével egyezik. A törzsben SELF.<attribútum> kapja az értéket. Paraméter nélküli konstruktornál nincs formális paraméter. Saját konstruktorból az egyszerű RETURN; tér vissza.

**Önellenőrzés.** Két bemenettel hozd létre az objektumot, majd külön ellenőrizd a harmadik mezőt.

[Részletesen: Konstruktor](../../TIPUS/README.md#lepes-1) · [Értelmezési példa: „Csak két paramétert várjon”](../../TIPUS/PELDAK.md#pelda-1)
