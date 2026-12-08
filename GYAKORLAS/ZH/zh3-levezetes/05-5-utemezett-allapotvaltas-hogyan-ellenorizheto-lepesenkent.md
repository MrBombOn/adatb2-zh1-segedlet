# 5. Ütemezett állapotváltás · hogyan ellenőrizhető lépésenként?

[Kezdőlap](../../../README.md) · [Vissza egy szintet](README.md)

1. **Jogosultság a módosításra.** Egy szülő állapotát és egy kapcsolt esemény időpontját egyszerre kell vizsgálnod. Egyetlen megfelelő esemény már elég. Az EXISTS szűréshez a gyereket az aktuális szülő kulcsára kapcsold.
2. **Próba SELECT-tel.** Legyen S1 megfelelő állapottal és két lejárt eseménnyel, S2 megfelelő állapottal és csak jövőbeli eseménnyel, S3 más állapottal és egy lejárt eseménnyel. A módosítandó kulcsok listáján csak S1 jelenjen meg.
3. **Módosítás önállóan.** A próbaadatokon ellenőrizd az érintett sorok számát, a célállapotot és a második futás hatását. Előre döntsd el, hogy a lejárat egy időpillanatot vagy egy teljes naptári nap végét jelenti.
4. **Job kialakítása.** Válaszd ki a futtatandó egységet. STORED_PROCEDURE esetén a job_action az eljárás neve. PLSQL_BLOCK esetén a job_action PL/SQL utasításblokk szövege. A kézi és az ütemezett futásnak ugyanazt az üzleti műveletet kell elérnie. Hiányzó ütemezési részletet ne állíts be oktatói követelményként.
5. **Kézi próba és háttérfutás.** Kézi indítás után ellenőrizd a konkrét sorokat. Háttérfutásnál nézd meg a USER_SCHEDULER_JOB_RUN_DETAILS hibáit és státuszát. A tesztablak DBMS_OUTPUT kimenete a saját munkamenethez kötődik.

**Leggyakoribb téves siker.** A rutin kiír egy hibaüzenetet, majd normálisan befejeződik. A Scheduler sikeres befejezést láthat. Ha hibás státuszt is vársz, az üzenet mellett tovább kell adni a kivételt. [Ütemező részletes lépések](../../../TEMAK/HALADO/attekintes.md#ütemezés)

## Kapcsolódó feladatmondat és gyakorlási lépések

**Gyakorlóváltozat:** „Fusson ütemezve, és próbálható legyen kézzel.”

1. Előbb a művelet SELECT alapú előnézetét készítsd el, hogy ismerd a módosítható kulcsokat.
2. Teszteld külön a tárolt rutint és a job kézi indítását. Írd fel, melyik séma a job tulajdonosa és milyen jogosultságot igényel.
3. Nézd meg az adatváltozást és a Scheduler futási állapotát is. Lenyelt kivételnél a job sikeresnek tűnhet, miközben az adat változatlan.

**Hasonló művelet korábbi lapon:** [PROBA3 / 5. Ütemezett állapotváltás és kézi próba](../proba3/05-5-utemezett-allapotvaltas-es-kezi-proba.md).

---

[← 4. Dinamikus SQL · két bemenet és több kimeneti oszlop](04-4-dinamikus-sql-ket-bemenet-es-tobb-kimeneti-oszlop.md) · [Következő → Gyakorlás az összpótra](../../README.md) · [Következő → Gyakorlás az összpótra](../../README.md) · [Elakadtam](../../../TEMAK/HIBAKERESO/README.md) · [Gyakorlópélda](../../../TEMAK/HALADO/peldak/idozites.md)
