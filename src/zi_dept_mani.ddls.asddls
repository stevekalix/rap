@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View Entity for ZI_DEPT_MANI'
@Metadata.ignorePropagatedAnnotations: true
define root  view entity ZI_DEPT_MANI as select from zdept_mani

 composition [0..*] of ZI_EMP_MANI as _Employees
{
    key dept as Dept,
    dept_name as DeptName,
    role as Role,
    
    _Employees
}
