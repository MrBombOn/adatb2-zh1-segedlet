# „Más tranzakció ne módosíthassa” és „dobd tovább”

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Az azonosítás és a védelem ugyanarra a sorra vonatkozzon. A munkamenet a zároló lekérdezés után ellenőrzi és módosítja a sort. A feladat szerinti hiba kiírása és a hívó értesítése két külön művelet.

**A SELECT végére illeszthető záradék.**

```sql
FOR UPDATE NOWAIT
```

**A kódrészlet olvasása.** Ez a SELECT végére kerülő változat foglalt sornál rögtön jelez. Sima FOR UPDATE esetén a második kapcsolat várhat. Az elkapott aktuális kivételt a kezelőágban a RAISE; adja tovább. Eltérő előírt üzleti kódnál külön leképezést használj.

**Próbáld ki.** Az első kapcsolat tartsa meg a tranzakciót, a második ugyanazt a kulcsot próbálja. A próba után az első kapcsolatban COMMIT vagy ROLLBACK oldja a zárat.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Másik tranzakció ne tudja közben átírni.”

1. Válassz ki egy azonosítót két külön munkamenethez. Az elsőben a célzott sor olvasásával együtt kérd a zárat.
2. A másodikból ugyanazt a kulcsot próbáld meg. A NOWAIT azonnal jelez, a sima zárolás várakozhat.
3. Zárd le az első tranzakciót, majd ismételd meg a második próbát. Egy másik kulccsal végzett próba segít elkülöníteni a sorok hatását.

**Hasonló művelet korábbi lapon:** [PROBA3 / 3. Zárolt módosítás és továbbadott hiba](../../../GYAKORLAS/ZH/proba3/03-3-zarolt-modositas-es-tovabbadott-hiba.md).

---

[← „A betöltő szkript érintetlenül futtatható legyen”](01-a-betolto-szkript-erintetlenul-futtathato-legyen.md) · [Következő → „Paraméterezve, futás közben”](03-parameterezve-futas-kozben.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/modositas.md)
