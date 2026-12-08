# Adatmódosítás

[Vissza a START döntési pontjához](../../../START/03-adat.md) · [Témakereső](../../README.md)

[Kezdőlap](../../../README.md) · [Vissza egy szintet](../../FOGALMAK/SQL/README.md)

- **Több rekord egy utasításban.** Szintaktikai váz: `INSERT ALL INTO <tabla> (<oszlopok>) VALUES (<ertekek>) INTO <tabla> (<oszlopok>) VALUES (<ertekek>) SELECT 1 FROM dual`. Második cél esetén a megfelelő tábla nevét add. Az Oracle a többtáblás beszúrást egy utasításként kezeli. Ellenőrizd a szülő–gyerek kulcsokat és a két célt.
- **Üres szerkezet.** `CREATE TABLE <cel> AS SELECT <oszlopok> FROM <forras> WHERE 1 = 0`. A CTAS nem viszi át automatikusan a PK/FK/UNIQUE/CHECK megszorításokat és indexeket. A szükséges elemeket külön hozd létre.
- **Új sor, ha hiányzik.** Az egyezés kulcson történjen, a forrás kulcsa legyen egyedi. Ismételd meg a futtatást és ellenőrizd, hogy a darabszám változatlan.

A cél és a forrás megnevezése `MERGE INTO <cél> c USING <forrás> f`. A `c` és az `f` helyi rövid név. Az összehasonlításhoz `ON (c.<kulcs> = f.<kulcs>)`, a hiányzó sor ágához `WHEN NOT MATCHED THEN INSERT (<oszlopok>) VALUES (<forrásértékek>)` tartozik.

- **Szétválogatás.** `INSERT FIRST WHEN <feltetel> THEN INTO <cel1> (...) VALUES (...) ELSE INTO <cel2> (...) VALUES (...) SELECT ... FROM <forras>`. `FIRST` az első illeszkedő ágat használja. `ALL` minden illeszkedő ágba beszúr. A SELECT-ben nevezd el az ágakban használt kifejezéseket. NULL és határnap legyen a tesztben.
- **Százalékos frissítés.** Növelésnél `SET <ertek> = <ertek> * (1 + <szazalek>/100)`. `WHERE EXISTS (SELECT 1 FROM <gyerek> g WHERE g.<fk> = a.<pk>)` a kapcsolattal rendelkező sorokat választja. Összeg szerinti frissítéshez előbb képezz egy forrást `GROUP BY <fk> HAVING SUM(...) >= ...` használatával. Ebből lehet illeszkedő ágú `MERGE`-et vagy korrelált `UPDATE`-et készíteni. Teszteld az egyenlő határt és a pár nélküli sort.
- **Törlés.** Ugyanazzal a WHERE-rel előbb SELECT. Ezután `DELETE FROM <tabla> WHERE <feltetel>`. `TRUNCATE` DDL, azonnali tranzakciós következményekkel. Gyakorláskor `SAVEPOINT <pont>`, változtatás, ellenőrzés, majd `ROLLBACK TO <pont>` vagy `COMMIT`.

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Azok értékét emeld, akiknek van kapcsolódó eseményük.”

1. Külön SELECT-ben listázd ki az érintett szülőkulcsokat és a tervezett új értékeket.
2. Számold ki egy soron kézzel: 120 tíz százalékkal növelve 132. Kétszeri növelés már más eredményt ad.
3. Próbálj két kapcsolódó eseményt egyetlen szülőhöz. A feltétel ettől teljesül, de a százalékot egy módosításkor egyszer alkalmazd.

**Hasonló művelet korábbi lapon:** [ZH1-POT / 4. Kapcsolattól függő áremelés](../../../GYAKORLAS/ZH/zh1-pot/05-4-kapcsolattol-fuggo-aremeles.md) · [ZH1-POTPOT / 5. Összesített teljesítmény alapján frissítés](../../../GYAKORLAS/ZH/zh1-potpot/06-5-osszesitett-teljesitmeny-alapjan-frissites.md).

---

[← Lekérdezés](../../LEKERDEZES/fogalmak/02-lekerdezes.md) · [Következő → Nézetek és sémaobjektumok](../../TABLA/fogalmak/04-nezetek-es-semaobjektumok.md) · [Elakadtam](../../HIBAKERESO/README.md) · [Gyakorlópélda](../../../GYAKORLAS/kozos-pelda.md)
