CLASS zcl_fill_acmat10 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_fill_acmat10 IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA lt_data TYPE STANDARD TABLE OF zexam10_acmat WITH EMPTY KEY.

    lt_data = VALUE #(
      ( client = sy-mandt matid = 'MAT001' factory_warehouse = '1010' quant_warehouse = '100' unit_meas = 'M3' )
      ( client = sy-mandt matid = 'MAT002' factory_warehouse = '1010' quant_warehouse = '200' unit_meas = 'M3' )
      ( client = sy-mandt matid = 'MAT003' factory_warehouse = '1020' quant_warehouse = '300' unit_meas = 'M3' )
      ( client = sy-mandt matid = 'MAT004' factory_warehouse = '1010' quant_warehouse = '400' unit_meas = 'M3' )
      ( client = sy-mandt matid = 'MAT005' factory_warehouse = '1030' quant_warehouse = '500' unit_meas = 'M3' )
      ( client = sy-mandt matid = 'MAT006' factory_warehouse = '1030' quant_warehouse = '600' unit_meas = 'M3' )
      ( client = sy-mandt matid = 'MAT007' factory_warehouse = '1030' quant_warehouse = '700' unit_meas = 'M3' )
      ( client = sy-mandt matid = 'MAT008' factory_warehouse = '1040' quant_warehouse = '700' unit_meas = 'M3' )
      ( client = sy-mandt matid = 'MAT009' factory_warehouse = '1020' quant_warehouse = '700' unit_meas = 'M3' )
      ( client = sy-mandt matid = 'MAT010' factory_warehouse = '1040' quant_warehouse = '700' unit_meas = 'M3' )
    ).

    MODIFY zexam10_acmat FROM TABLE @lt_data.
    COMMIT WORK AND WAIT.

    out->write( |{ sy-dbcnt } Datensätze in zexam10_acmat geschrieben.| ).
  ENDMETHOD.
ENDCLASS.
