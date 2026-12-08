# 6. Nulla darab, szövegszűrés és felső küszöb

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

**Hogyan indulj el?** Először kapcsold a gyerekeket a szülőhöz. A címben keresett karaktert a szülőn szűrd. A darabszámra vonatkozó szűréshez már a csoport eredményét használd.

**Szintaktikai kapaszkodó**

```sql
LEFT JOIN <gyerek> g ON g.<fk> = s.<pk>
```

Az s a FROM-ban felvett szülő. Ha nincs gyerek, a szülő megmarad, g oszlopai NULL-ok. Egy szülő három gyerekkel három kapcsolt sort ad.

**Önellenőrzés.** Tesztelj megfelelő című szülőt nulla, kettő és három kapcsolattal. A szigorú felső korlát egyenlőség esetén kizár.

[Részletesen: Kapcsolás](../../LEKERDEZES/README.md#lepes-1) · [Értelmezési példa: „Legalább”, „kevesebb mint”, „csak azok a csoportok”](../../LEKERDEZES/PELDAK.md#pelda-3)
