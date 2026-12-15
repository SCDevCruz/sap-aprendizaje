CLASS zcl_practica DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_practica IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA lv_cantidad TYPE i VALUE 7.

    IF lv_cantidad < 10.
      out->write( 'Stock bajo: generar pedido' ).
    ELSE.
      out->write( 'Stock suficiente' ).
    ENDIF.
  ENDMETHOD.
ENDCLASS.
