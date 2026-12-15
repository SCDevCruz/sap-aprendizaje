" PARTE 1: DEFINICIÓN = qué tiene la clase (el índice)
CLASS zcl_ej01 DEFINITION      " nombre de la clase = nombre del archivo
  PUBLIC                       " otros programas la pueden usar
  FINAL                        " nadie puede heredar de ella
  CREATE PUBLIC.               " cualquiera puede crear objetos de ella

  PUBLIC SECTION.              " lo que se ve desde afuera
    INTERFACES if_oo_adt_classrun.   " "esta clase se puede ejecutar con F9 en Eclipse"
ENDCLASS.

" PARTE 2: IMPLEMENTACIÓN = el código de verdad
CLASS zcl_ej01 IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.    " el método que corre al ejecutar
    DATA lv_Subtotal TYPE p Decimals 2 VALUE '1000000'.
    DATA lv_Valor_pagar TYPE p DECIMALS 2 VALUE '0'.
    DATA lv_IVA TYPE p DECIMALS 2 VALUE '0'.

    lv_IVA = lv_Subtotal * '0.19'.
    lv_Valor_pagar = lv_Subtotal + lv_IVA.

    out->write( |El total es { lv_Valor_pagar }| ).
    out->write( |El IVA es { lv_IVA }| ).

  ENDMETHOD.
ENDCLASS.
