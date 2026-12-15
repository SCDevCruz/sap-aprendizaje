" PARTE 1: DEFINICIÓN = qué tiene la clase (el índice)
CLASS zcl_ej02 DEFINITION      " nombre de la clase = nombre del archivo
  PUBLIC                       " otros programas la pueden usar
  FINAL                        " nadie puede heredar de ella
  CREATE PUBLIC.               " cualquiera puede crear objetos de ella

  PUBLIC SECTION.              " lo que se ve desde afuera
    INTERFACES if_oo_adt_classrun.   " "esta clase se puede ejecutar con F9 en Eclipse"
ENDCLASS.

" PARTE 2: IMPLEMENTACIÓN = el código de verdad
CLASS zcl_ej02 IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.    " el método que corre al ejecutar
   DATA lv_Subtotal TYPE p Decimals 2 VALUE '2000000'. "← AQUÍ VA TU CÓDIGO
   DATA lv_IVA TYPE P DECIMALS 2 VALUE '0'.
   DATA lv_Retenciones TYPE p DECIMALS 2 VALUE '0'.
   DATA lv_Valor_pagar TYPE p DECIMALS 2 VALUE '0'.
   DATA lv_Total TYPE p DECIMALS 2 VALUE '0'.

   lv_IVA = lv_Subtotal * '0.19'.
    lv_Total = lv_Subtotal + lv_IVA.

   IF lv_Subtotal >= 1300000.
    lv_Retenciones = lv_Subtotal * '0.025'.
   ENDIF.
   lv_Valor_pagar = lv_Subtotal - lv_Retenciones + lv_IVA.


    out->write( |El subtotal es: { lv_subtotal } El IVA es: { lv_IVA } El Total es: { lv_Total } El Valor de las retenciones es: { lv_Retenciones }El Valor a pagar es { lv_Valor_pagar  }| ).
   
  ENDMETHOD.
ENDCLASS.
