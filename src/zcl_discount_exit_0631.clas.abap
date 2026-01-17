CLASS zcl_discount_exit_0631 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

*    INTERFACES if_sadl_exit .
    INTERFACES if_sadl_exit_calc_element_read .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_discount_exit_0631 IMPLEMENTATION.
  METHOD if_sadl_exit_calc_element_read~calculate.

    CHECK NOT it_original_data IS INITIAL.

    DATA lt_calculated TYPE TABLE OF zcds_47_logali WITH DEFAULT KEY.

    lt_calculated = CORRESPONDING #( it_original_data ).

    LOOP AT lt_calculated ASSIGNING FIELD-SYMBOL(<ls_calculated>)
        WHERE TypeCode EQ 'PR' AND TaxTarifCode EQ '1'.
      <ls_calculated>-Discount = <ls_calculated>-Price * '0.9'.
    ENDLOOP.

    ct_calculated_data = CORRESPONDING #( lt_calculated ).

  ENDMETHOD.

  METHOD if_sadl_exit_calc_element_read~get_calculation_info.

    CHECK line_exists( it_requested_calc_elements[ table_line = 'DISCOUNT' ] ).

    DATA ls_filed_data TYPE sadl_entity_element.

    ls_filed_data = 'TYPECODE'.
    INSERT ls_filed_data INTO TABLE et_requested_orig_elements.

    ls_filed_data = 'TAXTARIFCODE'.
    INSERT ls_filed_data INTO TABLE et_requested_orig_elements.

    ls_filed_data = 'PRICE'.
    INSERT ls_filed_data INTO TABLE et_requested_orig_elements.


  ENDMETHOD.

ENDCLASS.
