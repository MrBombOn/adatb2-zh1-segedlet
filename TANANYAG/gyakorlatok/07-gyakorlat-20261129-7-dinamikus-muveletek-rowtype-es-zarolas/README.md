# Gyakorlat-20261129 (7) · Dinamikus műveletek, %ROWTYPE és zárolás

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../README.md)

Ugyanazt a kulcsot két külön sessionben vizsgáld. Írd fel külön, ki tartja az első zárat és mely műveletre vár a másik session. Egyetlen várakozás még nem jelent deadlockot. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#zarolas)

- [00_sys.sql](00-sys-sql.md)
- [01_sys_deadlock_grant.sql](01-sys-deadlock-grant-sql.md)
- [02_dynamic.sql](02-dynamic-sql.md)
- [03_rowtype.sql](03-rowtype-sql.md)
- [04_dog_manager_deadlock.pdc](04-dog-manager-deadlock-pdc.md)
- [05_table.sql](05-table-sql.md)
- [06_dog_change_owner.prc](06-dog-change-owner-prc.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Másik tranzakció ne tudja közben átírni.”

1. Válassz ki egy azonosítót két külön munkamenethez. Az elsőben a célzott sor olvasásával együtt kérd a zárat.
2. A másodikból ugyanazt a kulcsot próbáld meg. A NOWAIT azonnal jelez, a sima zárolás várakozhat.
3. Zárd le az első tranzakciót, majd ismételd meg a második próbát. Egy másik kulccsal végzett próba segít elkülöníteni a sorok hatását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 3. Zárolt módosítás és továbbadott hiba](../../../GYAKORLAS/ZH/proba3/03-3-zarolt-modositas-es-tovabbadott-hiba.md).

## Honnan tudja a változó egy lekérdezés mezőit?

~~~sql
DECLARE
  CURSOR c IS SELECT 5 AS darab, 'V' AS sav FROM dual;
  r c%ROWTYPE;
BEGIN
  OPEN c;
  FETCH c INTO r;
  IF c%FOUND THEN DBMS_OUTPUT.PUT_LINE(r.darab || r.sav); END IF;
  CLOSE c;
END;
/
~~~

5V jelenik meg. A rekord mezőnevei a SELECT aliasai. Teljes táblasorhoz a tábla neve után írható %ROWTYPE.

---

[← 12_assoc_array.sql · olvasási útmutató](../06-gyakorlat-20261129-6-kurzorvaltozatok-tipus-bulk-collect/12-assoc-array-sql.md) · [Következő → 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/kereso.md)
