//@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST]
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Mitarbeiter (Abfrage) Übung12'
//@Metadata.ignorePropagatedAnnotations: true
@AbapCatalog: {
 dataMaintenance: #RESTRICTED,
 viewEnhancementCategory: [ #PROJECTION_LIST ],
 extensibility.dataSources: [ 'Employee' ],
 extensibility.elementSuffix: 'ZEM'
             }
@Metadata.allowExtensions: true
define view entity Z10_C_EMPLOYEEQUERYP 
     with parameters 
        p_target_curr : /dmo/currency_code,
        
        @Environment.systemField: #SYSTEM_DATE
        p_date        : abap.dats
     as select from Z10_R_Employee as Employee 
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
   
    
    case EmployeeId
       when _Department.HeadId        then 'H'
       when _Department.AssistantId   then 'A'
       else ' '
    end as EmployeeRole,
    
//    cast( 'USD' as /dmo/currency_code ) as CurrencyCodeUSD,
//    $parameters.p_target_curr as CurrencyCode,
    
    @Semantics.amount.currencyCode: 'CurrencyCode'
    currency_conversion( amount => AnnualSalary,
                         source_currency => CurrencyCode, 
                         target_currency => $projection.CurrencyCode,
                         exchange_rate_date => $parameters.p_date,
                         error_Handling => 'SET_TO_NULL'
                         ) as AnnualSalaryConverted,
    
    
    @Semantics.amount.currencyCode: 'CurrencyCode'
//    cast( ( cast( AnnualSalary as abap.fltp ) / 12.0 ) as abap.curr( 10, 2 )  ) as MonthlySalary,
    cast( $projection.AnnualSalaryConverted as abap.fltp ) / 12.0 as MonthlySalaryConverted,
    
//    CurrencyCode,
      
      $parameters.p_target_curr as CurrencyCode,

//    dats_days_between( date1, date2 )
//    division( arg1, arg2, dec )
    division( dats_days_between( EntryDate,
                       $parameters.p_date ),
                       365,
                       1 ) as CompanyAffiliation,
                       
    /* Associations */
    _Department
}
