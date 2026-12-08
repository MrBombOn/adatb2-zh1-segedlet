# Dátumot, típust vagy formátumot vár?

[Kezdőlap](../../README.md) · [Vissza egy szintet](README.md)

| Feladat | Elfogadható alak | Mit vizsgálj? |
|---|---|---|
| Rögzített nap | `DATE '2026-03-05'` | Év-hónap-nap, éjféli időpont. |
| Szöveg olvasása ismert formátumból | `TO_DATE('05.03.2026','DD.MM.YYYY')` | A második érték írja le az elsőt. |
| Mai nap idő nélkül | `TRUNC(SYSDATE)` | A DATE tárol időt is. Másnap éjfélig a felső határ legyen kizáró. |
| Eltolás napokkal vagy hónapokkal | `nap + 7`, `ADD_MONTHS(nap, -2)` | A második példában a negatív egész hónapokkal lép vissza. |
| Változó hosszú szöveg | `VARCHAR2(80 CHAR)` | A 80 karakterkapacitás. A CHAR kulcsszó itt hosszegység. |
| Szám pontossággal | `NUMBER(5,2)` | Összesen öt számjegy, ebből kettő tizedes. 999.99 elfér, 1000.00 nem. |
| Táblatérkvóta | `QUOTA 20M ON users` | A 20M méret, a users létező táblatér neve. A helyi beállítást ellenőrizd. |
