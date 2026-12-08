FUNCTION z_ai_ck_run.
*"----------------------------------------------------------------
*" Function group ZAI_CK, remote-enabled. ECC AI demo, ABA/800.
*" IMPORTING ACTION, RUN_NAME, RUN_DATE, PLANT, COSTING_VARIANT,
*"           DESCRIPTION, MATNR_FROM, MATNR_TO
*" EXPORTING JOB_COUNT, JOB_STATUS
*" TABLES    RETURN STRUCTURE BAPIRET2
*" One costing run step per call, the same programs CK40N starts:
*" CREATE  header (CK40N buffer functions)
*" SELECT  SAPRCK60, EXPLODE SAPRCK62, COST SAPRCK10 (background)
*"----------------------------------------------------------------
  DATA: ls TYPE kala, jn TYPE tbtcjob-jobname,
        lv_st TYPE tbtco-status, ls_ret TYPE bapiret2,
        lv_bukrs TYPE t001k-bukrs.
  RANGES: rm FOR mara-matnr, rw FOR marc-werks.
  DEFINE msg.
    CLEAR ls_ret.
    ls_ret-type = &1. ls_ret-id = 'ZAI'. ls_ret-number = '000'.
    ls_ret-message = &2. APPEND ls_ret TO return.
  END-OF-DEFINITION.
  IF sy-sysid <> 'ABA' OR sy-mandt <> '800' OR plant <> '1000'
     OR run_name(3) <> 'ZAI'.
    msg 'E' 'Demo scope: ABA/800, plant 1000, run name ZAI*'.
    RETURN.
  ENDIF.
  SELECT SINGLE * FROM kala INTO ls
    WHERE kalaid = run_name AND kaladat = run_date.
  IF action = 'CREATE'.
    IF sy-subrc = 0.
      msg 'E' 'Costing run already exists'. RETURN.
    ENDIF.
    SELECT SINGLE klvar FROM tck03 INTO ls-klvaf
      WHERE klvar = costing_variant.
    IF sy-subrc <> 0.
      msg 'E' 'Costing variant not found'. RETURN.
    ENDIF.
    SELECT SINGLE bukrs FROM t001k INTO lv_bukrs
      WHERE bwkey = plant.
    CLEAR ls.
    ls-kalaid = run_name. ls-kaladat = run_date. ls-tvers = '01'.
    ls-cpudt = sy-datum. ls-kadat = run_date.
    ls-bidat = '99991231'. ls-bwdat = run_date.
    ls-aldat = run_date. ls-erfnm = sy-uname. ls-spras = 'E'.
    ls-kalabez = description. ls-kalka = '01'. ls-bzobj = '0'.
    ls-bukrs = lv_bukrs. ls-klvaf = costing_variant.
    ls-kokrs = '1000'.
    ls-paravb1 = 'X'. ls-paravb3 = 'X'. ls-paravb4 = 'X'.
    ls-paravb5 = 'X'. ls-paravb6 = 'X'.
    CALL FUNCTION 'CK_COSTINGRUN_INIT'
      EXPORTING i_kalaid = ls-kalaid i_kaladat = ls-kaladat.
    CALL FUNCTION 'CK_COSTINGRUN_SET_VALUES'
      EXPORTING i_kalaid = ls-kalaid i_kaladat = ls-kaladat
                i_kala = ls i_klvar = costing_variant
      EXCEPTIONS OTHERS = 4.
    IF sy-subrc <> 0.
      msg 'E' 'Run header rejected'. RETURN.
    ENDIF.
    CALL FUNCTION 'CK_COSTINGRUN_POSTING'
      EXPORTING i_kalaid = ls-kalaid i_kaladat = ls-kaladat
      EXCEPTIONS OTHERS = 4.
    IF sy-subrc <> 0.
      msg 'E' 'Run header not saved'. RETURN.
    ENDIF.
    COMMIT WORK AND WAIT.
    msg 'S' 'Costing run created'.
    RETURN.
  ENDIF.
  IF sy-subrc <> 0.
    msg 'E' 'Costing run does not exist'. RETURN.
  ENDIF.
  CONCATENATE 'ZAI_CK_' action INTO jn.
  CALL FUNCTION 'JOB_OPEN'
    EXPORTING jobname = jn
    IMPORTING jobcount = job_count
    EXCEPTIONS OTHERS = 4.
  IF sy-subrc <> 0.
    msg 'E' 'Background job could not be opened'. RETURN.
  ENDIF.
  CASE action.
    WHEN 'SELECT'.
      rm-sign = 'I'. rm-option = 'BT'. rm-low = matnr_from.
      rm-high = matnr_to.
      IF matnr_to IS INITIAL. rm-option = 'EQ'. ENDIF.
      APPEND rm.
      rw-sign = 'I'. rw-option = 'EQ'. rw-low = plant. APPEND rw.
      SUBMIT saprck60 WITH kalaid = run_name
        WITH kaladat = run_date WITH ck_matnr IN rm
        WITH ck_werks IN rw WITH backgr = 'X'
        VIA JOB jn NUMBER job_count AND RETURN.
    WHEN 'EXPLODE'.
      SUBMIT saprck62 WITH kalaid = run_name
        WITH kaladat = run_date WITH backgr = 'X'
        VIA JOB jn NUMBER job_count AND RETURN.
    WHEN 'COST'.
      SUBMIT saprck10 WITH kalaid = run_name
        WITH kaladat = run_date WITH backgr = 'X'
        VIA JOB jn NUMBER job_count AND RETURN.
    WHEN OTHERS.
      msg 'E' 'Unknown action'. RETURN.
  ENDCASE.
  CALL FUNCTION 'JOB_CLOSE'
    EXPORTING jobname = jn jobcount = job_count
              strtimmed = 'X'
    EXCEPTIONS OTHERS = 4.
  IF sy-subrc <> 0.
    msg 'E' 'Background job could not be started'. RETURN.
  ENDIF.
  DO 40 TIMES.
    WAIT UP TO 2 SECONDS.
    SELECT SINGLE status FROM tbtco INTO lv_st
      WHERE jobname = jn AND jobcount = job_count.
    IF lv_st = 'F' OR lv_st = 'A'. EXIT. ENDIF.
  ENDDO.
  job_status = lv_st.
  IF lv_st = 'F'.
    msg 'S' 'Step finished'.
  ELSE.
    msg 'E' 'Step did not finish, see job log'.
  ENDIF.
ENDFUNCTION.
