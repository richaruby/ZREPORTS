CLASS zcl_gsttax_report_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_GSTTAX_REPORT_DATA IMPLEMENTATION.


  METHOD if_rap_query_provider~select.

    DATA : lv_refdoc TYPE i_accountingdocumentjournal-referencedocument .
    DATA: lt_response TYPE TABLE OF zgsttax_getdata,
          ls_response TYPE zgsttax_getdata.
    DATA(lv_top)           = io_request->get_paging( )->get_page_size( ).
    DATA(lv_skip)          = io_request->get_paging( )->get_offset( ).
    DATA(lt_clause)        = io_request->get_filter( )->get_as_sql_string( ).
    DATA(lt_fields)        = io_request->get_requested_elements( ).
    DATA(lt_sort)          = io_request->get_sort_elements( ).

    IF lv_top < 0.
      lv_top = 1.
    ENDIF.

    TRY.
        DATA(lt_filter_cond) = io_request->get_filter( )->get_as_ranges( ).
      CATCH cx_rap_query_filter_no_range INTO DATA(lx_no_sel_option).
    ENDTRY.

    DATA(lr_fkdat)   =  VALUE #( lt_filter_cond[ name   = 'POSTINGDATA' ]-range OPTIONAL ).
    DATA(lr_bukrs)   =  VALUE #( lt_filter_cond[ name   = 'COMPANYCODE' ]-range OPTIONAL ).
    DATA(lr_edate)   =  VALUE #( lt_filter_cond[ name   = 'JOURNAL_ENTRYDATE' ]-range OPTIONAL ).
    DATA(lr_type)   =  VALUE #( lt_filter_cond[ name   = 'JOURNAL_ENTRYTYPE' ]-range OPTIONAL ).
    DATA(lr_bupla)   =  VALUE #( lt_filter_cond[ name   = 'BUSINESS_PLACE' ]-range OPTIONAL ).


    SELECT FROM i_journalentry FIELDS companycode,
        accountingdocument,
        fiscalyear,
        branch,
        accountingdocumentheadertext,
        accountingdocumentcreationdate,
        accountingdocumenttype,
        postingdate,
        alternativereferencedocument
    WHERE companycode IN @lr_bukrs
    AND branch IN @lr_bupla
    AND postingdate IN @lr_fkdat
    AND accountingdocumenttype IN @lr_type
    AND accountingdocumentcreationdate IN @lr_edate
    INTO TABLE @DATA(lt_head).


    IF lt_head IS NOT INITIAL.

      TYPES: ty_it_item_sorted TYPE SORTED TABLE OF i_journalentryitem
        WITH UNIQUE KEY sourceledger accountingdocument companycode fiscalyear ledger accountingdocumentitem ledgergllineitem.

      DATA lt_item TYPE ty_it_item_sorted.

      SELECT  FROM i_journalentryitem FIELDS
      companycode,
      accountingdocument,
      fiscalyear,
      transactiontypedetermination,
      sourceledger,
      ledger,
      product,
      supplier,
      financialaccounttype,
      amountincompanycodecurrency
      FOR ALL ENTRIES IN @lt_head
      WHERE accountingdocument = @lt_head-accountingdocument
      AND companycode = @lt_head-companycode
      AND fiscalyear = @lt_head-fiscalyear
      AND ledger = '0L'
      INTO TABLE @DATA(lt_item5).

      lt_item = CORRESPONDING #( lt_item5 ).

      LOOP AT lt_head ASSIGNING FIELD-SYMBOL(<fs_head>).

        ls_response-companycode = <fs_head>-companycode.
        ls_response-accountingdocument = <fs_head>-accountingdocument.
        ls_response-business_place = <fs_head>-branch.
