CLASS lhc_zi_miro_gsttaxdata DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_miro_gsttaxdata RESULT result.

ENDCLASS.

CLASS lhc_zi_miro_gsttaxdata IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

ENDCLASS.
