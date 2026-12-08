# „Más tranzakció ne módosíthassa” és „dobd tovább”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Az azonosítás és a védelem ugyanarra a sorra vonatkozzon. A munkamenet a zároló lekérdezés után ellenőrzi és módosítja a sort. A feladat szerinti hiba kiírása és a hívó értesítése két külön művelet.

```sql
FOR UPDATE NOWAIT
```

**A kódrészlet olvasása.** Ez a SELECT végére kerülő változat foglalt sornál rögtön jelez. Sima FOR UPDATE esetén a második kapcsolat várhat. Az elkapott aktuális kivételt a kezelőágban a RAISE; adja tovább. Eltérő előírt üzleti kódnál külön leképezést használj.

**Próbáld ki.** Az első kapcsolat tartsa meg a tranzakciót, a második ugyanazt a kulcsot próbálja. A próba után az első kapcsolatban COMMIT vagy ROLLBACK oldja a zárat.
