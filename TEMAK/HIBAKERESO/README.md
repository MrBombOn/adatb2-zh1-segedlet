# Elakadtam · a hibaüzenettől a következő próbáig

[Vissza a START döntési pontjához](../../START/README.md) · [Témakereső](../README.md)

**Az első ORA- vagy PLS-kódot keresd a kimenetben.** Jegyezd fel, melyik parancs futott és melyik kapcsolatból. Hosszabb fájlban egy hibás tábla vagy típus az összes későbbi egységet elronthatja. A javítás után először csak az érintett utasítást ismételd meg.

| Mit látsz? | Mit vizsgálj meg először? | Hogyan folytasd? |
|---|---|---|
| ORA-01920, a felhasználónév foglalt | ALL_USERS, adminnak DBA_ROLES. Valóban új séma kell? | [Meglévő fiók, új fiók, tiszta újraépítés](../SEMA/peldak/sema.md) |
| ORA-00955, a név már foglalt | USER_OBJECTS. Tábla, nézet, szekvencia vagy más objektum viseli? | Táblánál egyeztesd az oszlopokat. Tárolt eljárást CREATE OR REPLACE-szel fordíthatsz újra. |
| ORA-01017 / ORA-01045 | Jó adatbázis, felhasználónév, jelszó? Van CREATE SESSION? | [Belépési ellenőrzés](../SEMA/peldak/sema.md). A hibás jelszó és a hiányzó belépési jog külön eset. |
| ORA-01031 / ORA-01950 | Túl kevés jog / túl kevés kvóta az adott táblatéren | A megfelelő jogot vagy kvótát admin adja. Tárolt programnál más séma objektumához közvetlen objektumjog is kellhet. |
| ORA-00907 / ORA-00936 | Zárójel, vessző, hiányzó kifejezés | Hasonlítsd a teljes [CREATE TABLE példához](../TABLA/peldak/kulcs.md). A zárójel előtti utolsó oszlop után ne legyen vessző. |
| ORA-00911 / ORA-00933 | Kliens által továbbított lezárójel, rossz záradéksorrend vagy más SQL-nyelvjárás | Command Window-ban szkriptet futtass. Dinamikus SELECT szövegéből hagyd ki a végső pontosvesszőt. |
| PLS-00103, az Oracle váratlan szót talál | Nézd meg az előző sort is. Lezártad az értékadást, az IF-et vagy a ciklust? | PL/SQL-ben END IF; és END LOOP; kell, a főblokk végén END; utána szkriptben külön soron perjel. |
| ORA-00904 / ORA-00942 | Hibás oszlopnév vagy alias / hiányzó tábla, nézet vagy hozzáférés | Olvasd ki a tulajdonost és az oszlopokat. Szövegértéket egyszeres idézőjelbe írj. |
| ORA-00979 / ORA-00937 | A SELECT-ben összekeveredett a részletsor és az összesítés | Ha egy sor kell csoportonként, GROUP BY. Ha minden részletsor mellé kell összeg, [SUM OVER](../LEKERDEZES/peldak/nezet.md). |
| ORA-00001 / ORA-01400 / ORA-02290 | Ismételt kulcs / kötelező oszlop NULL / sérült CHECK | Nézd meg a megnevezett szabályt, a megadott oszloplistát és az értékeket. [Kulcs és szabály](../TABLA/peldak/kulcs.md) |
| ORA-02270 / ORA-02291 / ORA-02292 | Nincs megfelelő célkulcs / hiányzik a szülősor / gyermek hivatkozik a törlendő szülőre | Egyeztesd az FK oszlopsorrendjét. Töltsd előbb a szülőt. A szülőtörlés következményét a kapcsolat definíciója határozza meg. |
| ORA-01438 / ORA-12899 / ORA-01722 | Túl nagy szám / túl hosszú szöveg / számmá nem alakítható érték | [Adattípusok és elfogadható értékek](../TABLA/peldak/adattipus.md). Ellenőrizd az INSERT oszlopsorrendjét is. |
| ORA-01861 | A szöveges dátum nem illik a formátummaszkhoz | Naphoz DATE '2026-03-07', időhöz TO_DATE a tényleges maszkoddal. |
| ORA-01403 / ORA-01422 | A SELECT INTO nulla vagy több sort kapott | Kulccsal szűrj, ha pontosan egy sor kell. Többhöz kurzor, várhatóan nullához NO_DATA_FOUND ág. |
| ORA-01008 / ORA-01006 | Hiányzik egy bind vagy felesleges bindot adtál át | Írd ki külön a felépült SQL-t és számold meg az értékhelyeket. [Négy USING változat](../HALADO/peldak/kereso.md) |
| ORA-00054 | NOWAIT mellett másik tranzakció tartja a zárat | Gyakorláskor az első ablakban zárd le a saját tranzakciódat, majd próbáld újra a másodikban. [Zárpróba](../HALADO/peldak/modositas.md) |
| INVALID, PLS-00905 vagy ORA-04063 | Maga az objektum vagy egy függősége hibás | Fordítsd először a típust, csomagspecifikációt, majd a rájuk épülő egységeket. A lenti lekérdezés mutatja a konkrét sort. |

~~~sql
SELECT USER, SYS_CONTEXT('USERENV','CURRENT_SCHEMA') AS sema FROM dual;
SELECT object_name, object_type, status FROM user_objects ORDER BY object_name;
SELECT name, type, line, position, text FROM user_errors ORDER BY name,type,sequence;
SELECT table_name, column_id, column_name, data_type FROM user_tab_columns
WHERE table_name = 'EG_MERES' ORDER BY column_id;
~~~

**Nem jött hiba, mégis rossz az eredmény?** Nulla sornál előbb csak a FROM és JOIN részt futtasd, utána egyenként tedd vissza a szűrőket. Túl sok sornál ellenőrizd a kapcsoló kulcsot. Üres konzolnál Command Window-ban külön sorban add ki a `SET SERVEROUTPUT ON` parancsot. Látszólag megállt PL/SQL-blokknál ellenőrizd, elküldted-e a külön soros perjellel.

---

[← Adatbázisok 2 · Oracle 11g](../../README.md) · [Következő → Oracle 11g példatár · csillagászati megfigyelések](../../GYAKORLAS/kozos-pelda.md)
