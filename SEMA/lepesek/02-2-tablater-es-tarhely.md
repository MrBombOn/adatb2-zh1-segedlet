# 2. Táblatér és tárhely

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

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
