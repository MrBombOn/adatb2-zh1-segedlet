# PL/SQL vezérlés és kimenet · feladatmondatok példákkal

[Szintaxis és lépések](README.md) · [Minden témakör](../FELISMERES.md)

- [„Adja vissza”, „adja át” és „írja ki”](#pelda-1)
- [„Nincs találat” és „nincs kapcsolt sora”](#pelda-2)
- [„A kurzor kezelését az Oracle végezze”](#pelda-3)
- [„Privát”, „csomagszintű”, „inicializáláskor”](#pelda-4)

<a id="pelda-1"></a>

## „Adja vissza”, „adja át” és „írja ki”

Egy számított 18 három különböző felületen jelenhet meg. A függvény hívója kifejezésként kapja meg. Az OUT paraméterhez a hívó saját változót ad át. A konzolos sor a felhasználó által elolvasható üzenet.

```sql
DBMS_OUTPUT.PUT_LINE(<kifejezes>);
```

**A kódrészlet olvasása.** A kifejezés helyére kerülhet változó vagy összefűzött szöveg. Ez a hívás nem tölti ki automatikusan az OUT változót. A tesztablakban kapcsold be a DBMS Output megjelenítését.

**Próbáld ki.** OUT esetén a hívás után jelenítsd meg a hívó változóját. Függvénynél ellenőrizd a RETURN értéket minden ágon.

<a id="pelda-2"></a>

## „Nincs találat” és „nincs kapcsolt sora”

Egy létező műszernél lehet még nulla mérés. Egy ismeretlen műszer azonosítója esetén szintén nulla mérés adódik. Ha a két esetre külön választ kérnek, a szülő létezését külön olvasással állapítsd meg.

```sql
WHEN NO_DATA_FOUND THEN
```

**A kódrészlet olvasása.** Ez az ág egy sort elváró SELECT INTO üres eredményére használható. Egy GROUP BY nélküli COUNT(*) nulla találat esetén is visszaad egy sort 0 értékkel. Kurzoros FOR üres halmazon egyszerűen nulla iterációt végez.

**Próbáld ki.** Készíts három próbát: ismeretlen szülő, ismert szülő gyermek nélkül, ismert szülő két gyermekkel.

<a id="pelda-3"></a>

## „A kurzor kezelését az Oracle végezze”

A megnevezett kurzor deklarációjában rögzíted a lekérdezést. A kurzoros FOR minden talált sorhoz ad egy rekordot. Egy számított oszlopot nevezhetsz el úgy, hogy a ciklusban könnyen elérd.

```sql
FOR sor IN <kurzor_neve> LOOP
```

**A kódrészlet olvasása.** A sor a ciklus aktuális rekordja. Ha a lekérdezésben AS mertek az alias, akkor sor.mertek olvasható. A ciklus végéhez END LOOP tartozik. Az első sor kezeléséhez sem kell külön FETCH.

**Próbáld ki.** Üres, egy- és kétsoros lekérdezésnél rendre 0, 1, 2 feldolgozást várj. A fejléc kiírása kívül lehet, ha egyszer kérik.

<a id="pelda-4"></a>

## „Privát”, „csomagszintű”, „inicializáláskor”

Három döntésről van szó. A változó láthatósága megmondja, hivatkozhat-e rá a csomagon kívüli program. Az elhelyezése meghatározza, mely rutinok osztoznak rajta. Az inicializáló blokk a csomag első használatakor fut a munkamenetben.

```sql
<valtozo> := <kezdoertek>;
```

**A kódrészlet olvasása.** Az értékadás a csomagtörzs utolsó BEGIN részébe kerülhet. A privát változó deklarációja a törzsben legyen a rá hivatkozó rutinok előtt. A fejléc és törzs alprogram-aláírásait fordítási hibánál hasonlítsd össze.

**Próbáld ki.** Egy munkamenetben hívd meg kétszer a rutint, majd külön kapcsolatban is. A második munkamenet saját csomagállapottal indul.
