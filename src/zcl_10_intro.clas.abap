CLASS zcl_10_intro DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

     INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_10_intro IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
*   DATA var TYPE string.
   DATA var TYPE /lrn/s4d430_ind.
   SELECT FROM /lrn/s4d430_ind FIELDS *
*      into table @DATA(lt_result ).
      INTO TABLE @DATA(lt_result).
      out->write(  lt_result ).

  ENDMETHOD.

ENDCLASS.
