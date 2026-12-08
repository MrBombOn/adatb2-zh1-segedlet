# Csak az utolsó lépés visszavonása

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza a változatokhoz](README.md)

**Előfordulás.** Kiegészítő gyakorlás. Ezt a pontos feladatváltozatot a hét különböző korábbi lapon nem azonosítottuk.

## Miről ismered fel?

Két módosítás egy tranzakcióban fut. Az elsőt meg akarod tartani, a másodikat vissza szeretnéd vonni.

## Melyik szintaxist keresd?

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../../../GYAKORLAS/kozos-pelda.md)

```sql
ROLLBACK TO <mentesi_pont>
```

Tedd a SAVEPOINT-ot az első módosítás után. A második után állj vissza erre a pontra. A megmaradt első módosítást még külön commitolhatja vagy visszagörgetheti a tranzakció tulajdonosa. A DDL implicit commitja megszüntetheti a mentési pontot.

## Milyen eredményt vársz?

Kezdetben 5 és 8. Módosítások után 6 és 10. Mentési pontra visszaállva 6 és 8 a várt állapot a saját kapcsolatban.

[Alapfogalmak és helyőrzők](../README.md)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Meddig kell visszavonni a változásokat?”

1. Módosíts két külön kulcsot, az első után jelölj ki mentési pontot.
2. A második módosítás után ellenőrizd mindkét új értéket, majd térj vissza a pontra.
3. Az első módosítás a saját kapcsolatban megmarad. Egy köztes COMMIT megszüntetné a mentési pontot.

---

[← Teljes hónap, időponttal tárolt dátumok](honapvege.md) · [Következő → TIPUS · további változatok](../../TIPUS/valtozatok/README.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