*         ls_response-Business_Placename =
        ls_response-docheadertext = <fs_head>-accountingdocumentheadertext.
        ls_response-journal_entrydate = <fs_head>-accountingdocumentcreationdate.
        ls_response-journal_entrytype = <fs_head>-accountingdocumenttype.
        ls_response-postingdate = <fs_head>-postingdate.
        ls_response-reference = <fs_head>-alternativereferencedocument.


        DATA(lt_filtered_items) = FILTER #( lt_item
          WHERE accountingdocument = <fs_head>-accountingdocument
            AND sourceledger = '0L'
            AND companycode = <fs_head>-companycode
            AND fiscalyear = <fs_head>-fiscalyear
            AND ledger = '0L' ).

        LOOP AT lt_filtered_items INTO DATA(ls_item).

          IF ls_item-product IS NOT INITIAL AND ls_item-transactiontypedetermination = 'WRX'.
            ls_response-product = ls_item-product.

            SELECT SINGLE taxclassification1
              FROM i_producttaxclassification
              WHERE product = @ls_item-product AND country = 'IN'
              INTO @DATA(lv_hsn)              .

            IF sy-subrc = 0.
              ls_response-hsn = lv_hsn.
            ENDIF.
          ENDIF.

          IF ls_item-supplier IS NOT INITIAL.
            ls_response-supplier = ls_item-supplier.
            SELECT SINGLE taxnumber1
              FROM i_supplier
              WHERE supplier = @ls_item-supplier
              INTO @DATA(lv_gst).

            IF sy-subrc = 0.
              ls_response-gst_no = lv_gst.
            ENDIF.
          ENDIF.

        ENDLOOP.

        " Now accumulate totals using REDUCE
        DATA(ls_totals) = REDUCE zgsttax_getdata(
          INIT acc = VALUE zgsttax_getdata( )
          FOR ls_item1 IN lt_filtered_items
          NEXT acc = VALUE #( BASE acc
            vendoramount           = acc-vendoramount +
              COND #( WHEN ls_item1-transactiontypedetermination = 'KBS' AND ls_item1-financialaccounttype = 'K'
                      THEN ls_item1-amountincompanycodecurrency ELSE 0 )
            roundoffamt            = acc-roundoffamt +
              COND #( WHEN ls_item1-transactiontypedetermination = 'KBS' AND ls_item1-financialaccounttype = 'S'
                      THEN ls_item1-amountincompanycodecurrency ELSE 0 )
            inventory_purchaseamt  = acc-inventory_purchaseamt +
              COND #( WHEN ls_item1-transactiontypedetermination = 'WRX' AND ls_item1-financialaccounttype = 'S'
                      THEN ls_item1-amountincompanycodecurrency ELSE 0 )
            freightamt             = acc-freightamt +
              COND #( WHEN ls_item1-transactiontypedetermination = 'FR1' AND ls_item1-financialaccounttype = 'S'
                      THEN ls_item1-amountincompanycodecurrency ELSE 0 )
            cgsttaxamt             = acc-cgsttaxamt +
              COND #( WHEN ls_item1-transactiontypedetermination = 'JIC' AND ls_item1-financialaccounttype = 'S'
                      THEN ls_item1-amountincompanycodecurrency ELSE 0 )
            sgsttaxamt             = acc-sgsttaxamt +
              COND #( WHEN ls_item1-transactiontypedetermination = 'JIS' AND ls_item1-financialaccounttype = 'S'
                      THEN ls_item1-amountincompanycodecurrency ELSE 0 )
            igsttaxamt             = acc-igsttaxamt +
              COND #( WHEN ls_item1-transactiontypedetermination = 'JII' AND ls_item1-financialaccounttype = 'S'
                      THEN ls_item1-amountincompanycodecurrency ELSE 0 )
          )
        ).

        " Merge the totals into response
        ls_response-vendoramount          = ls_totals-vendoramount.
        ls_response-roundoffamt           = ls_totals-roundoffamt.
        ls_response-inventory_purchaseamt = ls_totals-inventory_purchaseamt.
        ls_response-freightamt            = ls_totals-freightamt.
        ls_response-cgsttaxamt            = ls_totals-cgsttaxamt.
        ls_response-sgsttaxamt            = ls_totals-sgsttaxamt.
        ls_response-igsttaxamt            = ls_totals-igsttaxamt.

        IF ls_response-igsttaxamt IS NOT INITIAL.
          ls_response-igsttaxbase = ls_response-inventory_purchaseamt.
        ELSE.
          ls_response-cgsttaxbase = ls_response-inventory_purchaseamt.
          ls_response-sgsttaxbase = ls_response-inventory_purchaseamt.
        ENDIF.

        APPEND ls_response TO lt_response.

        CLEAR : ls_response.

      ENDLOOP.

    ENDIF.

    io_response->set_total_number_of_records( lines( lt_head ) ).
    io_response->set_data( lt_response ).

  ENDMETHOD.
ENDCLASS.
