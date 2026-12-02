@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Lagerbelegung in Kubikmeter pro Werkslager'
define view entity z_r_zexam10_acmat
  as select from zexam10_acmat
{
  key factory_warehouse as FactoryWarehouse,

      @Semantics.quantity.unitOfMeasure: 'UnitMeas'
      sum( quant_warehouse ) as TotalQuantWarehouse,

      unit_meas as UnitMeas
}
where unit_meas = 'M3'
group by
  factory_warehouse,
  unit_meas
