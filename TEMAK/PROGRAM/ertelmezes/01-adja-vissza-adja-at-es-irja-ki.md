# „Adja vissza”, „adja át” és „írja ki”

[Vissza a START döntési pontjához](../../../START/05-program.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

Egy számított 18 három különböző felületen jelenhet meg. A függvény hívója kifejezésként kapja meg. Az OUT paraméterhez a hívó saját változót ad át. A konzolos sor a felhasználó által elolvasható üzenet.

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/kurzor.md)

```sql
DBMS_OUTPUT.PUT_LINE(<kifejezes>);
```

**A kódrészlet olvasása.** A kifejezés helyére kerülhet változó vagy összefűzött szöveg. Ez a hívás nem tölti ki automatikusan az OUT változót. A tesztablakban kapcsold be a DBMS Output megjelenítését.

**Próbáld ki.** OUT esetén a hívás után jelenítsd meg a hívó változóját. Függvénynél ellenőrizd a RETURN értéket minden ágon.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Adja vissza az értéket, vagy írja ki?”

1. A függvény deklarált visszatérési típusát, az eljárás OUT paraméterét és a konzolos üzenetet jelöld három külön kimenetként.
2. OUT paraméterhez írható hívói változót adj. Kiírásnál nyisd meg a megfelelő kapcsolat outputját.
3. A hívás után olvasd vissza az eredményt onnan, ahová a feladat kéri. A megjelent üzenet önmagában nem igazolja, hogy az OUT érték beállt.

---

[← PL/SQL vezérlés és kimenet · feladatmondatok példákkal](README.md) · [Következő → „Nincs találat” és „nincs kapcsolt sora”](02-nincs-talalat-es-nincs-kapcsolt-sora.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/kurzor.md)
