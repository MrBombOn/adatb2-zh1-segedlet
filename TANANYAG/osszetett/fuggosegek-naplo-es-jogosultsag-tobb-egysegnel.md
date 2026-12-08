# Függőségek, napló és jogosultság több egységnél

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)



Egy tárolt rutin táblára, típusra és másik csomagra is épülhet. Fordításnál előbb az alapobjektumokat ellenőrizd, aztán a rájuk hivatkozó egységet. A USER_ERRORS első hibája gyakran közvetlenebb nyom, mint a híváskor látott invalid object üzenet.

Történeti sor írásakor különítsd el az adatváltozást és a hibanaplót. Normál tranzakcióban a történeti sor is visszagördülhet az adatváltozással. Autonóm napló esetén a külön commitolt bejegyzés megmaradhat. Próba közben jegyezd fel a várt üzleti sor és a várt naplósor állapotát siker, illetve rollback után. Az autonóm rutin ne kérje ugyanazt a zárat, amelyet az őt meghívó tranzakció tart.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Az új felhasználó jelentkezzen be, és készítsen nézetet.”

1. Sorold fel az elvárt műveleteket. Belépéshez rendszerjog, idegen tábla olvasásához objektumjog lehet szükséges.
2. A rendszerjog neve után közvetlenül TO következik. Objektumjognál az ON után a konkrét objektum neve áll.
3. Az új felhasználóval próbáld a műveletet. A jogosultságot kiosztó admin sikeres SELECT-je ezt nem ellenőrzi.

---

[← Gyűjtemény törléssel és XML/CLOB feldolgozással](gyujtemeny-torlessel-es-xml-clob-feldolgozassal.md) · [Következő → Gyakorlás az összpótra](../../GYAKORLAS/README.md) · [Elakadtam](../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../TEMAK/SEMA/peldak/sema.md)
