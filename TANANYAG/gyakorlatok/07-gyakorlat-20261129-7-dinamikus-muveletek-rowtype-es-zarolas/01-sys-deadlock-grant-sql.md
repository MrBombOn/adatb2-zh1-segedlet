# 01_sys_deadlock_grant.sql · olvasási útmutató

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Kurzuscsomag:** Gyakorlat-20261129 (7) · Dinamikus műveletek, %ROWTYPE és zárolás

Ugyanazt a kulcsot két külön sessionben vizsgáld. Írd fel külön, ki tartja az első zárat és mely műveletre vár a másik session. Egyetlen várakozás még nem jelent deadlockot. [Kapcsolódó magyarázat](../../../GYAKORLAS/ZH/zh3-levezetes.md#zarolas)

## Mit keress a saját példányodban?

Azonosítsd a deklarált típust vagy a hívott programegységet. Nézd meg a fájl előfeltételeit és a létrejövő objektumot a csomag többi fájljában.

**Visszaellenőrzés.** Írd fel egy bemenet, állapot vagy deklaráció megváltoztatása előtt a várt hatást. Hasonlítsd össze a tényleges fordítási állapottal vagy kimenettel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Másik tranzakció ne tudja közben átírni.”

1. Válassz ki egy azonosítót két külön munkamenethez. Az elsőben a célzott sor olvasásával együtt kérd a zárat.
2. A másodikból ugyanazt a kulcsot próbáld meg. A NOWAIT azonnal jelez, a sima zárolás várakozhat.
3. Zárd le az első tranzakciót, majd ismételd meg a második próbát. Egy másik kulccsal végzett próba segít elkülöníteni a sorok hatását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 3. Zárolt módosítás és továbbadott hiba](../../../GYAKORLAS/ZH/proba3/03-3-zarolt-modositas-es-tovabbadott-hiba.md).

**A saját Moodle-fájlodban kereshető műveletek**, az első szövegbeli előfordulásuk sorrendjében:

- `GRANT` – jogok kiosztása.

---

[← 00_sys.sql · olvasási útmutató](00-sys-sql.md) · [Következő → 02_dynamic.sql · olvasási útmutató](02-dynamic-sql.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
