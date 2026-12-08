# Függőségek, napló és jogosultság több egységnél

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)



Egy tárolt rutin táblára, típusra és másik csomagra is épülhet. Fordításnál előbb az alapobjektumokat ellenőrizd, aztán a rájuk hivatkozó egységet. A USER_ERRORS első hibája gyakran közvetlenebb nyom, mint a híváskor látott invalid object üzenet.

Történeti sor írásakor különítsd el az adatváltozást és a hibanaplót. Normál tranzakcióban a történeti sor is visszagördülhet az adatváltozással. Autonóm napló esetén a külön commitolt bejegyzés megmaradhat. Próba közben jegyezd fel a várt üzleti sor és a várt naplósor állapotát siker, illetve rollback után. Az autonóm rutin ne kérje ugyanazt a zárat, amelyet az őt meghívó tranzakció tart.
