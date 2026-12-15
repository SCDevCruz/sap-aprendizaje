" PARTE 1: DEFINICIÓN = qué tiene la clase (el índice)
CLASS zcl_ej03 DEFINITION      " nombre de la clase = nombre del archivo
  PUBLIC                       " otros programas la pueden usar
  FINAL                        " nadie puede heredar de ella
  CREATE PUBLIC.               " cualquiera puede crear objetos de ella

  PUBLIC SECTION.              " lo que se ve desde afuera
    INTERFACES if_oo_adt_classrun.   " "esta clase se puede ejecutar con F9 en Eclipse"
ENDCLASS.

" PARTE 2: IMPLEMENTACIÓN = el código de verdad
CLASS zcl_ej03 IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.    " el método que corre al ejecutar
    " ← AQUÍ VA TU CÓDIGO
  ENDMETHOD.
ENDCLASS.
    