# Nevet kér vagy adatot?

[Vissza a START döntési pontjához](../../../START/README.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

| A minta helye | Ide illik | Miért? |
|---|---|---|
| `FROM <tábla>` | `meres`, `muhely.meres` | Létező objektum, a második alakban a séma is látható. Másik sémához hozzáférés kell. |
| `SELECT <oszlop>` | `nev`, `m.nev` | Az `m` a FROM-ban felvett alias. Oracle-ben táblaalias például `FROM meres m`. |
| `AS <oszlopalias>` | `atlag_ertek`, `"Átlag érték"` | A szóközös címke dupla idézőjelet kap. Ugyanazon lekérdezési szint WHERE részében használd az eredeti kifejezést. |
| `VALUES (<szöveg>)` | `'Kek'`, `'O''Brien'` | Egyes idézőjel határolja a szöveget. A szövegen belüli aposztróf duplázható. |
| `VALUES (<szám>)` | `0`, `-7`, `12.75` | SQL számliterálban a tizedesjel pont. A vessző értékeket választana el egymástól. |
| `VALUES (<hiányzó érték>)` | `NULL` | Az oszlopnak meg kell engednie. A `'NULL'` négybetűs szöveg. |
| `GRANT <jog> TO <név>` | `CREATE SESSION`, `CREATE TYPE` | A jogosultság kulcsszavakból áll, a TO után felhasználó vagy szerep neve következik. |

**Próba fejben.** A `SELECT nev` soronként az oszlop tartalmát adja. A `SELECT 'nev'` minden eredménysorban ugyanazt a három betűt adja. Mindkettő helyes szintaxis lehet, de teljesen más eredménnyel.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Azonosítót vagy szöveget vár ez a hely?”

1. Nézd meg a megelőző kulcsszót. A FROM után létező adatforrást vár az Oracle.
2. A SELECT listájában hasonlíts össze egy oszlopnevet és az ugyanabból a névből alkotott szövegliterált.
3. Két különböző adatú soron próbáld. A literál mindkét sorban ugyanaz, az oszlop a sor saját értékét veszi fel.

---

[← Mi kerülhet a helyőrzőbe?](README.md) · [Következő → Oszloplista, kifejezés, feltétel vagy rendezés?](02-oszloplista-kifejezes-feltetel-vagy-rendezes.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
