# 4. Lekérdezés, nézet és üres találat

[START · összes állomás](README.md) · [Keresés művelet szerint](../TEMAK/README.md)

Mondd ki, mit jelent egy eredménysor. Ez választja el az összegző GROUP BY-t, a részletsorokat megőrző ablakfüggvényt és a hiányzó kapcsolat keresését.

| Ha ezt kérik | Nyisd meg | Így döntsd el |
|---|---|---|
| „Mindenki, akkor is, ha nincs…” | [3 · Üres szülősor, részletek, csoportösszeg és sorszám](../TEMAK/LEKERDEZES/peldak/nezet.md) | LEFT JOIN a megőrzendő oldalról. Az üres gyermek oszlopán COUNT adhat nullát, COUNT(*) viszont megszámolja a szülő sort. |
| „Csak azok, akiknek egy sincs” | [Csak azok, akikhez egyetlen megfelelő esemény sem tartozik](../TEMAK/LEKERDEZES/valtozatok/nincs-kapcsolat.md) | Hiányvizsgálatot alkalmazz. Az összes megőrzendő sor megjelenítése itt túl sok eredményt adna. |
| „Csoportonként egy sor”, „felsorolva” | [2. Csoport és lista](../TEMAK/LEKERDEZES/lepesek/02-2-csoport-es-lista.md) | Csoportkulcs → összesítés vagy LISTAGG → csoportfeltétel. Gondold végig az üres és az ismétlődő értékeket. |
| „Minden sor mellett”, „sorszám” | [3 · Üres szülősor, részletek, csoportösszeg és sorszám](../TEMAK/LEKERDEZES/peldak/nezet.md) | PARTITION BY adja meg a számítás körét, ORDER BY a sorrendet. A nézetbe a már ellenőrzött SELECT kerüljön. |
| „Legjobb”, holtverseny vagy több kapcsolati ág | [LEKERDEZES · további változatok](../TEMAK/LEKERDEZES/valtozatok/README.md) | Egy nyerteshez döntetlenbontás kellhet. Minden első helyezetthez rangot használj. Két független gyermeklistát külön összesíts. |

**Akkor vagy kész ezzel az ággal, ha:** A darabszámot, a nulla találatot és a döntetlent is ellenőrizted.

[← Vissza](03-adat.md) · [Tovább → Eljárás, objektum, kurzor vagy csomag](05-program.md)
