CLASS lhe_item DEFINITION INHERITING FROM cl_abap_behavior_event_handler.
  PRIVATE SECTION.
    METHODS get_uuid RETURNING VALUE(uuid) TYPE sysuuid_x16.

    METHODS on_item_is_ordered FOR ENTITY EVENT
      created FOR zronlineshopnew~ItemIsOrdered.

    METHODS on_item_is_updated FOR ENTITY EVENT
      updated FOR zronlineshopnew~ItemIsUpdated.

    METHODS on_item_is_deleted FOR ENTITY EVENT
      deleted FOR zronlineshopnew~ItemIsDeleted.
ENDCLASS.

CLASS lhe_item IMPLEMENTATION.

  METHOD get_uuid.
    TRY.
        uuid = cl_system_uuid=>create_uuid_x16_static( ).
      CATCH cx_uuid_error.
    ENDTRY.
  ENDMETHOD.

  METHOD on_item_is_ordered.
    cl_abap_tx=>save( ).

    LOOP AT created REFERENCE INTO DATA(lr_created).
      DATA ls_item_is_ordered TYPE zitemordered.
      ls_item_is_ordered-uuid       = get_uuid( ).
      ls_item_is_ordered-order_uuid = lr_created->OrderUuid.
      ls_item_is_ordered-itemname   = lr_created->ItemName.
      ls_item_is_ordered-created_at = lr_created->created_at.

      INSERT zitemordered FROM @ls_item_is_ordered.
    ENDLOOP.
  ENDMETHOD.

  METHOD on_item_is_updated.
    cl_abap_tx=>save( ).

    LOOP AT updated REFERENCE INTO DATA(lr_updated).
      DATA(lv_order_uuid) = lr_updated->OrderUuid.
      DATA(lv_itemname)   = lr_updated->ItemName.
      DATA(lv_changed_at) = lr_updated->created_at.

      UPDATE zitemordered
         SET itemname   = @lv_itemname,
             created_at = @lv_changed_at
       WHERE order_uuid = @lv_order_uuid.
    ENDLOOP.
  ENDMETHOD.

  METHOD on_item_is_deleted.
    cl_abap_tx=>save( ).

    LOOP AT deleted REFERENCE INTO DATA(lr_deleted).
      DATA(lv_order_uuid) = lr_deleted->OrderUuid.
      DELETE FROM zitemordered WHERE order_uuid = @lv_order_uuid.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
