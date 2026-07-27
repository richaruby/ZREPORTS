CLASS lsc_zc_gst_doc_cond DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.

    METHODS adjust_numbers REDEFINITION.

ENDCLASS.

CLASS lsc_zc_gst_doc_cond IMPLEMENTATION.

  METHOD adjust_numbers.

    DATA : ld_max_srno TYPE zgst_doc_cond-srno.

    CLEAR : ld_max_srno.

    SELECT FROM zgst_doc_cond
      FIELDS MAX( srno )
      INTO @ld_max_srno.

    LOOP AT mapped-zc_gst_doc_cond ASSIGNING FIELD-SYMBOL(<fs_gstdoc>).
      ld_max_srno += 1.
      <fs_gstdoc>-srno = ld_max_srno.
    ENDLOOP.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_zc_gst_doc_cond DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zc_gst_doc_cond RESULT result.

ENDCLASS.

CLASS lhc_zc_gst_doc_cond IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

ENDCLASS.
