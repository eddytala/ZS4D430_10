@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Mitarbeiter (Abfrage) Übung12'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z10_C_EmployeeQuery as select from Z10_R_Employee
{
    key EmployeeId,
    FirstName,
    LastName,
    DepartmentId,
    
    _Department.Description as DepartmentDescription,
//    _Department._Assistant.LastName as AssistantName,

    concat_with_space( _Department._Assistant.FirstName,
                       _Department._Assistant.LastName, 
                       1 ) as AssistantName,
   
    @EndUserText.label: 'Employee Role'
    case EmployeeId
       when _Department.HeadId        then 'H'
       when _Department.AssistantId   then 'A'
       else ' '
    end as EmployeeRole,
    
    cast( 'USD' as /dmo/currency_code ) as CurrencyCodeUSD,
    @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
    currency_conversion( amount => AnnualSalary,
                         source_currency => CurrencyCode, 
                         target_currency => $projection.CurrencyCodeUSD,
                         exchange_rate_date => $session.system_date,
                         error_Handling => 'SET_TO_NULL'
                         ) as AnnualSalaryConverted,
    
    @EndUserText.label: 'Monthly Salary'
    @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
//    cast( ( cast( AnnualSalary as abap.fltp ) / 12.0 ) as abap.curr( 10, 2 )  ) as MonthlySalary,
    cast( $projection.AnnualSalaryConverted as abap.fltp ) / 12.0 as MonthlySalaryConverted,
    
//    CurrencyCode,

//    dats_days_between( date1, date2 )
//    division( arg1, arg2, dec )
    division( dats_days_between( EntryDate,
                       $session.system_date ),
                       365,
                       1 ) as CompanyAffiliation,
                       
    /* Associations */
    _Department
}
