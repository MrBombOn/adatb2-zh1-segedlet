# „Adja vissza”, „adja át” és „írja ki”

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

Egy számított 18 három különböző felületen jelenhet meg. A függvény hívója kifejezésként kapja meg. Az OUT paraméterhez a hívó saját változót ad át. A konzolos sor a felhasználó által elolvasható üzenet.

```sql
DBMS_OUTPUT.PUT_LINE(<kifejezes>);
```

**A kódrészlet olvasása.** A kifejezés helyére kerülhet változó vagy összefűzött szöveg. Ez a hívás nem tölti ki automatikusan az OUT változót. A tesztablakban kapcsold be a DBMS Output megjelenítését.

**Próbáld ki.** OUT esetén a hívás után jelenítsd meg a hívó változóját. Függvénynél ellenőrizd a RETURN értéket minden ágon.
