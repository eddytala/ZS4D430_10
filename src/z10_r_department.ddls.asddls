@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Department (Entity) Übung11'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z10_R_Department as select from z10depment

association [0..*] to Z10_R_Employee as _Employee
  on $projection.Id = _Employee.DepartmentId
 association [0..1] to Z10_R_Employee as _Head 
  on $projection.HeadId = _Head.EmployeeId
 association [1..1] to Z10_R_Employee as _Assistant 
  on $projection.AssistantId = _Assistant.EmployeeId
  
//association [0..1] to Z10_R_Employee as _Head
//  on $projection.DepartmentHead = _Head.EmployeeId
//association [1..1] to Z10_R_Employee as _Assistant
//  on $projection.DepartmentAssistant = _Assistant.EmployeeId

{
    key id as Id,
    description as Description,
    /* start suppress warning shlporigin_not_inherited */
    head_id as HeadId,
    assistant_id as AssistantId,
    /* end suppress warning shlporigin_not_inherited */
    created_by as CreatedBy,
    created_at as CreatedAt,
    local_last_changed_by as LocalLastChangedBy,
    local_last_changed_at as LocalLastChangedAt,
    last_changed_at as LastChangedAt,
    _Employee,
    _Head,
    _Assistant
}
