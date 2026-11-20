CLASS lhc_ZRONLINESHOPNEW DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR zronlineshopnew RESULT result.

    METHODS setinitialdata FOR DETERMINE ON MODIFY
      IMPORTING keys FOR zronlineshopnew~setinitialdata.
ENDCLASS.

CLASS lhc_ZRONLINESHOPNEW IMPLEMENTATION.

  METHOD get_global_authorizations.
    IF requested_authorizations-%create = if_abap_behv=>mk-on.
      result-%create = if_abap_behv=>auth-allowed.
    ENDIF.

    IF requested_authorizations-%update = if_abap_behv=>mk-on.
      result-%update = if_abap_behv=>auth-allowed.
    ENDIF.

    IF requested_authorizations-%delete = if_abap_behv=>mk-on.
      result-%delete = if_abap_behv=>auth-allowed.
    ENDIF.
  ENDMETHOD.

  METHOD setinitialdata.
    READ ENTITIES OF zr_onlineshop_new IN LOCAL MODE
      ENTITY zronlineshopnew
      FIELDS ( OrderId Creationdate Deliverydate )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_orders).

    DELETE lt_orders WHERE OrderId IS NOT INITIAL.
    IF lt_orders IS INITIAL.
      RETURN.
    ENDIF.

    SELECT MAX( order_id ) FROM zonlineshop_new INTO @DATA(lv_max_id).
    DATA lv_next_id TYPE i VALUE 0.
    IF lv_max_id IS NOT INITIAL AND lv_max_id CO '0123456789 '.
      lv_next_id = CONV i( lv_max_id ).
    ENDIF.

    LOOP AT lt_orders ASSIGNING FIELD-SYMBOL(<ls_order>).
      lv_next_id += 1.
      <ls_order>-OrderId      = |{ lv_next_id WIDTH = 10 ALIGN = RIGHT PAD = '0' }|.
      <ls_order>-Creationdate = cl_abap_context_info=>get_system_date( ).
      <ls_order>-Deliverydate = <ls_order>-Creationdate + 7.
    ENDLOOP.

    MODIFY ENTITIES OF zr_onlineshop_new IN LOCAL MODE
      ENTITY zronlineshopnew
      UPDATE FIELDS ( OrderId Creationdate Deliverydate )
      WITH CORRESPONDING #( lt_orders ).
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZR_ONLINESHOP_NEW DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.
    METHODS save_modified REDEFINITION.
    METHODS cleanup_finalize REDEFINITION.
ENDCLASS.

CLASS lsc_ZR_ONLINESHOP_NEW IMPLEMENTATION.

  METHOD save_modified.
    " 1. Neuanlage (Create)
    IF create-zronlineshopnew IS NOT INITIAL.
      RAISE ENTITY EVENT zr_onlineshop_new~ItemIsOrdered
        FROM VALUE #( FOR zronlineshop IN create-zronlineshopnew (
                        %key              = zronlineshop-%key
                        %param-ItemName   = zronlineshop-Ordereditem
                        %param-created_at = zronlineshop-LocalCreatedAt ) ).
    ENDIF.

    " 2. Änderung (Update)
    IF update-zronlineshopnew IS NOT INITIAL.
      RAISE ENTITY EVENT zr_onlineshop_new~ItemIsUpdated
        FROM VALUE #( FOR zronlineshop_upd IN update-zronlineshopnew (
                        %key              = zronlineshop_upd-%key
                        %param-ItemName   = zronlineshop_upd-Ordereditem
                        %param-created_at = zronlineshop_upd-LocalLastChangedAt ) ).
    ENDIF.

    " 3. Löschen (Delete)
    IF delete-zronlineshopnew IS NOT INITIAL.
      RAISE ENTITY EVENT zr_onlineshop_new~ItemIsDeleted
        FROM VALUE #( FOR zronlineshop_del IN delete-zronlineshopnew (
                        %key-OrderUuid = zronlineshop_del-OrderUuid ) ).
    ENDIF.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
