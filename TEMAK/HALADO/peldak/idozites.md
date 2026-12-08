# 9 · Lejárt tételek állapotváltása és kézi teszt

[Vissza a START döntési pontjához](../../../START/06-osszetett.md) · [Témakereső](../../README.md)

[Példatár](../../../GYAKORLAS/kozos-pelda.md) · Előtte [próbaadat](trigger.md) és [hibacsomag](naplo.md).

A dátum és az állapot együtt dönti el, melyik sor változhat. Az alábbi szabály egész napokkal számol. A mai határidő még érvényes. Ha a követelmény percre pontos lejárat, a TRUNC(SYSDATE) helyett SYSDATE legyen. A kézi próbát az ütemezőtől külön is el tudod végezni.

~~~sql
CREATE OR REPLACE PROCEDURE eg_lejar AS
BEGIN
  UPDATE eg_meres SET allapot = 'LEJART'
  WHERE allapot = 'NYITOTT' AND hatarido < TRUNC(SYSDATE);
EXCEPTION
  WHEN OTHERS THEN
    eg_hibak.ir('eg_lejar','mod=napi',SQLERRM);
    RAISE;
END;
/
BEGIN
  eg_lejar;
END;
/
SELECT id,allapot,verzio FROM eg_meres ORDER BY id;
ROLLBACK;
~~~

A tegnapi nyitott mérés LEJART és 2 lesz. A kész mérés KESZ és 1 marad. A rollback visszaállítja az alapadatot. Saját sémában CREATE JOB jogosultsággal az alábbi jobot egyszer hozd létre. Letiltva jön létre, így az ismétlődő futás külön kapcsolható be.

~~~sql
BEGIN
  DBMS_SCHEDULER.CREATE_JOB(
    job_name => 'EG_NAPI', job_type => 'STORED_PROCEDURE',
    job_action => 'EG_LEJAR', start_date => SYSTIMESTAMP,
    repeat_interval => 'FREQ=DAILY;BYHOUR=6;BYMINUTE=0;BYSECOND=0',
    enabled => FALSE, auto_drop => FALSE);
END;
/
BEGIN
  DBMS_SCHEDULER.RUN_JOB('EG_NAPI',use_current_session => TRUE);
END;
/
SELECT id,allapot FROM eg_meres ORDER BY id;
~~~

Az azonnali, saját munkamenetes hívásnál közvetlenül látható a hiba. A következő blokk az automatikus ismétlést indítja el. A job következő futását az adatbázis naptára mutatja. Gyakorlás végén a DROP_JOB eltávolítja a saját időzítést.

~~~sql
BEGIN
  DBMS_SCHEDULER.ENABLE('EG_NAPI');
END;
/
SELECT job_name,enabled,next_run_date FROM user_scheduler_jobs WHERE job_name='EG_NAPI';
BEGIN
  DBMS_SCHEDULER.DROP_JOB('EG_NAPI',force => TRUE);
END;
/
~~~

---

**Ellenőrzés a továbblépés előtt.** A lejárt nyitott sor állapota megváltozott, a kész soré változatlan.

[← 8 · Két opcionális szűrő dinamikus SQL-ben, saját típuslistával](kereso.md) · [Következő → Gyakorlás az összpótra](../../../GYAKORLAS/README.md) · [Elakadtam](../../HIBAKERESO/README.md)
