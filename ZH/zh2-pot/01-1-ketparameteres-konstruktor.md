# 1. Kétparaméteres konstruktor

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** A nevet és az azonosító szöveget a paraméterekből kapja a példány, a harmadik attribútum előírt kezdőértékből származik. Ezután külön SQL listatípust kell létrehozni.

**Szintaktikai kapaszkodó**

```sql
CONSTRUCTOR FUNCTION <tipus>(<parameter> VARCHAR2) RETURN SELF AS RESULT
```

A neve a típus nevével egyezik. A törzsben SELF.<attribútum> kapja az értéket. Paraméter nélküli konstruktornál nincs formális paraméter. Saját konstruktorból az egyszerű RETURN; tér vissza.

**Önellenőrzés.** A rövid konstruktor próbahívásánál ellenőrizd az alapértéket. A normál adatsoroknál a tényleges díjat is őrizd meg.

[Részletesen: Konstruktor](../../TIPUS/README.md#lepes-1) · [Értelmezési példa: „Csak két paramétert várjon”](../../TIPUS/PELDAK.md#pelda-1)
