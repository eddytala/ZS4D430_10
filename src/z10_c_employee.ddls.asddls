
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Übung 09'
@Metadata.ignorePropagatedAnnotations: true

@AbapCatalog: {
 dataMaintenance: #RESTRICTED,
 viewEnhancementCategory: [ #NONE ]
             }
@ObjectModel.usageType:{
  serviceQuality: #D,
  sizeCategory: #M,
  dataClass: #MASTER
  }
define view entity Z10_C_EMPLOYEE as select from Z10_R_Employee
{
    key EmployeeId,
    FirstName,
    LastName,
    BirthDate,
    EntryDate,
    DepartmentId,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    AnnualSalary,
    CurrencyCode,
    CreatedBy,
    CreatedAt,
    LocalLastChangedBy,
    LocalLastChangedAt,
    LastChangedAt
}
