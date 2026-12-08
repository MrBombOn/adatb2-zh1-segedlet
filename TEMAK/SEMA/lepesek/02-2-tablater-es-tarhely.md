# 2. Táblatér és tárhely

[Vissza a START döntési pontjához](../../../START/01-sema.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

**Utasításrészlet.** A környező SQL- vagy PL/SQL-utasításba illeszd. [Teljes példa és futtatási sorrend](../peldak/sema.md)

```sql
DEFAULT TABLESPACE <tablater>
QUOTA <meret> ON <tablater>
```

A CREATE USER végéhez kapcsolható részek. A táblatér már létező tároló neve. A méret például 10M. Ha a laborgép táblatere USERS, a név helyére USERS kerül. Táblatérhibánál ellenőrizd a környezetben megadott nevet.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Legyen helye adatokat tárolni.”

1. Olvasd ki az előírt táblatérnevet. A méretet a kvótából olvasd ki, ne a táblatér nevéből.
2. A `QUOTA 5M ON ...` részletben 5M a felhasználó tárhelykorlátja ezen a táblatéren.
3. Kis gyakorlótáblán az első beszúrást is próbáld ki. Késleltetett szegmenslétrehozásnál a tárhelyprobléma ekkor válhat láthatóvá.

---

[← 1. Felhasználó létrehozása](01-1-felhasznalo-letrehozasa.md) · [Következő → 3. Belépési és objektumjog](03-3-belepesi-es-objektumjog.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../peldak/sema.md)
