@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root View für zexam10_acmat'
define root view entity ZR_EXAM10_ACMAT
  as select from zexam10_acmat
{
  key matid             as Matid,
      factory_warehouse as FactoryWarehouse,
      @Semantics.quantity.unitOfMeasure: 'UnitMeas'
      quant_warehouse   as QuantWarehouse,
//      @Semantics.unitOfMeasure: true
      unit_meas         as UnitMeas
}
