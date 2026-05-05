*   Obtenemos el cargo/rol
    SELECT SINGLE idnumber FROM but0id
      INTO @DATA(lv_id)
      WHERE partner EQ @zsfi_sol_anticipo-bp.
    IF sy-subrc IS INITIAL.
      SELECT SINGLE plans FROM pa0001
         INTO @DATA(lv_pernr)
         WHERE pernr EQ @lv_id
           AND begda <= @sy-datum
           AND endda >= @sy-datum.  
      IF sy-subrc IS NOT INITIAL.
          SELECT plans FROM pa0001
            INTO @lv_pernr
            WHERE pernr EQ @lv_id
            ORDER BY endda DESC
            UP TO 1 ROWS.
          ENDSELECT.
        ENDIF.
      IF lv_pernr IS NOT INITIAL.
        zsfi_sol_anticipo-cod_cargo = lv_pernr.
        SELECT SINGLE stext FROM hrp1000
          INTO @zsfi_sol_anticipo-cargo
          WHERE objid EQ @lv_pernr.
        IF sy-subrc IS INITIAL.ENDIF.

      ENDIF.

    ENDIF.