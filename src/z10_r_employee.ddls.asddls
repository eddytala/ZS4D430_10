//@AbapCatalog.dataMaintenance: #RESTRICTED
//@AbapCatalog.viewEnhancementCategory: [#NONE]
@AbapCatalog: {
 dataMaintenance: #RESTRICTED,
 viewEnhancementCategory: [ #PROJECTION_LIST ],
 extensibility.dataSources: [ 'Employee' ],
 extensibility.elementSuffix: 'ZEM'
             }
@ObjectModel.usageType:{
  serviceQuality: #D,
  sizeCategory: #M,
  dataClass: #MASTER

}
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee (Entity) Übung 07'
@Metadata.ignorePropagatedAnnotations: true

define view entity Z10_R_Employee
  as select from z10employ as Employee
  association [1..1] to Z10_R_Department as _Department
    on $projection.DepartmentId = _Department.Id
{
  key employee_id           as EmployeeId,
      first_name            as FirstName,
      last_name             as LastName,
      birth_date            as BirthDate,
      entry_date            as EntryDate,
      /* start suppress warning shlporigin_not_inherited */
      department_id         as DepartmentId,
      /* end suppress warning shlporigin_not_inherited */
      @Semantics.amount.currencyCode: 'CurrencyCode'
      @EndUserText.label: 'Currency Key'
      annual_salary as AnnualSalary,
      currency_code as CurrencyCode,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      local_last_changed_by as LocalLastChangedBy,
      local_last_changed_at as LocalLastChangedAt,
      last_changed_at       as LastChangedAt,
      _Department
}
